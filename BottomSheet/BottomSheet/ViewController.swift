//
//  ViewController.swift
//  BottomSheet
//
//  Created by Zain Ali on 8/25/22.
//

import UIKit
import FINNBottomSheet

class ViewController: UIViewController {

    @IBAction func open()
    {
        let viewController = self.storyboard?.instantiateViewController(withIdentifier: "DialogVC") as! DialogVC
        viewController.transitioningDelegate = bottomSheetTransitioningDelegate
        bottomSheetTransitioningDelegate.reload(with: [400])
        viewController.modalPresentationStyle = .custom
        present(viewController, animated: true)
    }
    
    @IBAction func open1()
    {
        let viewController = self.storyboard?.instantiateViewController(withIdentifier: "DialogVC1") as! DialogVC1
        viewController.transitioningDelegate = bottomSheetTransitioningDelegate
        bottomSheetTransitioningDelegate.reload(with: [600])
        viewController.modalPresentationStyle = .custom
        present(viewController, animated: true)
    }
    private lazy var bottomSheetTransitioningDelegate = BottomSheetTransitioningDelegate(
            contentHeights: [400, UIScreen.main.bounds.size.height]
        )

        private lazy var viewController: UIViewController = {
            let viewController = UIViewController()
            viewController.transitioningDelegate = bottomSheetTransitioningDelegate
            viewController.modalPresentationStyle = .custom

            let view = UIView.makeView(withTitle: "UIViewController")
            viewController.view.backgroundColor = view.backgroundColor
            viewController.view.addSubview(view)

            NSLayoutConstraint.activate([
                view.topAnchor.constraint(equalTo: viewController.view.topAnchor),
                view.leadingAnchor.constraint(equalTo: viewController.view.leadingAnchor),
                view.trailingAnchor.constraint(equalTo: viewController.view.trailingAnchor),
                view.heightAnchor.constraint(equalToConstant: 400),
                view.bottomAnchor.constraint(equalTo: viewController.view.bottomAnchor)
            ])

            return viewController
        }()

        private lazy var bottomSheetView = BottomSheetView(
            contentView: UIView.makeView(withTitle: "UIView"), contentHeights: [100, 500]
        )

        override func viewDidLoad() {
            super.viewDidLoad()
//            setup()
        }

        private func setup() {
            view.backgroundColor = .white

            let buttonA = UIButton(type: .system)
            buttonA.setTitle("View Controller", for: .normal)
            buttonA.titleLabel?.font = .systemFont(ofSize: 18)
            buttonA.addTarget(self, action: #selector(presentViewController), for: .touchUpInside)

            let buttonB = UIButton(type: .system)
            buttonB.setTitle("View", for: .normal)
            buttonB.titleLabel?.font = .systemFont(ofSize: 18)
            buttonB.addTarget(self, action: #selector(presentView), for: .touchUpInside)

            let stackView = UIStackView(arrangedSubviews: [buttonA, buttonB])
            stackView.translatesAutoresizingMaskIntoConstraints = false
            stackView.axis = .vertical

            view.addSubview(stackView)

            NSLayoutConstraint.activate([
                stackView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
                stackView.centerYAnchor.constraint(equalTo: view.centerYAnchor)
            ])
        }

        @objc private func presentViewController() {
            present(viewController, animated: true)
        }

        @objc private func presentView() {
            bottomSheetView.present(in: view)
        }
    }

    // MARK: - Private extensions
    private extension UIView {
        static func makeView(withTitle title: String) -> UIView {
            let label = UILabel()
            label.translatesAutoresizingMaskIntoConstraints = false
            label.text = title
            label.textAlignment = .center
            label.textColor = .white

            let view = UIView()
            view.translatesAutoresizingMaskIntoConstraints = false
            view.backgroundColor = UIColor(hue: 0.5, saturation: 0.3, brightness: 0.6, alpha: 1.0)
            view.addSubview(label)

            NSLayoutConstraint.activate([
                label.topAnchor.constraint(equalTo: view.topAnchor),
                label.leadingAnchor.constraint(equalTo: view.leadingAnchor),
                label.trailingAnchor.constraint(equalTo: view.trailingAnchor)
            ])

            return view
        }
    }

// MARK: - BottomSheetViewDismissalDelegate

//extension ViewController: BottomSheetPresentationControllerDelegate {
//    func bottomSheetPresentationController(
//        _ controller: UIPresentationController,
//        shouldDismissBy action: BottomSheetView.DismissAction
//    ) -> Bool {
//        return true
//    }
//
//    func bottomSheetPresentationController(
//        _ controller: UIPresentationController,
//        didCancelDismissBy action: BottomSheetView.DismissAction
//    ) {
//        print("Did cancel dismiss by \(action)")
//    }
//
//    func bottomSheetPresentationController(
//        _ controller: UIPresentationController,
//        willDismissBy action: BottomSheetView.DismissAction?
//    ) {
//        print("Will dismiss dismiss by \(String(describing: action))")
//    }
//
//    func bottomSheetPresentationController(
//        _ controller: UIPresentationController,
//        didDismissBy action: BottomSheetView.DismissAction?
//    ) {
//        print("Did dismiss dismiss by \(String(describing: action))")
//    }
//}

