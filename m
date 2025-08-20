From: "deftdawg" <deftdawg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Freecad: Freecad V1.0.1 seg fault on loading project / starting new project
Date: Wed, 20 Aug 2025 06:57:39 +0000
Message-ID: <434706.c3204447023@nixpkgs.nixlore.dev>
In-Reply-To: <434706@nixpkgs.nixlore.dev>
References: <434706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/434706#issuecomment-3204447023
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`Edit` -> `Preferences` -> `Displays` -> `Light Sources` also instantly crashes for me (AMD RX6900XT)
https://github.com/user-attachments/assets/23e1e5af-b53f-41cb-8e1a-0aa44d8269cb

Backtrace
```
#0  /nix/store/g2jzxk3s7cnkhh8yq55l4fbvf639zy37-glibc-2.40-66/lib/libc.so.6(+0x419c0) [0x7fa72f6419c0]
#1  /nix/store/pahwl2rq51dmwrn8czks27yy3sa3byg9-libX11-1.8.12/lib/libX11.so.6(XDefaultScreenOfDisplay+0) [0x7fa72f8e84f0]
#2  /nix/store/ldgdkk1kwrm4a8klwn7cr2hmf8rdhmsq-coin-4.0.4/lib/libCoin.so.80(+0x4bf088) [0x7fa7324bf088]
#3  /nix/store/ldgdkk1kwrm4a8klwn7cr2hmf8rdhmsq-coin-4.0.4/lib/libCoin.so.80(glxglue_init+0x3e) [0x7fa7324bf26e]
#4  /nix/store/ldgdkk1kwrm4a8klwn7cr2hmf8rdhmsq-coin-4.0.4/lib/libCoin.so.80(cc_glglue_instance+0x79d) [0x7fa7324bc59d]
#5  0x7fa73231be68 in SoGLRenderActionP::isDirectRendering(SoState const*) const from /nix/store/ldgdkk1kwrm4a8klwn7cr2hmf8rdhmsq-coin-4.0.4/lib/libCoin.so.80+0x48
#6  0x7fa73231e225 in SoGLRenderActionP::render(SoNode*) from /nix/store/ldgdkk1kwrm4a8klwn7cr2hmf8rdhmsq-coin-4.0.4/lib/libCoin.so.80+0xc5
#7  0x7fa732317632 in SoAction::apply(SoNode*) from /nix/store/ldgdkk1kwrm4a8klwn7cr2hmf8rdhmsq-coin-4.0.4/lib/libCoin.so.80+0x412
#8  0x7fa734cf2199 in Gui::SoBoxSelectionRenderAction::apply(SoNode*) from /nix/store/64b2r86xf9vwili457d9h28s9cypskzq-freecad-1.0.1/lib/libFreeCADGui.so+0x29
#9  0x7fa734e09da5 in Gui::View3DInventorViewer::renderScene() from /nix/store/64b2r86xf9vwili457d9h28s9cypskzq-freecad-1.0.1/lib/libFreeCADGui.so+0x155
#10  0x7fa734db8e85 in SIM::Coin3D::Quarter::QuarterWidget::paintEvent(QPaintEvent*) from /nix/store/64b2r86xf9vwili457d9h28s9cypskzq-freecad-1.0.1/lib/libFreeCADGui.so+0x1c5
#11  0x7fa734dc7f11 in SIM::Coin3D::Quarter::SoQTQuarterAdaptor::paintEvent(QPaintEvent*) from /nix/store/64b2r86xf9vwili457d9h28s9cypskzq-freecad-1.0.1/lib/libFreeCADGui.so+0x41
#12  0x7fa73140d768 in QWidget::event(QEvent*) from /nix/store/v34x0870c3yh62r17hlzpngz5v1ab17m-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x2d8
#13  0x7fa7314677da in QFrame::event(QEvent*) from /nix/store/v34x0870c3yh62r17hlzpngz5v1ab17m-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x3a
#14  0x7fa72ffb7dce in QCoreApplicationPrivate::sendThroughObjectEventFilters(QObject*, QEvent*) from /nix/store/v34x0870c3yh62r17hlzpngz5v1ab17m-qtbase-6.9.1/lib/libQt6Core.so.6+0x8e
#15  0x7fa7313a1c1d in QApplicationPrivate::notify_helper(QObject*, QEvent*) from /nix/store/v34x0870c3yh62r17hlzpngz5v1ab17m-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x7d
#16  0x7fa73491b8a8 in Gui::GUIApplication::notify(QObject*, QEvent*) from /nix/store/64b2r86xf9vwili457d9h28s9cypskzq-freecad-1.0.1/lib/libFreeCADGui.so+0xd8
#17  0x7fa72ffb8098 in QCoreApplication::notifyInternal2(QObject*, QEvent*) from /nix/store/v34x0870c3yh62r17hlzpngz5v1ab17m-qtbase-6.9.1/lib/libQt6Core.so.6+0x178
#18  0x7fa731403c44 in QWidgetPrivate::sendPaintEvent(QRegion const&) from /nix/store/v34x0870c3yh62r17hlzpngz5v1ab17m-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x64
#19  0x7fa736879f50 in QOpenGLWidget::event(QEvent*) from /nix/store/v34x0870c3yh62r17hlzpngz5v1ab17m-qtbase-6.9.1/lib/libQt6OpenGLWidgets.so.6+0x1b0
#20  0x7fa7313a1c2d in QApplicationPrivate::notify_helper(QObject*, QEvent*) from /nix/store/v34x0870c3yh62r17hlzpngz5v1ab17m-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x8d
#21  0x7fa73491b8a8 in Gui::GUIApplication::notify(QObject*, QEvent*) from /nix/store/64b2r86xf9vwili457d9h28s9cypskzq-freecad-1.0.1/lib/libFreeCADGui.so+0xd8
#22  0x7fa72ffb8098 in QCoreApplication::notifyInternal2(QObject*, QEvent*) from /nix/store/v34x0870c3yh62r17hlzpngz5v1ab17m-qtbase-6.9.1/lib/libQt6Core.so.6+0x178
#23  0x7fa731408dbd in QWidgetPrivate::show_helper() from /nix/store/v34x0870c3yh62r17hlzpngz5v1ab17m-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x8d
#24  0x7fa73140ce83 in QWidgetPrivate::setVisible(bool) from /nix/store/v34x0870c3yh62r17hlzpngz5v1ab17m-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x1d3
#25  0x7fa7314088de in QWidgetPrivate::showChildren(bool) from /nix/store/v34x0870c3yh62r17hlzpngz5v1ab17m-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x1be
#26  0x7fa731408d85 in QWidgetPrivate::show_helper() from /nix/store/v34x0870c3yh62r17hlzpngz5v1ab17m-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x55
#27  0x7fa73140ce83 in QWidgetPrivate::setVisible(bool) from /nix/store/v34x0870c3yh62r17hlzpngz5v1ab17m-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x1d3
#28  0x7fa7314088de in QWidgetPrivate::showChildren(bool) from /nix/store/v34x0870c3yh62r17hlzpngz5v1ab17m-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x1be
#29  0x7fa731408d85 in QWidgetPrivate::show_helper() from /nix/store/v34x0870c3yh62r17hlzpngz5v1ab17m-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x55
#30  0x7fa73140ce83 in QWidgetPrivate::setVisible(bool) from /nix/store/v34x0870c3yh62r17hlzpngz5v1ab17m-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x1d3
#31  0x7fa7314088de in QWidgetPrivate::showChildren(bool) from /nix/store/v34x0870c3yh62r17hlzpngz5v1ab17m-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x1be
#32  0x7fa731408d85 in QWidgetPrivate::show_helper() from /nix/store/v34x0870c3yh62r17hlzpngz5v1ab17m-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x55
#33  0x7fa73140ce83 in QWidgetPrivate::setVisible(bool) from /nix/store/v34x0870c3yh62r17hlzpngz5v1ab17m-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x1d3
#34  0x7fa7313e514d in QStackedLayout::setCurrentIndex(int) from /nix/store/v34x0870c3yh62r17hlzpngz5v1ab17m-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x1ad
#35  0x7fa734b473fa in Gui::Dialog::DlgPreferencesImp::onPageSelected(QModelIndex const&) from /nix/store/64b2r86xf9vwili457d9h28s9cypskzq-freecad-1.0.1/lib/libFreeCADGui.so+0x9a
#36  /nix/store/v34x0870c3yh62r17hlzpngz5v1ab17m-qtbase-6.9.1/lib/libQt6Core.so.6(+0x225d6e) [0x7fa730025d6e]
#37  0x7fa7316ccb6c in QAbstractItemView::clicked(QModelIndex const&) from /nix/store/v34x0870c3yh62r17hlzpngz5v1ab17m-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x3c
#38  0x7fa7316dadbf in QAbstractItemView::mouseReleaseEvent(QMouseEvent*) from /nix/store/v34x0870c3yh62r17hlzpngz5v1ab17m-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x3bf
#39  0x7fa73140d768 in QWidget::event(QEvent*) from /nix/store/v34x0870c3yh62r17hlzpngz5v1ab17m-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x2d8
#40  0x7fa7314677da in QFrame::event(QEvent*) from /nix/store/v34x0870c3yh62r17hlzpngz5v1ab17m-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x3a
#41  0x7fa72ffb7dce in QCoreApplicationPrivate::sendThroughObjectEventFilters(QObject*, QEvent*) from /nix/store/v34x0870c3yh62r17hlzpngz5v1ab17m-qtbase-6.9.1/lib/libQt6Core.so.6+0x8e
#42  0x7fa7313a1c1d in QApplicationPrivate::notify_helper(QObject*, QEvent*) from /nix/store/v34x0870c3yh62r17hlzpngz5v1ab17m-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x7d
#43  0x7fa7313acaeb in QApplication::notify(QObject*, QEvent*) from /nix/store/v34x0870c3yh62r17hlzpngz5v1ab17m-qtbase-6.9.1/lib/libQt6Widgets.so.6+0xf0b
#44  0x7fa73491b8a8 in Gui::GUIApplication::notify(QObject*, QEvent*) from /nix/store/64b2r86xf9vwili457d9h28s9cypskzq-freecad-1.0.1/lib/libFreeCADGui.so+0xd8
#45  0x7fa72ffb8098 in QCoreApplication::notifyInternal2(QObject*, QEvent*) from /nix/store/v34x0870c3yh62r17hlzpngz5v1ab17m-qtbase-6.9.1/lib/libQt6Core.so.6+0x178
#46  0x7fa7313ab439 in QApplicationPrivate::sendMouseEvent(QWidget*, QMouseEvent*, QWidget*, QWidget*, QWidget**, QPointer<QWidget>&, bool, bool) from /nix/store/v34x0870c3yh62r17hlzpngz5v1ab17m-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x5f9
#47  /nix/store/v34x0870c3yh62r17hlzpngz5v1ab17m-qtbase-6.9.1/lib/libQt6Widgets.so.6(+0x222dff) [0x7fa731422dff]
#48  /nix/store/v34x0870c3yh62r17hlzpngz5v1ab17m-qtbase-6.9.1/lib/libQt6Widgets.so.6(+0x225930) [0x7fa731425930]
#49  0x7fa7313a1c2d in QApplicationPrivate::notify_helper(QObject*, QEvent*) from /nix/store/v34x0870c3yh62r17hlzpngz5v1ab17m-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x8d
#50  0x7fa73491b8a8 in Gui::GUIApplication::notify(QObject*, QEvent*) from /nix/store/64b2r86xf9vwili457d9h28s9cypskzq-freecad-1.0.1/lib/libFreeCADGui.so+0xd8
#51  0x7fa72ffb8098 in QCoreApplication::notifyInternal2(QObject*, QEvent*) from /nix/store/v34x0870c3yh62r17hlzpngz5v1ab17m-qtbase-6.9.1/lib/libQt6Core.so.6+0x178
#52  0x7fa730807406 in QGuiApplicationPrivate::processMouseEvent(QWindowSystemInterfacePrivate::MouseEvent*) from /nix/store/v34x0870c3yh62r17hlzpngz5v1ab17m-qtbase-6.9.1/lib/libQt6Gui.so.6+0x3d6
#53  0x7fa730876fb4 in QWindowSystemInterface::sendWindowSystemEvents(QFlags<QEventLoop::ProcessEventsFlag>) from /nix/store/v34x0870c3yh62r17hlzpngz5v1ab17m-qtbase-6.9.1/lib/libQt6Gui.so.6+0xb4
#54  0x7fa7308771f0 in QWindowSystemInterface::flushWindowSystemEvents(QFlags<QEventLoop::ProcessEventsFlag>) from /nix/store/v34x0870c3yh62r17hlzpngz5v1ab17m-qtbase-6.9.1/lib/libQt6Gui.so.6+0x1a0
#55  0x7fa730016f0a in QObject::event(QEvent*) from /nix/store/v34x0870c3yh62r17hlzpngz5v1ab17m-qtbase-6.9.1/lib/libQt6Core.so.6+0x16a
#56  0x7fa7313a1c2d in QApplicationPrivate::notify_helper(QObject*, QEvent*) from /nix/store/v34x0870c3yh62r17hlzpngz5v1ab17m-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x8d
#57  0x7fa73491b8a8 in Gui::GUIApplication::notify(QObject*, QEvent*) from /nix/store/64b2r86xf9vwili457d9h28s9cypskzq-freecad-1.0.1/lib/libFreeCADGui.so+0xd8
#58  0x7fa72ffb8098 in QCoreApplication::notifyInternal2(QObject*, QEvent*) from /nix/store/v34x0870c3yh62r17hlzpngz5v1ab17m-qtbase-6.9.1/lib/libQt6Core.so.6+0x178
#59  0x7fa72ffbbf88 in QCoreApplicationPrivate::sendPostedEvents(QObject*, int, QThreadData*) from /nix/store/v34x0870c3yh62r17hlzpngz5v1ab17m-qtbase-6.9.1/lib/libQt6Core.so.6+0x358
#60  /nix/store/v34x0870c3yh62r17hlzpngz5v1ab17m-qtbase-6.9.1/lib/libQt6Core.so.6(+0x4e5f3f) [0x7fa7302e5f3f]
#61  /nix/store/syzi2bpl8j599spgvs20xjkjzcw758as-glib-2.84.3/lib/libglib-2.0.so.0(+0x62f6d) [0x7fa72eb03f6d]
#62  /nix/store/syzi2bpl8j599spgvs20xjkjzcw758as-glib-2.84.3/lib/libglib-2.0.so.0(+0x652b8) [0x7fa72eb062b8]
#63  /nix/store/syzi2bpl8j599spgvs20xjkjzcw758as-glib-2.84.3/lib/libglib-2.0.so.0(g_main_context_iteration+0x2f) [0x7fa72eb06b4f]
#64  0x7fa7302e55d3 in QEventDispatcherGlib::processEvents(QFlags<QEventLoop::ProcessEventsFlag>) from /nix/store/v34x0870c3yh62r17hlzpngz5v1ab17m-qtbase-6.9.1/lib/libQt6Core.so.6+0x73
#65  0x7fa72ffc6e4b in QEventLoop::exec(QFlags<QEventLoop::ProcessEventsFlag>) from /nix/store/v34x0870c3yh62r17hlzpngz5v1ab17m-qtbase-6.9.1/lib/libQt6Core.so.6+0x1bb
#66  0x7fa73165be9d in QDialog::exec() from /nix/store/v34x0870c3yh62r17hlzpngz5v1ab17m-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x1fd
#67  0x7fa7349c918f in StdCmdDlgPreferences::activated(int) from /nix/store/64b2r86xf9vwili457d9h28s9cypskzq-freecad-1.0.1/lib/libFreeCADGui.so+0x8f
#68  0x7fa73498c555 in Gui::Command::_invoke(int, bool) from /nix/store/64b2r86xf9vwili457d9h28s9cypskzq-freecad-1.0.1/lib/libFreeCADGui.so+0x265
#69  0x7fa73498ca06 in Gui::Command::invoke(int, Gui::Command::TriggerSource) from /nix/store/64b2r86xf9vwili457d9h28s9cypskzq-freecad-1.0.1/lib/libFreeCADGui.so+0x126
#70  /nix/store/v34x0870c3yh62r17hlzpngz5v1ab17m-qtbase-6.9.1/lib/libQt6Core.so.6(+0x225d6e) [0x7fa730025d6e]
#71  0x7fa730cbfaa4 in QAction::triggered(bool) from /nix/store/v34x0870c3yh62r17hlzpngz5v1ab17m-qtbase-6.9.1/lib/libQt6Gui.so.6+0x44
#72  0x7fa730cc2faf in QAction::activate(QAction::ActionEvent) from /nix/store/v34x0870c3yh62r17hlzpngz5v1ab17m-qtbase-6.9.1/lib/libQt6Gui.so.6+0x10f
#73  /nix/store/v34x0870c3yh62r17hlzpngz5v1ab17m-qtbase-6.9.1/lib/libQt6Widgets.so.6(+0x3b330c) [0x7fa7315b330c]
#74  /nix/store/v34x0870c3yh62r17hlzpngz5v1ab17m-qtbase-6.9.1/lib/libQt6Widgets.so.6(+0x3bc730) [0x7fa7315bc730]
#75  0x7fa73140d768 in QWidget::event(QEvent*) from /nix/store/v34x0870c3yh62r17hlzpngz5v1ab17m-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x2d8
#76  0x7fa7313a1c2d in QApplicationPrivate::notify_helper(QObject*, QEvent*) from /nix/store/v34x0870c3yh62r17hlzpngz5v1ab17m-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x8d
#77  0x7fa7313acaeb in QApplication::notify(QObject*, QEvent*) from /nix/store/v34x0870c3yh62r17hlzpngz5v1ab17m-qtbase-6.9.1/lib/libQt6Widgets.so.6+0xf0b
#78  0x7fa73491b8a8 in Gui::GUIApplication::notify(QObject*, QEvent*) from /nix/store/64b2r86xf9vwili457d9h28s9cypskzq-freecad-1.0.1/lib/libFreeCADGui.so+0xd8
#79  0x7fa72ffb8098 in QCoreApplication::notifyInternal2(QObject*, QEvent*) from /nix/store/v34x0870c3yh62r17hlzpngz5v1ab17m-qtbase-6.9.1/lib/libQt6Core.so.6+0x178
#80  0x7fa7313ab439 in QApplicationPrivate::sendMouseEvent(QWidget*, QMouseEvent*, QWidget*, QWidget*, QWidget**, QPointer<QWidget>&, bool, bool) from /nix/store/v34x0870c3yh62r17hlzpngz5v1ab17m-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x5f9
#81  /nix/store/v34x0870c3yh62r17hlzpngz5v1ab17m-qtbase-6.9.1/lib/libQt6Widgets.so.6(+0x22326b) [0x7fa73142326b]
#82  /nix/store/v34x0870c3yh62r17hlzpngz5v1ab17m-qtbase-6.9.1/lib/libQt6Widgets.so.6(+0x225930) [0x7fa731425930]
#83  0x7fa7313a1c2d in QApplicationPrivate::notify_helper(QObject*, QEvent*) from /nix/store/v34x0870c3yh62r17hlzpngz5v1ab17m-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x8d
#84  0x7fa73491b8a8 in Gui::GUIApplication::notify(QObject*, QEvent*) from /nix/store/64b2r86xf9vwili457d9h28s9cypskzq-freecad-1.0.1/lib/libFreeCADGui.so+0xd8
#85  0x7fa72ffb8098 in QCoreApplication::notifyInternal2(QObject*, QEvent*) from /nix/store/v34x0870c3yh62r17hlzpngz5v1ab17m-qtbase-6.9.1/lib/libQt6Core.so.6+0x178
#86  0x7fa730807406 in QGuiApplicationPrivate::processMouseEvent(QWindowSystemInterfacePrivate::MouseEvent*) from /nix/store/v34x0870c3yh62r17hlzpngz5v1ab17m-qtbase-6.9.1/lib/libQt6Gui.so.6+0x3d6
#87  0x7fa730876fb4 in QWindowSystemInterface::sendWindowSystemEvents(QFlags<QEventLoop::ProcessEventsFlag>) from /nix/store/v34x0870c3yh62r17hlzpngz5v1ab17m-qtbase-6.9.1/lib/libQt6Gui.so.6+0xb4
#88  0x7fa7308771f0 in QWindowSystemInterface::flushWindowSystemEvents(QFlags<QEventLoop::ProcessEventsFlag>) from /nix/store/v34x0870c3yh62r17hlzpngz5v1ab17m-qtbase-6.9.1/lib/libQt6Gui.so.6+0x1a0
#89  0x7fa730016f0a in QObject::event(QEvent*) from /nix/store/v34x0870c3yh62r17hlzpngz5v1ab17m-qtbase-6.9.1/lib/libQt6Core.so.6+0x16a
#90  0x7fa7313a1c2d in QApplicationPrivate::notify_helper(QObject*, QEvent*) from /nix/store/v34x0870c3yh62r17hlzpngz5v1ab17m-qtbase-6.9.1/lib/libQt6Widgets.so.6+0x8d
#91  0x7fa73491b8a8 in Gui::GUIApplication::notify(QObject*, QEvent*) from /nix/store/64b2r86xf9vwili457d9h28s9cypskzq-freecad-1.0.1/lib/libFreeCADGui.so+0xd8
#92  0x7fa72ffb8098 in QCoreApplication::notifyInternal2(QObject*, QEvent*) from /nix/store/v34x0870c3yh62r17hlzpngz5v1ab17m-qtbase-6.9.1/lib/libQt6Core.so.6+0x178
#93  0x7fa72ffbbf88 in QCoreApplicationPrivate::sendPostedEvents(QObject*, int, QThreadData*) from /nix/store/v34x0870c3yh62r17hlzpngz5v1ab17m-qtbase-6.9.1/lib/libQt6Core.so.6+0x358
#94  /nix/store/v34x0870c3yh62r17hlzpngz5v1ab17m-qtbase-6.9.1/lib/libQt6Core.so.6(+0x4e5f3f) [0x7fa7302e5f3f]
#95  /nix/store/syzi2bpl8j599spgvs20xjkjzcw758as-glib-2.84.3/lib/libglib-2.0.so.0(+0x62f6d) [0x7fa72eb03f6d]
#96  /nix/store/syzi2bpl8j599spgvs20xjkjzcw758as-glib-2.84.3/lib/libglib-2.0.so.0(+0x652b8) [0x7fa72eb062b8]
#97  /nix/store/syzi2bpl8j599spgvs20xjkjzcw758as-glib-2.84.3/lib/libglib-2.0.so.0(g_main_context_iteration+0x2f) [0x7fa72eb06b4f]
#98  0x7fa7302e55d3 in QEventDispatcherGlib::processEvents(QFlags<QEventLoop::ProcessEventsFlag>) from /nix/store/v34x0870c3yh62r17hlzpngz5v1ab17m-qtbase-6.9.1/lib/libQt6Core.so.6+0x73
#99  0x7fa72ffc6e4b in QEventLoop::exec(QFlags<QEventLoop::ProcessEventsFlag>) from /nix/store/v34x0870c3yh62r17hlzpngz5v1ab17m-qtbase-6.9.1/lib/libQt6Core.so.6+0x1bb
#100  0x7fa72ffc1ea1 in QCoreApplication::exec() from /nix/store/v34x0870c3yh62r17hlzpngz5v1ab17m-qtbase-6.9.1/lib/libQt6Core.so.6+0xb1
#101  0x7fa734829137 in Gui::Application::runApplication() from /nix/store/64b2r86xf9vwili457d9h28s9cypskzq-freecad-1.0.1/lib/libFreeCADGui.so+0xa67
#102  freecad() [0x407fc0]
#103  /nix/store/g2jzxk3s7cnkhh8yq55l4fbvf639zy37-glibc-2.40-66/lib/libc.so.6(+0x2a4d8) [0x7fa72f62a4d8]
#104  /nix/store/g2jzxk3s7cnkhh8yq55l4fbvf639zy37-glibc-2.40-66/lib/libc.so.6(__libc_start_main+0x8b) [0x7fa72f62a59b]
#105  freecad() [0x408325]
```
