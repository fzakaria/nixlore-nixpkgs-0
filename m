From: "cmacwill1" <cmacwill1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: freecad: segfault when opening file
Date: Fri, 15 Aug 2025 20:55:40 +0000
Message-ID: <429237.c3192732242@nixpkgs.nixlore.dev>
In-Reply-To: <429237@nixpkgs.nixlore.dev>
References: <429237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429237#issuecomment-3192732242
X-GitHub-Login: cmacwill1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to be back: just updated unstable input and I'm getting essentially the same thing, just with coin 4.0.5, not 4.0.4:
```
Program received signal SIGSEGV, Segmentation fault.
#0  /nix/store/lmn7lwydprqibdkghw7wgcn21yhllz13-glibc-2.40-66/lib/libc.so.6(+0x419c0) [0x7f69a5c419c0]
#1  /nix/store/cc238fjs80avjnhfqi4l8gwflqa8lb10-libX11-1.8.12/lib/libX11.so.6(XDefaultScreenOfDisplay+0) [0x7f69a5ee84f0]
#2  /nix/store/gbbnr46v5fxkhs85jvs0pszvdsm14n8w-coin-4.0.5/lib/libCoin.so.80(+0x4bf108) [0x7f69a8abf108]
#3  /nix/store/gbbnr46v5fxkhs85jvs0pszvdsm14n8w-coin-4.0.5/lib/libCoin.so.80(glxglue_init+0x3e) [0x7f69a8abf2ee]
#4  /nix/store/gbbnr46v5fxkhs85jvs0pszvdsm14n8w-coin-4.0.5/lib/libCoin.so.80(cc_glglue_instance+0x79d) [0x7f69a8abc59d]
#5  0x7f69a891be68 in SoGLRenderActionP::isDirectRendering(SoState const*) const from /nix/store/gbbnr46v5fxkhs85jvs0pszvdsm14n8w-coin-4.0.5/lib/libCoin.so.80+0x48
#6  0x7f69a891e225 in SoGLRenderActionP::render(SoNode*) from /nix/store/gbbnr46v5fxkhs85jvs0pszvdsm14n8w-coin-4.0.5/lib/libCoin.so.80+0xc5
#7  0x7f69a8917632 in SoAction::apply(SoNode*) from /nix/store/gbbnr46v5fxkhs85jvs0pszvdsm14n8w-coin-4.0.5/lib/libCoin.so.80+0x412
#8  0x7f69ab2f2199 in Gui::SoBoxSelectionRenderAction::apply(SoNode*) from /nix/store/z97vfhpl8i04ngjba1405vs8q2fjqdhj-freecad-1.0.1/lib/libFreeCADGui.so+0x29
#9  0x7f69ab409da5 in Gui::View3DInventorViewer::renderScene() from /nix/store/z97vfhpl8i04ngjba1405vs8q2fjqdhj-freecad-1.0.1/lib/libFreeCADGui.so+0x155
#10  0x7f69ab3b8e85 in SIM::Coin3D::Quarter::QuarterWidget::paintEvent(QPaintEvent*) from /nix/store/z97vfhpl8i04ngjba1405vs8q2fjqdhj-freecad-1.0.1/lib/libFreeCADGui.so+0x1c5
#11  0x7f69ab3c7f11 in SIM::Coin3D::Quarter::SoQTQuarterAdaptor::paintEvent(QPaintEvent*) from /nix/store/z97vfhpl8i04ngjba1405vs8q2fjqdhj-freecad-1.0.1/lib/libFreeCADGui.so+0x41
#12  0x7f69a7a0d768 in QWidget::event(QEvent*) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x2d8
#13  0x7f69a7a677da in QFrame::event(QEvent*) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x3a
#14  0x7f69a65b7dce in QCoreApplicationPrivate::sendThroughObjectEventFilters(QObject*, QEvent*) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Core.so.6+0x8e
#15  0x7f69a79a1c1d in QApplicationPrivate::notify_helper(QObject*, QEvent*) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x7d
#16  0x7f69aaf1b8a8 in Gui::GUIApplication::notify(QObject*, QEvent*) from /nix/store/z97vfhpl8i04ngjba1405vs8q2fjqdhj-freecad-1.0.1/lib/libFreeCADGui.so+0xd8
#17  0x7f69a65b8098 in QCoreApplication::notifyInternal2(QObject*, QEvent*) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Core.so.6+0x178
#18  0x7f69a7a03c44 in QWidgetPrivate::sendPaintEvent(QRegion const&) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x64
#19  0x7f69ad3bdf50 in QOpenGLWidget::event(QEvent*) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6OpenGLWidgets.so.6+0x1b0
#20  0x7f69a79a1c2d in QApplicationPrivate::notify_helper(QObject*, QEvent*) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x8d
#21  0x7f69aaf1b8a8 in Gui::GUIApplication::notify(QObject*, QEvent*) from /nix/store/z97vfhpl8i04ngjba1405vs8q2fjqdhj-freecad-1.0.1/lib/libFreeCADGui.so+0xd8
#22  0x7f69a65b8098 in QCoreApplication::notifyInternal2(QObject*, QEvent*) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Core.so.6+0x178
#23  0x7f69a7a08dbd in QWidgetPrivate::show_helper() from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x8d
#24  0x7f69a7a0ce83 in QWidgetPrivate::setVisible(bool) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x1d3
#25  0x7f69a7a088de in QWidgetPrivate::showChildren(bool) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x1be
#26  0x7f69a7a08d85 in QWidgetPrivate::show_helper() from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x55
#27  0x7f69a7a08b25 in QWidgetPrivate::showChildren(bool) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x405
#28  0x7f69a7a08d85 in QWidgetPrivate::show_helper() from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x55
#29  0x7f69a7a0ce83 in QWidgetPrivate::setVisible(bool) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x1d3
#30  0x7f69a7a088de in QWidgetPrivate::showChildren(bool) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x1be
#31  0x7f69a7a08d85 in QWidgetPrivate::show_helper() from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x55
#32  0x7f69a7a08b25 in QWidgetPrivate::showChildren(bool) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x405
#33  0x7f69a7a08d85 in QWidgetPrivate::show_helper() from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x55
#34  0x7f69a7a0ce83 in QWidgetPrivate::setVisible(bool) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x1d3
#35  0x7f69a7bad37a in QMdiSubWindow::eventFilter(QObject*, QEvent*) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x26a
#36  0x7f69a65b7dce in QCoreApplicationPrivate::sendThroughObjectEventFilters(QObject*, QEvent*) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Core.so.6+0x8e
#37  0x7f69a79a1c1d in QApplicationPrivate::notify_helper(QObject*, QEvent*) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x7d
#38  0x7f69aaf1b8a8 in Gui::GUIApplication::notify(QObject*, QEvent*) from /nix/store/z97vfhpl8i04ngjba1405vs8q2fjqdhj-freecad-1.0.1/lib/libFreeCADGui.so+0xd8
#39  0x7f69a65b8098 in QCoreApplication::notifyInternal2(QObject*, QEvent*) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Core.so.6+0x178
#40  0x7f69a7a0cfb4 in QWidgetPrivate::setVisible(bool) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x304
#41  0x7f69aaea528b in Gui::Document::createView(Base::Type const&) from /nix/store/z97vfhpl8i04ngjba1405vs8q2fjqdhj-freecad-1.0.1/lib/libFreeCADGui.so+0x55b
#42  0x7f69aae24149 in Gui::Application::slotNewDocument(App::Document const&, bool) from /nix/store/z97vfhpl8i04ngjba1405vs8q2fjqdhj-freecad-1.0.1/lib/libFreeCADGui.so+0xc59
#43  0x7f69aa2f4502 in boost::signals2::detail::signal_impl<void (App::Document const&, bool), boost::signals2::optional_last_value<void>, int, std::less<int>, boost::function<void (App::Document const&, bool)>, boost::function<void (boost::signals2::connection const&, App::Document const&, bool)>, boost::signals2::mutex>::operator()(App::Document const&, bool) from /nix/store/z97vfhpl8i04ngjba1405vs8q2fjqdhj-freecad-1.0.1/lib/libFreeCADApp.so+0x2a2
#44  0x7f69aa55f9a5 in App::Application::newDocument(char const*, char const*, bool, bool) from /nix/store/z97vfhpl8i04ngjba1405vs8q2fjqdhj-freecad-1.0.1/lib/libFreeCADApp.so+0x1825
#45  0x7f69aa561936 in App::Application::openDocumentPrivate(char const*, char const*, char const*, bool, bool, std::vector<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, std::allocator<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > > >&&) from /nix/store/z97vfhpl8i04ngjba1405vs8q2fjqdhj-freecad-1.0.1/lib/libFreeCADApp.so+0x2c6
#46  0x7f69aa5627cd in App::Application::openDocuments(std::vector<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, std::allocator<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > > > const&, std::vector<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, std::allocator<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > > > const*, std::vector<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, std::allocator<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > > > const*, std::vector<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >, std::allocator<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > > >*, bool) from /nix/store/z97vfhpl8i04ngjba1405vs8q2fjqdhj-freecad-1.0.1/lib/libFreeCADApp.so+0x74d
#47  0x7f69aa5646f3 in App::Application::openDocument(char const*, bool) from /nix/store/z97vfhpl8i04ngjba1405vs8q2fjqdhj-freecad-1.0.1/lib/libFreeCADApp.so+0xc3
#48  0x7f69aa582307 in App::Application::sOpenDocument(_object*, _object*, _object*) from /nix/store/z97vfhpl8i04ngjba1405vs8q2fjqdhj-freecad-1.0.1/lib/libFreeCADApp.so+0xf7
#49  /nix/store/9yh9ak97gn659bk4d3n411fx6c0ng7s2-python3-3.13.5/lib/libpython3.13.so.1.0(+0x2753ec) [0x7f69a92753ec]
#50  /nix/store/9yh9ak97gn659bk4d3n411fx6c0ng7s2-python3-3.13.5/lib/libpython3.13.so.1.0(_PyObject_MakeTpCall+0x1c6) [0x7f69a9183546]
#51  /nix/store/9yh9ak97gn659bk4d3n411fx6c0ng7s2-python3-3.13.5/lib/libpython3.13.so.1.0(_PyEval_EvalFrameDefault+0x12a2) [0x7f69a93c3102]
#52  /nix/store/9yh9ak97gn659bk4d3n411fx6c0ng7s2-python3-3.13.5/lib/libpython3.13.so.1.0(PyEval_EvalCode+0x157) [0x7f69a93d4ae7]
#53  /nix/store/9yh9ak97gn659bk4d3n411fx6c0ng7s2-python3-3.13.5/lib/libpython3.13.so.1.0(+0x3dbc6a) [0x7f69a93dbc6a]
#54  /nix/store/9yh9ak97gn659bk4d3n411fx6c0ng7s2-python3-3.13.5/lib/libpython3.13.so.1.0(+0x3dbea7) [0x7f69a93dbea7]
#55  /nix/store/9yh9ak97gn659bk4d3n411fx6c0ng7s2-python3-3.13.5/lib/libpython3.13.so.1.0(PyRun_StringFlags+0x7c) [0x7f69a93dd4ec]
#56  0x7f69a9d6d868 in Base::InterpreterSingleton::runString[abi:cxx11](char const*) from /nix/store/z97vfhpl8i04ngjba1405vs8q2fjqdhj-freecad-1.0.1/lib/libFreeCADBase.so+0x68
#57  0x7f69aaf86080 in Gui::Command::_runCommand(char const*, int, Gui::Command::DoCmd_Type, char const*) from /nix/store/z97vfhpl8i04ngjba1405vs8q2fjqdhj-freecad-1.0.1/lib/libFreeCADGui.so+0x90
#58  0x7f69aaf86210 in Gui::Command::_doCommand(char const*, int, Gui::Command::DoCmd_Type, char const*, ...) from /nix/store/z97vfhpl8i04ngjba1405vs8q2fjqdhj-freecad-1.0.1/lib/libFreeCADGui.so+0xe0
#59  0x7f69aae1a56e in Gui::Application::open(char const*, char const*) from /nix/store/z97vfhpl8i04ngjba1405vs8q2fjqdhj-freecad-1.0.1/lib/libFreeCADGui.so+0x4fe
#60  0x7f69aaf30197 in Gui::ModuleIO::openFile(QString const&) from /nix/store/z97vfhpl8i04ngjba1405vs8q2fjqdhj-freecad-1.0.1/lib/libFreeCADGui.so+0xe7
#61  0x7f6958cc0613 in StartGui::StartView::fileCardSelected(QModelIndex const&) from /nix/store/z97vfhpl8i04ngjba1405vs8q2fjqdhj-freecad-1.0.1/lib/StartGui.so+0x63
#62  /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Core.so.6(+0x225d6e) [0x7f69a6625d6e]
#63  0x7f69a7cccb6c in QAbstractItemView::clicked(QModelIndex const&) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x3c
#64  0x7f69a7cdadbf in QAbstractItemView::mouseReleaseEvent(QMouseEvent*) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x3bf
#65  0x7f69a7d2fb88 in QListView::mouseReleaseEvent(QMouseEvent*) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x28
#66  0x7f69a7a0d768 in QWidget::event(QEvent*) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x2d8
#67  0x7f69a7a677da in QFrame::event(QEvent*) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x3a
#68  0x7f69a65b7dce in QCoreApplicationPrivate::sendThroughObjectEventFilters(QObject*, QEvent*) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Core.so.6+0x8e
#69  0x7f69a79a1c1d in QApplicationPrivate::notify_helper(QObject*, QEvent*) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x7d
#70  0x7f69a79acaeb in QApplication::notify(QObject*, QEvent*) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Widgets.so.6+0xf0b
#71  0x7f69aaf1b8a8 in Gui::GUIApplication::notify(QObject*, QEvent*) from /nix/store/z97vfhpl8i04ngjba1405vs8q2fjqdhj-freecad-1.0.1/lib/libFreeCADGui.so+0xd8
#72  0x7f69a65b8098 in QCoreApplication::notifyInternal2(QObject*, QEvent*) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Core.so.6+0x178
#73  0x7f69a79ab439 in QApplicationPrivate::sendMouseEvent(QWidget*, QMouseEvent*, QWidget*, QWidget*, QWidget**, QPointer<QWidget>&, bool, bool) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x5f9
#74  /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Widgets.so.6(+0x222dff) [0x7f69a7a22dff]
#75  /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Widgets.so.6(+0x225930) [0x7f69a7a25930]
#76  0x7f69a79a1c2d in QApplicationPrivate::notify_helper(QObject*, QEvent*) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x8d
#77  0x7f69aaf1b8a8 in Gui::GUIApplication::notify(QObject*, QEvent*) from /nix/store/z97vfhpl8i04ngjba1405vs8q2fjqdhj-freecad-1.0.1/lib/libFreeCADGui.so+0xd8
#78  0x7f69a65b8098 in QCoreApplication::notifyInternal2(QObject*, QEvent*) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Core.so.6+0x178
#79  0x7f69a6e07406 in QGuiApplicationPrivate::processMouseEvent(QWindowSystemInterfacePrivate::MouseEvent*) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Gui.so.6+0x3d6
#80  0x7f69a6e76fb4 in QWindowSystemInterface::sendWindowSystemEvents(QFlags<QEventLoop::ProcessEventsFlag>) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Gui.so.6+0xb4
#81  0x7f69a6e771f0 in QWindowSystemInterface::flushWindowSystemEvents(QFlags<QEventLoop::ProcessEventsFlag>) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Gui.so.6+0x1a0
#82  0x7f69a6616f0a in QObject::event(QEvent*) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Core.so.6+0x16a
#83  0x7f69a79a1c2d in QApplicationPrivate::notify_helper(QObject*, QEvent*) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x8d
#84  0x7f69aaf1b8a8 in Gui::GUIApplication::notify(QObject*, QEvent*) from /nix/store/z97vfhpl8i04ngjba1405vs8q2fjqdhj-freecad-1.0.1/lib/libFreeCADGui.so+0xd8
#85  0x7f69a65b8098 in QCoreApplication::notifyInternal2(QObject*, QEvent*) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Core.so.6+0x178
#86  0x7f69a65bbf88 in QCoreApplicationPrivate::sendPostedEvents(QObject*, int, QThreadData*) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Core.so.6+0x358
#87  /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Core.so.6(+0x4e5f3f) [0x7f69a68e5f3f]
#88  /nix/store/kww24b3s330m61gy3n7fdl6517vpayv6-glib-2.84.3/lib/libglib-2.0.so.0(+0x62f6d) [0x7f69a5103f6d]
#89  /nix/store/kww24b3s330m61gy3n7fdl6517vpayv6-glib-2.84.3/lib/libglib-2.0.so.0(+0x652b8) [0x7f69a51062b8]
#90  /nix/store/kww24b3s330m61gy3n7fdl6517vpayv6-glib-2.84.3/lib/libglib-2.0.so.0(g_main_context_iteration+0x2f) [0x7f69a5106b4f]
#91  0x7f69a68e55d3 in QEventDispatcherGlib::processEvents(QFlags<QEventLoop::ProcessEventsFlag>) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Core.so.6+0x73
#92  0x7f69a65c6e4b in QEventLoop::exec(QFlags<QEventLoop::ProcessEventsFlag>) from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Core.so.6+0x1bb
#93  0x7f69a65c1ea1 in QCoreApplication::exec() from /nix/store/a7vlrrzdya0qsnsbwddmgpw873xj5mdb-qtbase-6.9.1/lib/libQt6Core.so.6+0xb1
#94  0x7f69aae29137 in Gui::Application::runApplication() from /nix/store/z97vfhpl8i04ngjba1405vs8q2fjqdhj-freecad-1.0.1/lib/libFreeCADGui.so+0xa67
#95  freecad() [0x407fc0]
#96  /nix/store/lmn7lwydprqibdkghw7wgcn21yhllz13-glibc-2.40-66/lib/libc.so.6(+0x2a4d8) [0x7f69a5c2a4d8]
#97  /nix/store/lmn7lwydprqibdkghw7wgcn21yhllz13-glibc-2.40-66/lib/libc.so.6(__libc_start_main+0x8b) [0x7f69a5c2a59b]
#98  freecad() [0x408325]
```
