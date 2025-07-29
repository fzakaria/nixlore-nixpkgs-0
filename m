From: "rowanG077" <rowanG077@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: freecad: segfault when opening file
Date: Tue, 29 Jul 2025 01:24:24 +0000
Message-ID: <429237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429237
X-GitHub-Login: rowanG077
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

After my latest update today freecad has started to segfault when opening any step, mesh or project. with the following message:
```
Program received signal SIGSEGV, Segmentation fault.
#0  linux-vdso.so.1(__kernel_rt_sigreturn+0) [0xfffed105c9bc]
#1  /nix/store/grf6flx8s2phga38xcm17qcm2xd3z7h2-libX11-1.8.12/lib/libX11.so.6(XScreenNumberOfScreen+0xc) [0xfffec6e7760c]
#2  /nix/store/r50365bikv7wqfilx99x2x10rkci5q92-coin-4.0.4/lib/libCoin.so.80(+0x4af128) [0xfffeccbaf128]
#3  /nix/store/r50365bikv7wqfilx99x2x10rkci5q92-coin-4.0.4/lib/libCoin.so.80(glxglue_init+0x3c) [0xfffeccbaf31c]
#4  /nix/store/r50365bikv7wqfilx99x2x10rkci5q92-coin-4.0.4/lib/libCoin.so.80(cc_glglue_instance+0x678) [0xfffeccbac6c0]
#5  0xfffecc9e88fc in SoGLRenderActionP::isDirectRendering(SoState const*) const from /nix/store/r50365bikv7wqfilx99x2x10rkci5q92-coin-4.0.4/lib/libCoin.so.80+0x54
#6  0xfffecc9eaa68 in SoGLRenderActionP::render(SoNode*) from /nix/store/r50365bikv7wqfilx99x2x10rkci5q92-coin-4.0.4/lib/libCoin.so.80+0xc8
#7  0xfffecc9e35d0 in SoAction::apply(SoNode*) from /nix/store/r50365bikv7wqfilx99x2x10rkci5q92-coin-4.0.4/lib/libCoin.so.80+0x3a0
#8  0xfffecf0bc6bc in Gui::SoBoxSelectionRenderAction::apply(SoNode*) from /nix/store/0x5w8myc75vxhf77vp6rzn7hcz7nm8sg-freecad-1.0.1/lib/libFreeCADGui.so+0x34
#9  0xfffecf1d9b90 in Gui::View3DInventorViewer::renderScene() from /nix/store/0x5w8myc75vxhf77vp6rzn7hcz7nm8sg-freecad-1.0.1/lib/libFreeCADGui.so+0x140
#10  0xfffecf186db0 in SIM::Coin3D::Quarter::QuarterWidget::paintEvent(QPaintEvent*) from /nix/store/0x5w8myc75vxhf77vp6rzn7hcz7nm8sg-freecad-1.0.1/lib/libFreeCADGui.so+0x280
#11  0xfffecf1947f4 in SIM::Coin3D::Quarter::SoQTQuarterAdaptor::paintEvent(QPaintEvent*) from /nix/store/0x5w8myc75vxhf77vp6rzn7hcz7nm8sg-freecad-1.0.1/lib/libFreeCADGui.so+0x50
#12  0xfffecb9b8b5c in QWidget::event(QEvent*) from /nix/store/fw8rik5xhvs7zwpg2nz2lw9493d836g5-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x1fc
#13  0xfffecba0d944 in QFrame::event(QEvent*) from /nix/store/fw8rik5xhvs7zwpg2nz2lw9493d836g5-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x44
#14  0xfffeca4f2524 in QCoreApplicationPrivate::sendThroughObjectEventFilters(QObject*, QEvent*) from /nix/store/fw8rik5xhvs7zwpg2nz2lw9493d836g5-qtbase-6.9.1/lib/libQt6Core.so.6+0xc4
#15  0xfffecb94f574 in QApplicationPrivate::notify_helper(QObject*, QEvent*) from /nix/store/fw8rik5xhvs7zwpg2nz2lw9493d836g5-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x44
#16  0xfffececeab10 in Gui::GUIApplication::notify(QObject*, QEvent*) from /nix/store/0x5w8myc75vxhf77vp6rzn7hcz7nm8sg-freecad-1.0.1/lib/libFreeCADGui.so+0x110
#17  0xfffeca4f2888 in QCoreApplication::notifyInternal2(QObject*, QEvent*) from /nix/store/fw8rik5xhvs7zwpg2nz2lw9493d836g5-qtbase-6.9.1/lib/libQt6Core.so.6+0x188
#18  0xfffecb9af82c in QWidgetPrivate::sendPaintEvent(QRegion const&) from /nix/store/fw8rik5xhvs7zwpg2nz2lw9493d836g5-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x64
#19  0xfffecbfea8cc in QOpenGLWidget::event(QEvent*) from /nix/store/fw8rik5xhvs7zwpg2nz2lw9493d836g5-qtbase-6.9.1/lib/libQt6OpenGLWidgets.so.6+0x18c
#20  0xfffecb94f58c in QApplicationPrivate::notify_helper(QObject*, QEvent*) from /nix/store/fw8rik5xhvs7zwpg2nz2lw9493d836g5-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x5c
#21  0xfffececeab10 in Gui::GUIApplication::notify(QObject*, QEvent*) from /nix/store/0x5w8myc75vxhf77vp6rzn7hcz7nm8sg-freecad-1.0.1/lib/libFreeCADGui.so+0x110
#22  0xfffeca4f2888 in QCoreApplication::notifyInternal2(QObject*, QEvent*) from /nix/store/fw8rik5xhvs7zwpg2nz2lw9493d836g5-qtbase-6.9.1/lib/libQt6Core.so.6+0x188
#23  0xfffecb9b3f98 in QWidgetPrivate::show_helper() from /nix/store/fw8rik5xhvs7zwpg2nz2lw9493d836g5-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x98
#24  0xfffecb9b8478 in QWidgetPrivate::setVisible(bool) from /nix/store/fw8rik5xhvs7zwpg2nz2lw9493d836g5-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x1b8
#25  0xfffecb9b3b64 in QWidgetPrivate::showChildren(bool) from /nix/store/fw8rik5xhvs7zwpg2nz2lw9493d836g5-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x1d4
#26  0xfffecb9b3f64 in QWidgetPrivate::show_helper() from /nix/store/fw8rik5xhvs7zwpg2nz2lw9493d836g5-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x64
#27  0xfffecb9b3d3c in QWidgetPrivate::showChildren(bool) from /nix/store/fw8rik5xhvs7zwpg2nz2lw9493d836g5-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x3ac
#28  0xfffecb9b3f64 in QWidgetPrivate::show_helper() from /nix/store/fw8rik5xhvs7zwpg2nz2lw9493d836g5-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x64
#29  0xfffecb9b8478 in QWidgetPrivate::setVisible(bool) from /nix/store/fw8rik5xhvs7zwpg2nz2lw9493d836g5-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x1b8
#30  0xfffecb9b3b64 in QWidgetPrivate::showChildren(bool) from /nix/store/fw8rik5xhvs7zwpg2nz2lw9493d836g5-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x1d4
#31  0xfffecb9b3f64 in QWidgetPrivate::show_helper() from /nix/store/fw8rik5xhvs7zwpg2nz2lw9493d836g5-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x64
#32  0xfffecb9b3d3c in QWidgetPrivate::showChildren(bool) from /nix/store/fw8rik5xhvs7zwpg2nz2lw9493d836g5-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x3ac
#33  0xfffecb9b3f64 in QWidgetPrivate::show_helper() from /nix/store/fw8rik5xhvs7zwpg2nz2lw9493d836g5-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x64
#34  0xfffecb9b8478 in QWidgetPrivate::setVisible(bool) from /nix/store/fw8rik5xhvs7zwpg2nz2lw9493d836g5-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x1b8
#35  0xfffecbb41b58 in QMdiSubWindow::eventFilter(QObject*, QEvent*) from /nix/store/fw8rik5xhvs7zwpg2nz2lw9493d836g5-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x238
#36  0xfffeca4f2524 in QCoreApplicationPrivate::sendThroughObjectEventFilters(QObject*, QEvent*) from /nix/store/fw8rik5xhvs7zwpg2nz2lw9493d836g5-qtbase-6.9.1/lib/libQt6Core.so.6+0xc4
#37  0xfffecb94f5f0 in QApplicationPrivate::notify_helper(QObject*, QEvent*) from /nix/store/fw8rik5xhvs7zwpg2nz2lw9493d836g5-qtbase-6.9.1/lib/libQt6Widgets.so.6+0xc0
#38  0xfffececeab10 in Gui::GUIApplication::notify(QObject*, QEvent*) from /nix/store/0x5w8myc75vxhf77vp6rzn7hcz7nm8sg-freecad-1.0.1/lib/libFreeCADGui.so+0x110
#39  0xfffeca4f2888 in QCoreApplication::notifyInternal2(QObject*, QEvent*) from /nix/store/fw8rik5xhvs7zwpg2nz2lw9493d836g5-qtbase-6.9.1/lib/libQt6Core.so.6+0x188
#40  0xfffecb9b8570 in QWidgetPrivate::setVisible(bool) from /nix/store/fw8rik5xhvs7zwpg2nz2lw9493d836g5-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x2b0
#41  0xfffecec6cb34 in Gui::Document::createView(Base::Type const&) from /nix/store/0x5w8myc75vxhf77vp6rzn7hcz7nm8sg-freecad-1.0.1/lib/libFreeCADGui.so+0x454
#42  0xfffecebe634c in Gui::Application::slotNewDocument(App::Document const&, bool) from /nix/store/0x5w8myc75vxhf77vp6rzn7hcz7nm8sg-freecad-1.0.1/lib/libFreeCADGui.so+0x9ec
#43  0xfffece1b8d60 in boost::signals2::detail::signal_impl<void (App::Document const&, bool), boost::signals2::optional_last_value<void>, int, std::less<int>, boost::function<void (App::Document const&, bool)>, boost::function<void (boost::signals2::connection const&, App::Document const&, bool)>, boost::signals2::mutex>::operator()(App::Document const&, bool) from /nix/store/0x5w8myc75vxhf77vp6rzn7hcz7nm8sg-freecad-1.0.1/lib/libFreeCADApp.so+0x240
#44  0xfffece43aa18 in App::Application::newDocument(char const*, char const*, bool, bool) from /nix/store/0x5w8myc75vxhf77vp6rzn7hcz7nm8sg-freecad-1.0.1/lib/libFreeCADApp.so+0x11a8
#45  0xfffe5ace5930 in ImportGui::Module::insert(Py::Tuple const&, Py::Dict const&) from /nix/store/0x5w8myc75vxhf77vp6rzn7hcz7nm8sg-freecad-1.0.1/lib/ImportGui.so+0x1050
#46  0xfffe5acdeeb8 in Py::ExtensionModule<ImportGui::Module>::invoke_method_keyword(void*, Py::Tuple const&, Py::Dict const&) from /nix/store/0x5w8myc75vxhf77vp6rzn7hcz7nm8sg-freecad-1.0.1/lib/ImportGui.so+0x58
#47  /nix/store/0x5w8myc75vxhf77vp6rzn7hcz7nm8sg-freecad-1.0.1/lib/libFreeCADBase.so(method_keyword_call_handler+0x1b4) [0xfffecdd37854]
#48  /nix/store/cr7c6cf8y7sbqwq9bj7lrm977x7c4mv9-python3-3.13.5/lib/libpython3.13.so.1.0(+0x269edc) [0xfffecd3e9edc]
#49  /nix/store/cr7c6cf8y7sbqwq9bj7lrm977x7c4mv9-python3-3.13.5/lib/libpython3.13.so.1.0(+0x17abc4) [0xfffecd2fabc4]
#50  /nix/store/cr7c6cf8y7sbqwq9bj7lrm977x7c4mv9-python3-3.13.5/lib/libpython3.13.so.1.0(_PyEval_EvalFrameDefault+0x6dc) [0xfffecd52dc00]
#51  /nix/store/cr7c6cf8y7sbqwq9bj7lrm977x7c4mv9-python3-3.13.5/lib/libpython3.13.so.1.0(PyEval_EvalCode+0x14c) [0xfffecd53eab0]
#52  /nix/store/cr7c6cf8y7sbqwq9bj7lrm977x7c4mv9-python3-3.13.5/lib/libpython3.13.so.1.0(+0x3c4258) [0xfffecd544258]
#53  /nix/store/cr7c6cf8y7sbqwq9bj7lrm977x7c4mv9-python3-3.13.5/lib/libpython3.13.so.1.0(+0x3c45d8) [0xfffecd5445d8]
#54  /nix/store/cr7c6cf8y7sbqwq9bj7lrm977x7c4mv9-python3-3.13.5/lib/libpython3.13.so.1.0(PyRun_StringFlags+0x88) [0xfffecd545bd8]
#55  0xfffecdda8fec in Base::InterpreterSingleton::runString[abi:cxx11](char const*) from /nix/store/0x5w8myc75vxhf77vp6rzn7hcz7nm8sg-freecad-1.0.1/lib/libFreeCADBase.so+0x88
#56  0xfffeced56bc0 in Gui::Command::_runCommand(char const*, int, Gui::Command::DoCmd_Type, char const*) from /nix/store/0x5w8myc75vxhf77vp6rzn7hcz7nm8sg-freecad-1.0.1/lib/libFreeCADGui.so+0xa0
#57  0xfffecebdd348 in Gui::Application::open(char const*, char const*) from /nix/store/0x5w8myc75vxhf77vp6rzn7hcz7nm8sg-freecad-1.0.1/lib/libFreeCADGui.so+0x3a8
#58  0xfffececff8b4 in Gui::ModuleIO::openFile(QString const&) from /nix/store/0x5w8myc75vxhf77vp6rzn7hcz7nm8sg-freecad-1.0.1/lib/libFreeCADGui.so+0xf0
#59  0xfffeced3d9e0 in Gui::RecentFilesAction::activateFile(int) from /nix/store/0x5w8myc75vxhf77vp6rzn7hcz7nm8sg-freecad-1.0.1/lib/libFreeCADGui.so+0x220
#60  0xfffeced5d988 in Gui::Command::_invoke(int, bool) from /nix/store/0x5w8myc75vxhf77vp6rzn7hcz7nm8sg-freecad-1.0.1/lib/libFreeCADGui.so+0x218
#61  0xfffeced5e068 in Gui::Command::invoke(int, Gui::Command::TriggerSource) from /nix/store/0x5w8myc75vxhf77vp6rzn7hcz7nm8sg-freecad-1.0.1/lib/libFreeCADGui.so+0x120
#62  /nix/store/fw8rik5xhvs7zwpg2nz2lw9493d836g5-qtbase-6.9.1/lib/libQt6Core.so.6(+0x2182f8) [0xfffeca5682f8]
#63  0xfffecb235a40 in QActionGroup::triggered(QAction*) from /nix/store/fw8rik5xhvs7zwpg2nz2lw9493d836g5-qtbase-6.9.1/lib/libQt6Gui.so.6+0x40
#64  /nix/store/fw8rik5xhvs7zwpg2nz2lw9493d836g5-qtbase-6.9.1/lib/libQt6Core.so.6(+0x2182f8) [0xfffeca5682f8]
#65  0xfffecb230160 in QAction::triggered(bool) from /nix/store/fw8rik5xhvs7zwpg2nz2lw9493d836g5-qtbase-6.9.1/lib/libQt6Gui.so.6+0x40
#66  0xfffecb233614 in QAction::activate(QAction::ActionEvent) from /nix/store/fw8rik5xhvs7zwpg2nz2lw9493d836g5-qtbase-6.9.1/lib/libQt6Gui.so.6+0xe8
#67  /nix/store/fw8rik5xhvs7zwpg2nz2lw9493d836g5-qtbase-6.9.1/lib/libQt6Widgets.so.6(+0x3b79ac) [0xfffecbb479ac]
#68  /nix/store/fw8rik5xhvs7zwpg2nz2lw9493d836g5-qtbase-6.9.1/lib/libQt6Widgets.so.6(+0x3c0600) [0xfffecbb50600]
#69  0xfffecb9b8b5c in QWidget::event(QEvent*) from /nix/store/fw8rik5xhvs7zwpg2nz2lw9493d836g5-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x1fc
#70  0xfffecb94f58c in QApplicationPrivate::notify_helper(QObject*, QEvent*) from /nix/store/fw8rik5xhvs7zwpg2nz2lw9493d836g5-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x5c
#71  0xfffecb958bac in QApplication::notify(QObject*, QEvent*) from /nix/store/fw8rik5xhvs7zwpg2nz2lw9493d836g5-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x304
#72  0xfffececeab10 in Gui::GUIApplication::notify(QObject*, QEvent*) from /nix/store/0x5w8myc75vxhf77vp6rzn7hcz7nm8sg-freecad-1.0.1/lib/libFreeCADGui.so+0x110
#73  0xfffeca4f2888 in QCoreApplication::notifyInternal2(QObject*, QEvent*) from /nix/store/fw8rik5xhvs7zwpg2nz2lw9493d836g5-qtbase-6.9.1/lib/libQt6Core.so.6+0x188
#74  0xfffecb958190 in QApplicationPrivate::sendMouseEvent(QWidget*, QMouseEvent*, QWidget*, QWidget*, QWidget**, QPointer<QWidget>&, bool, bool) from /nix/store/fw8rik5xhvs7zwpg2nz2lw9493d836g5-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x4e8
#75  /nix/store/fw8rik5xhvs7zwpg2nz2lw9493d836g5-qtbase-6.9.1/lib/libQt6Widgets.so.6(+0x23e340) [0xfffecb9ce340]
#76  /nix/store/fw8rik5xhvs7zwpg2nz2lw9493d836g5-qtbase-6.9.1/lib/libQt6Widgets.so.6(+0x240728) [0xfffecb9d0728]
#77  0xfffecb94f58c in QApplicationPrivate::notify_helper(QObject*, QEvent*) from /nix/store/fw8rik5xhvs7zwpg2nz2lw9493d836g5-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x5c
#78  0xfffececeab10 in Gui::GUIApplication::notify(QObject*, QEvent*) from /nix/store/0x5w8myc75vxhf77vp6rzn7hcz7nm8sg-freecad-1.0.1/lib/libFreeCADGui.so+0x110
#79  0xfffeca4f2888 in QCoreApplication::notifyInternal2(QObject*, QEvent*) from /nix/store/fw8rik5xhvs7zwpg2nz2lw9493d836g5-qtbase-6.9.1/lib/libQt6Core.so.6+0x188
#80  0xfffecade69e8 in QGuiApplicationPrivate::processMouseEvent(QWindowSystemInterfacePrivate::MouseEvent*) from /nix/store/fw8rik5xhvs7zwpg2nz2lw9493d836g5-qtbase-6.9.1/lib/libQt6Gui.so.6+0x348
#81  0xfffecae5fc28 in QWindowSystemInterface::sendWindowSystemEvents(QFlags<QEventLoop::ProcessEventsFlag>) from /nix/store/fw8rik5xhvs7zwpg2nz2lw9493d836g5-qtbase-6.9.1/lib/libQt6Gui.so.6+0xe0
#82  0xfffecae5fecc in QWindowSystemInterface::flushWindowSystemEvents(QFlags<QEventLoop::ProcessEventsFlag>) from /nix/store/fw8rik5xhvs7zwpg2nz2lw9493d836g5-qtbase-6.9.1/lib/libQt6Gui.so.6+0x1e8
#83  0xfffeca559890 in QObject::event(QEvent*) from /nix/store/fw8rik5xhvs7zwpg2nz2lw9493d836g5-qtbase-6.9.1/lib/libQt6Core.so.6+0x270
#84  0xfffecb94f58c in QApplicationPrivate::notify_helper(QObject*, QEvent*) from /nix/store/fw8rik5xhvs7zwpg2nz2lw9493d836g5-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x5c
#85  0xfffececeab10 in Gui::GUIApplication::notify(QObject*, QEvent*) from /nix/store/0x5w8myc75vxhf77vp6rzn7hcz7nm8sg-freecad-1.0.1/lib/libFreeCADGui.so+0x110
#86  0xfffeca4f2888 in QCoreApplication::notifyInternal2(QObject*, QEvent*) from /nix/store/fw8rik5xhvs7zwpg2nz2lw9493d836g5-qtbase-6.9.1/lib/libQt6Core.so.6+0x188
#87  0xfffeca4f6998 in QCoreApplicationPrivate::sendPostedEvents(QObject*, int, QThreadData*) from /nix/store/fw8rik5xhvs7zwpg2nz2lw9493d836g5-qtbase-6.9.1/lib/libQt6Core.so.6+0x398
#88  /nix/store/fw8rik5xhvs7zwpg2nz2lw9493d836g5-qtbase-6.9.1/lib/libQt6Core.so.6(+0x4d7390) [0xfffeca827390]
#89  /nix/store/m5i7vm0jb2y43xbm3ml7bky420wp5ipk-glib-2.84.3/lib/libglib-2.0.so.0(+0x66484) [0xfffec68b6484]
#90  /nix/store/m5i7vm0jb2y43xbm3ml7bky420wp5ipk-glib-2.84.3/lib/libglib-2.0.so.0(+0x68ac8) [0xfffec68b8ac8]
#91  /nix/store/m5i7vm0jb2y43xbm3ml7bky420wp5ipk-glib-2.84.3/lib/libglib-2.0.so.0(g_main_context_iteration+0x34) [0xfffec68b94fc]
#92  0xfffeca826920 in QEventDispatcherGlib::processEvents(QFlags<QEventLoop::ProcessEventsFlag>) from /nix/store/fw8rik5xhvs7zwpg2nz2lw9493d836g5-qtbase-6.9.1/lib/libQt6Core.so.6+0x54
#93  0xfffeca501740 in QEventLoop::exec(QFlags<QEventLoop::ProcessEventsFlag>) from /nix/store/fw8rik5xhvs7zwpg2nz2lw9493d836g5-qtbase-6.9.1/lib/libQt6Core.so.6+0x1a0
#94  0xfffeca4fbf20 in QCoreApplication::exec() from /nix/store/fw8rik5xhvs7zwpg2nz2lw9493d836g5-qtbase-6.9.1/lib/libQt6Core.so.6+0xa0
#95  0xfffecebebdf0 in Gui::Application::runApplication() from /nix/store/0x5w8myc75vxhf77vp6rzn7hcz7nm8sg-freecad-1.0.1/lib/libFreeCADGui.so+0x8d0
#96  freecad() [0x406cf4]
#97  /nix/store/y6mfyr6wflr7zvdnk09ny7jxkrczpmh0-glibc-2.40-66/lib/libc.so.6(+0x262b4) [0xfffec9d962b4]
#98  /nix/store/y6mfyr6wflr7zvdnk09ny7jxkrczpmh0-glibc-2.40-66/lib/libc.so.6(__libc_start_main+0x98) [0xfffec9d96398]
#99  freecad() [0x407cb0]
```
### Steps to reproduce

1. Open freecad
2. Open any project/mesh/step file

### Expected behaviour

No segfault

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.14.8-asahi, NixOS, 25.11 (Xantusia), 25.11pre835620.17f6bd177404`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/n8dygvqyyysa9ymvz4fc08d0l3ks7nk6-nixos/nixos`

### Notify maintainers

@srounce
@LordGrimmauld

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
GitHub: https://github.com/NixOS/nixpkgs/issues/429237
