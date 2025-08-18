From: "Lite5h4dow" <Lite5h4dow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Freecad: Freecad V1.0.1 seg fault on loading project / starting new project
Date: Mon, 18 Aug 2025 11:33:21 +0000
Message-ID: <434706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/434706
X-GitHub-Login: Lite5h4dow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When running freecad, if i open a project or try to start a new one (anything that loads the 3d renderer from what i can tell) will segfault the application

### Steps to reproduce

Method 1: opening existing project
1. open existing project (xdg-open or via a file manager e.g. thunar, gnome-files)
2. instant segfault

Method 2: new project
1. open freecad (via CLI or runner e.g. rofi, dmenu)
2. project menu opens successfully
3. attempt to start new project
4. instant segfault

Method 3: open template project
1. open freecad
2. project menu opens successfully
3. open template project from the bottom
4. instant segfault

### Expected behaviour

freecad should open editor successfully

### Screenshots

project window successfully loads:
https://github.com/user-attachments/assets/a45edbb7-9073-4642-b783-870743cea062

### Relevant log output
```console
FreeCAD 1.0.1, Libs: 1.0.1RUnknown
(C) 2001-2025 FreeCAD contributors
FreeCAD is free and open-source software licensed under the terms of LGPL2+ license.

QObject::disconnect: wildcard call disconnects from destroyed signal of QObject::139958772910080
Coin warning in cc_glglue_instance(): Error when setting up the GL context. This can happen if there is no current context, or if the context has been set up incorrectly.
Program received signal SIGSEGV, Segmentation fault.
#0  /nix/store/lmn7lwydprqibdkghw7wgcn21yhllz13-glibc-2.40-66/lib/libc.so.6(+0x419c0) [0x7f4b022419c0]
#1  /nix/store/cc238fjs80avjnhfqi4l8gwflqa8lb10-libX11-1.8.12/lib/libX11.so.6(XDefaultScreenOfDisplay+0) [0x7f4b024e84f0]
#2  /nix/store/2y78w2s3dj7ry806qwkbqnp5xv1wfdsv-coin-4.0.4/lib/libCoin.so.80(+0x4bf088) [0x7f4b050bf088]
#3  /nix/store/2y78w2s3dj7ry806qwkbqnp5xv1wfdsv-coin-4.0.4/lib/libCoin.so.80(glxglue_init+0x3e) [0x7f4b050bf26e]
#4  /nix/store/2y78w2s3dj7ry806qwkbqnp5xv1wfdsv-coin-4.0.4/lib/libCoin.so.80(cc_glglue_instance+0x79d) [0x7f4b050bc59d]
#5  0x7f4b04f1be68 in SoGLRenderActionP::isDirectRendering(SoState const*) const from /nix/store/2y78w2s3dj7ry806qwkbqnp5xv1wfdsv-coin-4.0.4/lib/libCoin.so.80+0x48
#6  0x7f4b04f1e225 in SoGLRenderActionP::render(SoNode*) from /nix/store/2y78w2s3dj7ry806qwkbqnp5xv1wfdsv-coin-4.0.4/lib/libCoin.so.80+0xc5
#7  0x7f4b04f17632 in SoAction::apply(SoNode*) from /nix/store/2y78w2s3dj7ry806qwkbqnp5xv1wfdsv-coin-4.0.4/lib/libCoin.so.80+0x412
#8  0x7f4b078f2199 in Gui::SoBoxSelectionRenderAction::apply(SoNode*) from /nix/store/83yyir7v8k2nkkydj2rj8bph7qr8bgd5-freecad-1.0.1/lib/libFreeCADGui.so+0x29
#9  0x7f4b07a09da5 in Gui::View3DInventorViewer::renderScene() from /nix/store/83yyir7v8k2nkkydj2rj8bph7qr8bgd5-freecad-1.0.1/lib/libFreeCADGui.so+0x155
#10  0x7f4b079b8e85 in SIM::Coin3D::Quarter::QuarterWidget::paintEvent(QPaintEvent*) from /nix/store/83yyir7v8k2nkkydj2rj8bph7qr8bgd5-freecad-1.0.1/lib/libFreeCADGui.so+0x1c5
#11  0x7f4b079c7f11 in SIM::Coin3D::Quarter::SoQTQuarterAdaptor::paintEvent(QPaintEvent*) from /nix/store/83yyir7v8k2nkkydj2rj8bph7qr8bgd5-freecad-1.0.1/lib/libFreeCADGui.so+0x41
#12  0x7f4b0400d768 in QWidget::event(QEvent*) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x2d8
#13  0x7f4b040677da in QFrame::event(QEvent*) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x3a
#14  0x7f4b02bb7dce in QCoreApplicationPrivate::sendThroughObjectEventFilters(QObject*, QEvent*) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Core.so.6+0x8e
#15  0x7f4b03fa1c1d in QApplicationPrivate::notify_helper(QObject*, QEvent*) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x7d
#16  0x7f4b0751b8a8 in Gui::GUIApplication::notify(QObject*, QEvent*) from /nix/store/83yyir7v8k2nkkydj2rj8bph7qr8bgd5-freecad-1.0.1/lib/libFreeCADGui.so+0xd8
#17  0x7f4b02bb8098 in QCoreApplication::notifyInternal2(QObject*, QEvent*) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Core.so.6+0x178
#18  0x7f4b04003c44 in QWidgetPrivate::sendPaintEvent(QRegion const&) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x64
#19  0x7f4b061e2f50 in QOpenGLWidget::event(QEvent*) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6OpenGLWidgets.so.6+0x1b0
#20  0x7f4b03fa1c2d in QApplicationPrivate::notify_helper(QObject*, QEvent*) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x8d
#21  0x7f4b0751b8a8 in Gui::GUIApplication::notify(QObject*, QEvent*) from /nix/store/83yyir7v8k2nkkydj2rj8bph7qr8bgd5-freecad-1.0.1/lib/libFreeCADGui.so+0xd8
#22  0x7f4b02bb8098 in QCoreApplication::notifyInternal2(QObject*, QEvent*) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Core.so.6+0x178
#23  0x7f4b04008dbd in QWidgetPrivate::show_helper() from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x8d
#24  0x7f4b0400ce83 in QWidgetPrivate::setVisible(bool) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x1d3
#25  0x7f4b040088de in QWidgetPrivate::showChildren(bool) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x1be
#26  0x7f4b04008d85 in QWidgetPrivate::show_helper() from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x55
#27  0x7f4b04008b25 in QWidgetPrivate::showChildren(bool) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x405
#28  0x7f4b04008d85 in QWidgetPrivate::show_helper() from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x55
#29  0x7f4b0400ce83 in QWidgetPrivate::setVisible(bool) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x1d3
#30  0x7f4b040088de in QWidgetPrivate::showChildren(bool) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x1be
#31  0x7f4b04008d85 in QWidgetPrivate::show_helper() from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x55
#32  0x7f4b04008b25 in QWidgetPrivate::showChildren(bool) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x405
#33  0x7f4b04008d85 in QWidgetPrivate::show_helper() from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x55
#34  0x7f4b0400ce83 in QWidgetPrivate::setVisible(bool) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x1d3
#35  0x7f4b041ad37a in QMdiSubWindow::eventFilter(QObject*, QEvent*) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x26a
#36  0x7f4b02bb7dce in QCoreApplicationPrivate::sendThroughObjectEventFilters(QObject*, QEvent*) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Core.so.6+0x8e
#37  0x7f4b03fa1c1d in QApplicationPrivate::notify_helper(QObject*, QEvent*) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x7d
#38  0x7f4b0751b8a8 in Gui::GUIApplication::notify(QObject*, QEvent*) from /nix/store/83yyir7v8k2nkkydj2rj8bph7qr8bgd5-freecad-1.0.1/lib/libFreeCADGui.so+0xd8
#39  0x7f4b02bb8098 in QCoreApplication::notifyInternal2(QObject*, QEvent*) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Core.so.6+0x178
#40  0x7f4b0400cfb4 in QWidgetPrivate::setVisible(bool) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x304
#41  0x7f4b074a528b in Gui::Document::createView(Base::Type const&) from /nix/store/83yyir7v8k2nkkydj2rj8bph7qr8bgd5-freecad-1.0.1/lib/libFreeCADGui.so+0x55b
#42  0x7f4b07424149 in Gui::Application::slotNewDocument(App::Document const&, bool) from /nix/store/83yyir7v8k2nkkydj2rj8bph7qr8bgd5-freecad-1.0.1/lib/libFreeCADGui.so+0xc59
#43  0x7f4b068f4502 in boost::signals2::detail::signal_impl<void (App::Document const&, bool), boost::signals2::optional_last_value<void>, int, std::less<int>, boost::function<void (App::Document const&, bool)>, boost::function<void (boost::signals2::connection const&, App::Document const&, bool)>, boost::signals2::mutex>::operator()(App::Document const&, bool) from /nix/store/83yyir7v8k2nkkydj2rj8bph7qr8bgd5-freecad-1.0.1/lib/libFreeCADApp.so+0x2a2
#44  0x7f4b06b5f9a5 in App::Application::newDocument(char const*, char const*, bool, bool) from /nix/store/83yyir7v8k2nkkydj2rj8bph7qr8bgd5-freecad-1.0.1/lib/libFreeCADApp.so+0x1825
#45  0x7f4b06b824b5 in App::Application::sNewDocument(_object*, _object*, _object*) from /nix/store/83yyir7v8k2nkkydj2rj8bph7qr8bgd5-freecad-1.0.1/lib/libFreeCADApp.so+0xe5
#46  /nix/store/9yh9ak97gn659bk4d3n411fx6c0ng7s2-python3-3.13.5/lib/libpython3.13.so.1.0(+0x2753ec) [0x7f4b058753ec]
#47  /nix/store/9yh9ak97gn659bk4d3n411fx6c0ng7s2-python3-3.13.5/lib/libpython3.13.so.1.0(_PyObject_MakeTpCall+0x1c6) [0x7f4b05783546]
#48  /nix/store/9yh9ak97gn659bk4d3n411fx6c0ng7s2-python3-3.13.5/lib/libpython3.13.so.1.0(_PyEval_EvalFrameDefault+0x12a2) [0x7f4b059c3102]
#49  /nix/store/9yh9ak97gn659bk4d3n411fx6c0ng7s2-python3-3.13.5/lib/libpython3.13.so.1.0(PyEval_EvalCode+0x157) [0x7f4b059d4ae7]
#50  /nix/store/9yh9ak97gn659bk4d3n411fx6c0ng7s2-python3-3.13.5/lib/libpython3.13.so.1.0(+0x3dbc6a) [0x7f4b059dbc6a]
#51  /nix/store/9yh9ak97gn659bk4d3n411fx6c0ng7s2-python3-3.13.5/lib/libpython3.13.so.1.0(+0x3dbea7) [0x7f4b059dbea7]
#52  /nix/store/9yh9ak97gn659bk4d3n411fx6c0ng7s2-python3-3.13.5/lib/libpython3.13.so.1.0(PyRun_StringFlags+0x7c) [0x7f4b059dd4ec]
#53  0x7f4b0636d868 in Base::InterpreterSingleton::runString[abi:cxx11](char const*) from /nix/store/83yyir7v8k2nkkydj2rj8bph7qr8bgd5-freecad-1.0.1/lib/libFreeCADBase.so+0x68
#54  0x7f4b07586080 in Gui::Command::_runCommand(char const*, int, Gui::Command::DoCmd_Type, char const*) from /nix/store/83yyir7v8k2nkkydj2rj8bph7qr8bgd5-freecad-1.0.1/lib/libFreeCADGui.so+0x90
#55  0x7f4b075997a6 in StdCmdNew::activated(int) from /nix/store/83yyir7v8k2nkkydj2rj8bph7qr8bgd5-freecad-1.0.1/lib/libFreeCADGui.so+0xa6
#56  0x7f4b0758c555 in Gui::Command::_invoke(int, bool) from /nix/store/83yyir7v8k2nkkydj2rj8bph7qr8bgd5-freecad-1.0.1/lib/libFreeCADGui.so+0x265
#57  0x7f4b0758ca06 in Gui::Command::invoke(int, Gui::Command::TriggerSource) from /nix/store/83yyir7v8k2nkkydj2rj8bph7qr8bgd5-freecad-1.0.1/lib/libFreeCADGui.so+0x126
#58  0x7f4ad00b84c9 in StartGui::StartView::newPartDesignFile() const from /nix/store/83yyir7v8k2nkkydj2rj8bph7qr8bgd5-freecad-1.0.1/lib/StartGui.so+0x29
#59  /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Core.so.6(+0x225d6e) [0x7f4b02c25d6e]
#60  0x7f4b040f0604 in QAbstractButton::clicked(bool) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x44
#61  /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Widgets.so.6(+0x2f08bf) [0x7f4b040f08bf]
#62  /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Widgets.so.6(+0x2f210f) [0x7f4b040f210f]
#63  0x7f4b040f2345 in QAbstractButton::mouseReleaseEvent(QMouseEvent*) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x125
#64  0x7f4b0400d768 in QWidget::event(QEvent*) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x2d8
#65  0x7f4b03fa1c2d in QApplicationPrivate::notify_helper(QObject*, QEvent*) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x8d
#66  0x7f4b03fac90b in QApplication::notify(QObject*, QEvent*) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Widgets.so.6+0xd2b
#67  0x7f4b0751b8a8 in Gui::GUIApplication::notify(QObject*, QEvent*) from /nix/store/83yyir7v8k2nkkydj2rj8bph7qr8bgd5-freecad-1.0.1/lib/libFreeCADGui.so+0xd8
#68  0x7f4b02bb8098 in QCoreApplication::notifyInternal2(QObject*, QEvent*) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Core.so.6+0x178
#69  0x7f4b03fab439 in QApplicationPrivate::sendMouseEvent(QWidget*, QMouseEvent*, QWidget*, QWidget*, QWidget**, QPointer<QWidget>&, bool, bool) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x5f9
#70  /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Widgets.so.6(+0x222dff) [0x7f4b04022dff]
#71  /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Widgets.so.6(+0x225930) [0x7f4b04025930]
#72  0x7f4b03fa1c2d in QApplicationPrivate::notify_helper(QObject*, QEvent*) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x8d
#73  0x7f4b0751b8a8 in Gui::GUIApplication::notify(QObject*, QEvent*) from /nix/store/83yyir7v8k2nkkydj2rj8bph7qr8bgd5-freecad-1.0.1/lib/libFreeCADGui.so+0xd8
#74  0x7f4b02bb8098 in QCoreApplication::notifyInternal2(QObject*, QEvent*) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Core.so.6+0x178
#75  0x7f4b03407406 in QGuiApplicationPrivate::processMouseEvent(QWindowSystemInterfacePrivate::MouseEvent*) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Gui.so.6+0x3d6
#76  0x7f4b03476fb4 in QWindowSystemInterface::sendWindowSystemEvents(QFlags<QEventLoop::ProcessEventsFlag>) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Gui.so.6+0xb4
#77  0x7f4b034771f0 in QWindowSystemInterface::flushWindowSystemEvents(QFlags<QEventLoop::ProcessEventsFlag>) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Gui.so.6+0x1a0
#78  0x7f4b02c16f0a in QObject::event(QEvent*) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Core.so.6+0x16a
#79  0x7f4b03fa1c2d in QApplicationPrivate::notify_helper(QObject*, QEvent*) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x8d
#80  0x7f4b0751b8a8 in Gui::GUIApplication::notify(QObject*, QEvent*) from /nix/store/83yyir7v8k2nkkydj2rj8bph7qr8bgd5-freecad-1.0.1/lib/libFreeCADGui.so+0xd8
#81  0x7f4b02bb8098 in QCoreApplication::notifyInternal2(QObject*, QEvent*) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Core.so.6+0x178
#82  0x7f4b02bbbf88 in QCoreApplicationPrivate::sendPostedEvents(QObject*, int, QThreadData*) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Core.so.6+0x358
#83  /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Core.so.6(+0x4e5f3f) [0x7f4b02ee5f3f]
#84  /nix/store/kww24b3s330m61gy3n7fdl6517vpayv6-glib-2.84.3/lib/libglib-2.0.so.0(+0x62f6d) [0x7f4b01903f6d]
#85  /nix/store/kww24b3s330m61gy3n7fdl6517vpayv6-glib-2.84.3/lib/libglib-2.0.so.0(+0x652b8) [0x7f4b019062b8]
#86  /nix/store/kww24b3s330m61gy3n7fdl6517vpayv6-glib-2.84.3/lib/libglib-2.0.so.0(g_main_context_iteration+0x2f) [0x7f4b01906b4f]
#87  0x7f4b02ee55d3 in QEventDispatcherGlib::processEvents(QFlags<QEventLoop::ProcessEventsFlag>) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Core.so.6+0x73
#88  0x7f4b02bc6e4b in QEventLoop::exec(QFlags<QEventLoop::ProcessEventsFlag>) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Core.so.6+0x1bb
#89  0x7f4b02bc1ea1 in QCoreApplication::exec() from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Core.so.6+0xb1
#90  0x7f4b07429137 in Gui::Application::runApplication() from /nix/store/83yyir7v8k2nkkydj2rj8bph7qr8bgd5-freecad-1.0.1/lib/libFreeCADGui.so+0xa67
#91  freecad() [0x407fc0]
#92  /nix/store/lmn7lwydprqibdkghw7wgcn21yhllz13-glibc-2.40-66/lib/libc.so.6(+0x2a4d8) [0x7f4b0222a4d8]
#93  /nix/store/lmn7lwydprqibdkghw7wgcn21yhllz13-glibc-2.40-66/lib/libc.so.6(__libc_start_main+0x8b) [0x7f4b0222a59b]
#94  freecad() [0x408325]
```
### Additional context

I have an NVidia GPU with Cuda enabled.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.0, NixOS, 25.11 (Xantusia), 25.11.20250731.94def63`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.3
System type: x86_64-linux
Additional system types: aarch64-linux, i686-linux, riscv64-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/lotus/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/lotus/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/lotus/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/lotus/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/77m0y0vy6hmvp7vndljl9005ynxhkvf9-lix-2.91.3/share`
 - nixpkgs: `/nix/store/9x1a429wj6sy54bfr028820n5mgyvdri-source`

### Notify maintainers

Hi, this is a huge issue for me, If i can help/assist in anyway to get this working i would greatly appreciate the attention if you have time

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/434706
