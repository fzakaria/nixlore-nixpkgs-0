From: "cktiel" <cktiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: freecad: segfault on polar pattern
Date: Thu, 26 Nov 2026 19:28:00 +0000
Message-ID: <593779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/593779
X-GitHub-Login: cktiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Beta (26.11)

### Describe the bug

Freecad segfaults when trying to use the polar pattern function

### Steps to reproduce

1. Open freecad 1.1.4
2. Open this project (Yes i know its awful)
[choinka.FCStd.gz](https://github.com/user-attachments/files/35481252/choinka.FCStd.gz)
3.Try to create a polar pattern on fillet002

### Minimal reproducer
```nix

```
### Expected behaviour

Polar works

### Screenshots

https://github.com/user-attachments/assets/37f7da64-ce1b-41bd-a5e9-fc7a42ad4d85

### Relevant log output
```console
[papugarz@mruwka:~]$ freecad
FreeCAD 1.1.4, Libs: 1.1.4RUnknown
(C) 2001-1980 FreeCAD contributors
FreeCAD is free and open-source software licensed under the terms of LGPL2+ license.

Program received signal SIGSEGV, Segmentation fault.
#0  /nix/store/r3hvhzl5fxhrgn0rfy5g7rda17702pj4-glibc-2.44-57/lib/libc.so.6(+0x429f0) [0x7f21072429f0]
#1  0x7f20bba44e15 in Extrema_ExtCC::Perform() from /nix/store/gj4v6hmj671gd7rhnvan5fd7v92z0ncb-opencascade-occt-7.9.3/lib/libTKGeomBase.so.7.9+0x105
#2  0x7f20bba46169 in Extrema_ExtCC::Extrema_ExtCC(Adaptor3d_Curve const&, Adaptor3d_Curve const&, double, double, double, double, double, double) from /nix/store/gj4v6hmj671gd7rhnvan5fd7v92z0ncb-opencascade-occt-7.9.3/lib/libTKGeomBase.so.7.9+0x2a9
#3  0x7f20bc80fe74 in BRepClass3d_BndBoxTreeSelectorLine::Accept(int const&) from /nix/store/gj4v6hmj671gd7rhnvan5fd7v92z0ncb-opencascade-occt-7.9.3/lib/libTKTopAlgo.so.7.9+0x144
#4  /nix/store/gj4v6hmj671gd7rhnvan5fd7v92z0ncb-opencascade-occt-7.9.3/lib/libTKTopAlgo.so.7.9(+0x212965) [0x7f20bc812965]
#5  0x7f20bc813de4 in BRepClass3d_SClassifier::Perform(BRepClass3d_SolidExplorer&, gp_Pnt const&, double) from /nix/store/gj4v6hmj671gd7rhnvan5fd7v92z0ncb-opencascade-occt-7.9.3/lib/libTKTopAlgo.so.7.9+0x134
#6  0x7f20bd689dbe in BOPTools_AlgoTools::ComputeState(gp_Pnt const&, TopoDS_Solid const&, double, opencascade::handle<IntTools_Context> const&) from /nix/store/gj4v6hmj671gd7rhnvan5fd7v92z0ncb-opencascade-occt-7.9.3/lib/libTKBO.so.7.9+0x2e
#7  0x7f20bd691063 in BOPTools_AlgoTools::ComputeState(TopoDS_Edge const&, TopoDS_Solid const&, double, opencascade::handle<IntTools_Context> const&) from /nix/store/gj4v6hmj671gd7rhnvan5fd7v92z0ncb-opencascade-occt-7.9.3/lib/libTKBO.so.7.9+0xc3
#8  0x7f20bd691282 in BOPTools_AlgoTools::ComputeState(TopoDS_Face const&, TopoDS_Solid const&, double, NCollection_IndexedMap<TopoDS_Shape, TopTools_ShapeMapHasher> const&, opencascade::handle<IntTools_Context> const&) from /nix/store/gj4v6hmj671gd7rhnvan5fd7v92z0ncb-opencascade-occt-7.9.3/lib/libTKBO.so.7.9+0x112
#9  0x7f20bd693417 in BOPTools_AlgoTools::IsInternalFace(TopoDS_Face const&, TopoDS_Solid const&, NCollection_IndexedDataMap<TopoDS_Shape, NCollection_List<TopoDS_Shape>, TopTools_ShapeMapHasher>&, double, opencascade::handle<IntTools_Context> const&) from /nix/store/gj4v6hmj671gd7rhnvan5fd7v92z0ncb-opencascade-occt-7.9.3/lib/libTKBO.so.7.9+0x267
#10  0x7f20bd664e62 in BOPAlgo_FillIn3DParts::Perform() from /nix/store/gj4v6hmj671gd7rhnvan5fd7v92z0ncb-opencascade-occt-7.9.3/lib/libTKBO.so.7.9+0x1062
#11  0x7f20bd66d9ea in OSD_ThreadPool::Job<BOPTools_Parallel::ContextFunctor2<NCollection_DynamicArray<BOPAlgo_FillIn3DParts>, IntTools_Context> >::Perform(int) from /nix/store/gj4v6hmj671gd7rhnvan5fd7v92z0ncb-opencascade-occt-7.9.3/lib/libTKBO.so.7.9+0xba
#12  0x7f20baea318d in OSD_ThreadPool::performJob(opencascade::handle<Standard_Failure>&, OSD_ThreadPool::JobInterface*, int) from /nix/store/gj4v6hmj671gd7rhnvan5fd7v92z0ncb-opencascade-occt-7.9.3/lib/libTKernel.so.7.9+0x5d
#13  0x7f20baea3c20 in OSD_ThreadPool::Launcher::run(OSD_ThreadPool::JobInterface&) from /nix/store/gj4v6hmj671gd7rhnvan5fd7v92z0ncb-opencascade-occt-7.9.3/lib/libTKernel.so.7.9+0x60
#14  0x7f20baea3c71 in OSD_ThreadPool::Launcher::perform(OSD_ThreadPool::JobInterface&) from /nix/store/gj4v6hmj671gd7rhnvan5fd7v92z0ncb-opencascade-occt-7.9.3/lib/libTKernel.so.7.9+0x11
#15  0x7f20bd66e861 in void BOPTools_Parallel::Perform<NCollection_DynamicArray<BOPAlgo_FillIn3DParts>, IntTools_Context>(bool, NCollection_DynamicArray<BOPAlgo_FillIn3DParts>&, opencascade::handle<IntTools_Context>&) from /nix/store/gj4v6hmj671gd7rhnvan5fd7v92z0ncb-opencascade-occt-7.9.3/lib/libTKBO.so.7.9+0x151
#16  0x7f20bd66aef6 in BOPAlgo_Tools::ClassifyFaces(NCollection_List<TopoDS_Shape> const&, NCollection_List<TopoDS_Shape> const&, bool, opencascade::handle<IntTools_Context>&, NCollection_IndexedDataMap<TopoDS_Shape, NCollection_List<TopoDS_Shape>, TopTools_ShapeMapHasher>&, NCollection_DataMap<TopoDS_Shape, Bnd_Box, TopTools_ShapeMapHasher> const&, NCollection_DataMap<TopoDS_Shape, NCollection_List<TopoDS_Shape>, TopTools_ShapeMapHasher> const&, Message_ProgressRange const&) from /nix/store/gj4v6hmj671gd7rhnvan5fd7v92z0ncb-opencascade-occt-7.9.3/lib/libTKBO.so.7.9+0xd26
#17  0x7f20bd59d941 in BOPAlgo_Builder::FillIn3DParts(NCollection_DataMap<TopoDS_Shape, TopoDS_Shape, TopTools_ShapeMapHasher>&, Message_ProgressRange const&) from /nix/store/gj4v6hmj671gd7rhnvan5fd7v92z0ncb-opencascade-occt-7.9.3/lib/libTKBO.so.7.9+0x1af1
#18  0x7f20bd5a14d0 in BOPAlgo_Builder::FillImagesSolids(Message_ProgressRange const&) from /nix/store/gj4v6hmj671gd7rhnvan5fd7v92z0ncb-opencascade-occt-7.9.3/lib/libTKBO.so.7.9+0x1f0
#19  0x7f20bd579d6f in BOPAlgo_BOP::PerformInternal1(BOPAlgo_PaveFiller const&, Message_ProgressRange const&) from /nix/store/gj4v6hmj671gd7rhnvan5fd7v92z0ncb-opencascade-occt-7.9.3/lib/libTKBO.so.7.9+0x50f
#20  0x7f20bd57ebff in BOPAlgo_Builder::PerformInternal(BOPAlgo_PaveFiller const&, Message_ProgressRange const&) from /nix/store/gj4v6hmj671gd7rhnvan5fd7v92z0ncb-opencascade-occt-7.9.3/lib/libTKBO.so.7.9+0x6f
#21  0x7f20bd532e2b in BRepAlgoAPI_BuilderAlgo::BuildResult(Message_ProgressRange const&) from /nix/store/gj4v6hmj671gd7rhnvan5fd7v92z0ncb-opencascade-occt-7.9.3/lib/libTKBO.so.7.9+0x5b
#22  0x7f20bd530c40 in BRepAlgoAPI_BooleanOperation::Build(Message_ProgressRange const&) from /nix/store/gj4v6hmj671gd7rhnvan5fd7v92z0ncb-opencascade-occt-7.9.3/lib/libTKBO.so.7.9+0x640
#23  0x7f20c0a7f4ee in FCBRepAlgoAPI_BooleanOperation::Build(Message_ProgressRange const&) from /nix/store/vnrgfwshfikghq3k46m5q2l8nmwgiwna-freecad-1.1.4/lib/Part.so+0x7e
#24  0x7f20c09faf41 in Part::TopoShape::makeElementBoolean(char const*, std::vector<Part::TopoShape, std::allocator<Part::TopoShape> > const&, char const*, double) from /nix/store/vnrgfwshfikghq3k46m5q2l8nmwgiwna-freecad-1.1.4/lib/Part.so+0xa91
#25  0x7f20ba9c6409 in Part::TopoShape::makeElementCut(Part::TopoShape const&, char const*, double) const from /nix/store/vnrgfwshfikghq3k46m5q2l8nmwgiwna-freecad-1.1.4/lib/_PartDesign.so+0x129
#26  0x7f20ba9c493d in PartDesign::DressUp::getAddSubShape(Part::TopoShape&, Part::TopoShape&) from /nix/store/vnrgfwshfikghq3k46m5q2l8nmwgiwna-freecad-1.1.4/lib/_PartDesign.so+0x73d
#27  0x7f20ba92917b in PartDesign::Transformed::execute() from /nix/store/vnrgfwshfikghq3k46m5q2l8nmwgiwna-freecad-1.1.4/lib/_PartDesign.so+0x8eb
#28  0x7f210c19a5ba in App::DocumentObject::recompute() from /nix/store/vnrgfwshfikghq3k46m5q2l8nmwgiwna-freecad-1.1.4/lib/libFreeCADApp.so+0xba
#29  0x7f20c07436ee in Part::Feature::recompute() from /nix/store/vnrgfwshfikghq3k46m5q2l8nmwgiwna-freecad-1.1.4/lib/Part.so+0xe
#30  0x7f210c140534 in App::Document::_recomputeFeature(App::DocumentObject*) from /nix/store/vnrgfwshfikghq3k46m5q2l8nmwgiwna-freecad-1.1.4/lib/libFreeCADApp.so+0x354
#31  0x7f210c147b96 in App::Document::recompute(std::vector<App::DocumentObject*, std::allocator<App::DocumentObject*> > const&, bool, bool*, int) from /nix/store/vnrgfwshfikghq3k46m5q2l8nmwgiwna-freecad-1.1.4/lib/libFreeCADApp.so+0x666
#32  0x7f210c2119e4 in App::DocumentPy::recompute(_object*) from /nix/store/vnrgfwshfikghq3k46m5q2l8nmwgiwna-freecad-1.1.4/lib/libFreeCADApp.so+0x3f4
#33  0x7f210c211b11 in App::DocumentPy::staticCallback_recompute(_object*, _object*) from /nix/store/vnrgfwshfikghq3k46m5q2l8nmwgiwna-freecad-1.1.4/lib/libFreeCADApp.so+0x31
#34  /nix/store/bya4ansy58az5133kryqp2cvrxbnz8qy-python3-3.14.10/lib/libpython3.14.so.1.0(+0x19b767) [0x7f210a79b767]
#35  /nix/store/bya4ansy58az5133kryqp2cvrxbnz8qy-python3-3.14.10/lib/libpython3.14.so.1.0(_PyObject_MakeTpCall+0xca) [0x7f210a71177a]
#36  /nix/store/bya4ansy58az5133kryqp2cvrxbnz8qy-python3-3.14.10/lib/libpython3.14.so.1.0(_PyEval_EvalFrameDefault+0x5ba5) [0x7f210a8cb8e5]
#37  /nix/store/bya4ansy58az5133kryqp2cvrxbnz8qy-python3-3.14.10/lib/libpython3.14.so.1.0(+0x2d85cd) [0x7f210a8d85cd]
#38  /nix/store/bya4ansy58az5133kryqp2cvrxbnz8qy-python3-3.14.10/lib/libpython3.14.so.1.0(PyEval_EvalCode+0xd9) [0x7f210a8c4a99]
#39  /nix/store/bya4ansy58az5133kryqp2cvrxbnz8qy-python3-3.14.10/lib/libpython3.14.so.1.0(+0x38452a) [0x7f210a98452a]
#40  /nix/store/bya4ansy58az5133kryqp2cvrxbnz8qy-python3-3.14.10/lib/libpython3.14.so.1.0(PyRun_StringFlags+0x9c) [0x7f210a984b3c]
#41  0x7f210bbf96e6 in Base::InterpreterSingleton::runString[abi:cxx11](char const*) from /nix/store/vnrgfwshfikghq3k46m5q2l8nmwgiwna-freecad-1.1.4/lib/libFreeCADBase.so+0x66
#42  0x7f210d266e60 in Gui::Command::_runCommand(char const*, int, Gui::Command::DoCmd_Type, char const*) from /nix/store/vnrgfwshfikghq3k46m5q2l8nmwgiwna-freecad-1.1.4/lib/libFreeCADGui.so+0x90
#43  0x7f210d266fd7 in Gui::Command::_doCommand(char const*, int, Gui::Command::DoCmd_Type, char const*, ...) from /nix/store/vnrgfwshfikghq3k46m5q2l8nmwgiwna-freecad-1.1.4/lib/libFreeCADGui.so+0xd7
#44  0x7f210d2671ad in Gui::Command::updateActive() from /nix/store/vnrgfwshfikghq3k46m5q2l8nmwgiwna-freecad-1.1.4/lib/libFreeCADGui.so+0x3d
#45  /nix/store/vnrgfwshfikghq3k46m5q2l8nmwgiwna-freecad-1.1.4/lib/PartDesignGui.so(+0x17e9b5) [0x7f207697e9b5]
#46  /nix/store/vnrgfwshfikghq3k46m5q2l8nmwgiwna-freecad-1.1.4/lib/PartDesignGui.so(+0x1813ff) [0x7f20769813ff]
#47  0x7f2076983595 in prepareTransformed(PartDesign::Body*, Gui::Command*, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, std::function<void (App::DocumentObject*, std::vector<App::DocumentObject*, std::allocator<App::DocumentObject*> >)>) from /nix/store/vnrgfwshfikghq3k46m5q2l8nmwgiwna-freecad-1.1.4/lib/PartDesignGui.so+0x535
#48  0x7f2076983eeb in CmdPartDesignPolarPattern::activated(int) from /nix/store/vnrgfwshfikghq3k46m5q2l8nmwgiwna-freecad-1.1.4/lib/PartDesignGui.so+0x8b
#49  0x7f210d26d633 in Gui::Command::_invoke(int, bool) from /nix/store/vnrgfwshfikghq3k46m5q2l8nmwgiwna-freecad-1.1.4/lib/libFreeCADGui.so+0x263
#50  0x7f210d26db17 in Gui::Command::invoke(int, Gui::Command::TriggerSource) from /nix/store/vnrgfwshfikghq3k46m5q2l8nmwgiwna-freecad-1.1.4/lib/libFreeCADGui.so+0x1a7
#51  /nix/store/12sd69v2zqs0x4xys6af45hcck74mjhl-qtbase-6.12.0/lib/libQt6Core.so.6(+0x24b537) [0x7f2107c4b537]
#52  0x7f2108936e0a in QAction::triggered(bool) from /nix/store/12sd69v2zqs0x4xys6af45hcck74mjhl-qtbase-6.12.0/lib/libQt6Gui.so.6+0x4a
#53  0x7f210893a40c in QAction::activate(QAction::ActionEvent) from /nix/store/12sd69v2zqs0x4xys6af45hcck74mjhl-qtbase-6.12.0/lib/libQt6Gui.so.6+0x11c
#54  /nix/store/12sd69v2zqs0x4xys6af45hcck74mjhl-qtbase-6.12.0/lib/libQt6Widgets.so.6(+0x313f02) [0x7f2109113f02]
#55  0x7f210911408f in QAbstractButton::mouseReleaseEvent(QMouseEvent*) from /nix/store/12sd69v2zqs0x4xys6af45hcck74mjhl-qtbase-6.12.0/lib/libQt6Widgets.so.6+0x13f
#56  0x7f2109271e70 in QToolButton::mouseReleaseEvent(QMouseEvent*) from /nix/store/12sd69v2zqs0x4xys6af45hcck74mjhl-qtbase-6.12.0/lib/libQt6Widgets.so.6+0x30
#57  0x7f2109020678 in QWidget::event(QEvent*) from /nix/store/12sd69v2zqs0x4xys6af45hcck74mjhl-qtbase-6.12.0/lib/libQt6Widgets.so.6+0x228
#58  0x7f2108fac17e in QApplicationPrivate::notify_helper(QObject*, QEvent*) from /nix/store/12sd69v2zqs0x4xys6af45hcck74mjhl-qtbase-6.12.0/lib/libQt6Widgets.so.6+0x8e
#59  0x7f2108fb71f2 in QApplication::notify(QObject*, QEvent*) from /nix/store/12sd69v2zqs0x4xys6af45hcck74mjhl-qtbase-6.12.0/lib/libQt6Widgets.so.6+0xf12
#60  0x7f210d1e1a08 in Gui::GUIApplication::notify(QObject*, QEvent*) from /nix/store/vnrgfwshfikghq3k46m5q2l8nmwgiwna-freecad-1.1.4/lib/libFreeCADGui.so+0xd8
#61  0x7f2107bcfd98 in QCoreApplication::notifyInternal2(QObject*, QEvent*) from /nix/store/12sd69v2zqs0x4xys6af45hcck74mjhl-qtbase-6.12.0/lib/libQt6Core.so.6+0x168
#62  0x7f2108fb5919 in QApplicationPrivate::sendMouseEvent(QWidget*, QMouseEvent*, QWidget*, QWidget*, QWidget**, QPointer<QWidget>&, bool, bool) from /nix/store/12sd69v2zqs0x4xys6af45hcck74mjhl-qtbase-6.12.0/lib/libQt6Widgets.so.6+0x549
#63  /nix/store/12sd69v2zqs0x4xys6af45hcck74mjhl-qtbase-6.12.0/lib/libQt6Widgets.so.6(+0x2370fa) [0x7f21090370fa]
#64  /nix/store/12sd69v2zqs0x4xys6af45hcck74mjhl-qtbase-6.12.0/lib/libQt6Widgets.so.6(+0x2395db) [0x7f21090395db]
#65  0x7f2108fac17e in QApplicationPrivate::notify_helper(QObject*, QEvent*) from /nix/store/12sd69v2zqs0x4xys6af45hcck74mjhl-qtbase-6.12.0/lib/libQt6Widgets.so.6+0x8e
#66  0x7f210d1e1a08 in Gui::GUIApplication::notify(QObject*, QEvent*) from /nix/store/vnrgfwshfikghq3k46m5q2l8nmwgiwna-freecad-1.1.4/lib/libFreeCADGui.so+0xd8
#67  0x7f2107bcfd98 in QCoreApplication::notifyInternal2(QObject*, QEvent*) from /nix/store/12sd69v2zqs0x4xys6af45hcck74mjhl-qtbase-6.12.0/lib/libQt6Core.so.6+0x168
#68  0x7f210842563f in QGuiApplicationPrivate::processMouseEvent(QWindowSystemInterfacePrivate::MouseEvent*) from /nix/store/12sd69v2zqs0x4xys6af45hcck74mjhl-qtbase-6.12.0/lib/libQt6Gui.so.6+0xfdf
#69  0x7f210849c314 in QWindowSystemInterface::sendWindowSystemEvents(QFlags<QEventLoop::ProcessEventsFlag>) from /nix/store/12sd69v2zqs0x4xys6af45hcck74mjhl-qtbase-6.12.0/lib/libQt6Gui.so.6+0xb4
#70  /nix/store/12sd69v2zqs0x4xys6af45hcck74mjhl-qtbase-6.12.0/lib/libQt6Gui.so.6(+0x893a94) [0x7f2108a93a94]
#71  /nix/store/rj0sh9bqfc62j2jvh6zahd0a9rpnwgw9-glib-2.90.0/lib/libglib-2.0.so.0(+0x666b4) [0x7f2103a7a6b4]
#72  /nix/store/rj0sh9bqfc62j2jvh6zahd0a9rpnwgw9-glib-2.90.0/lib/libglib-2.0.so.0(+0x6a068) [0x7f2103a7e068]
#73  /nix/store/rj0sh9bqfc62j2jvh6zahd0a9rpnwgw9-glib-2.90.0/lib/libglib-2.0.so.0(g_main_context_iteration+0x2f) [0x7f2103a7e91f]
#74  0x7f2107f6375d in QEventDispatcherGlib::processEvents(QFlags<QEventLoop::ProcessEventsFlag>) from /nix/store/12sd69v2zqs0x4xys6af45hcck74mjhl-qtbase-6.12.0/lib/libQt6Core.so.6+0x5d
#75  0x7f2107bded6b in QEventLoop::exec(QFlags<QEventLoop::ProcessEventsFlag>) from /nix/store/12sd69v2zqs0x4xys6af45hcck74mjhl-qtbase-6.12.0/lib/libQt6Core.so.6+0x20b
#76  0x7f2107bd9c02 in QCoreApplication::exec() from /nix/store/12sd69v2zqs0x4xys6af45hcck74mjhl-qtbase-6.12.0/lib/libQt6Core.so.6+0xb2
#77  0x7f210d0dd828 in Gui::Application::runApplication() from /nix/store/vnrgfwshfikghq3k46m5q2l8nmwgiwna-freecad-1.1.4/lib/libFreeCADGui.so+0xa98
#78  freecad(main+0xbe0) [0x606365ba6890]
#79  /nix/store/r3hvhzl5fxhrgn0rfy5g7rda17702pj4-glibc-2.44-57/lib/libc.so.6(+0x2b391) [0x7f210722b391]
#80  /nix/store/r3hvhzl5fxhrgn0rfy5g7rda17702pj4-glibc-2.44-57/lib/libc.so.6(__libc_start_main+0x88) [0x7f210722b4a8]
#81  freecad(+0x8ad5) [0x606365ba6ad5]
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.4.0-rc3, NixOS, 26.11 (Zokor), 26.11.20261121.2786a2a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - channels(root): `""`
 - nixpkgs: `/nix/store/p5sq2bv7s7s6w77f8m8a8w0kzh76pdip-source`

### Notify maintainers

@srounce @GrimmTheShrimp @acuteaangle

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/593779
