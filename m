From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: freeCAD: Crash on launch
Date: Sat, 25 Jul 2026 14:02:38 +0000
Message-ID: <544607.c5078766786@nixpkgs.nixlore.dev>
In-Reply-To: <544607@nixpkgs.nixlore.dev>
References: <544607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/544607#issuecomment-5078766786
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Might be the same issue I have on current `nixos-unstable`.
`freecad` starts fine, but crashes on opening "Addon manager", opening `ArchDetail.FCStd` example or doing `freecad -t Workbench`
But trace looks very different:

trace
```text
Program received signal SIGSEGV, Segmentation fault.
#0  /nix/store/l8si8gnvvq93yzms1jsgh5aixyf9rl5x-glibc-2.42-67/lib/libc.so.6(+0x422a0) [0x700a94a422a0]
#1  /nix/store/g264nm7psb4b9w31kqxqfnysv376hc9n-expat-2.8.2/lib/libexpat.so.1(XML_SetHashSalt16Bytes+0x23) [0x700a901ab353]
#2  /nix/store/rgnappqqc5vbq60gza5fflyk84sylwl6-python3-3.14.6/lib/python3.14/lib-dynload/_elementtree.cpython-314-x86_64-linux-gnu.so(+0xee0e) [0x700a706e3e0e]
#3  /nix/store/rgnappqqc5vbq60gza5fflyk84sylwl6-python3-3.14.6/lib/libpython3.14.so.1.0(+0x1d1ff7) [0x700a97fd1ff7]
#4  /nix/store/rgnappqqc5vbq60gza5fflyk84sylwl6-python3-3.14.6/lib/libpython3.14.so.1.0(_PyObject_MakeTpCall+0xbc) [0x700a97f0adfc]
#5  /nix/store/rgnappqqc5vbq60gza5fflyk84sylwl6-python3-3.14.6/lib/libpython3.14.so.1.0(_PyEval_EvalFrameDefault+0x464d) [0x700a980afb8d]
#6  /nix/store/rgnappqqc5vbq60gza5fflyk84sylwl6-python3-3.14.6/lib/libpython3.14.so.1.0(+0x2bd6a7) [0x700a980bd6a7]
#7  /nix/store/rgnappqqc5vbq60gza5fflyk84sylwl6-python3-3.14.6/lib/libpython3.14.so.1.0(+0x110b1b) [0x700a97f10b1b]
#8  /nix/store/abshcy3kc5ba5lqdsb6bk0h50y292b65-pyside6-6.11.1/lib/libpyside6.abi3.so.6.11(+0x21dea) [0x700a995d8dea]
#9  0x700a995d8f5e in PySide::SignalManager::callPythonMetaMethod(QMetaMethod, void**, _object*) from /nix/store/abshcy3kc5ba5lqdsb6bk0h50y292b65-pyside6-6.11.1/lib/libpyside6.abi3.so.6.11+0xa4
#10  /nix/store/abshcy3kc5ba5lqdsb6bk0h50y292b65-pyside6-6.11.1/lib/libpyside6.abi3.so.6.11(+0x22fcb) [0x700a995d9fcb]
#11  0x700a995db07f in PySide::SignalManager::qt_metacall(QObject*, QMetaObject::Call, int, void**) from /nix/store/abshcy3kc5ba5lqdsb6bk0h50y292b65-pyside6-6.11.1/lib/libpyside6.abi3.so.6.11+0xe9
#12  /nix/store/pnzq8phvychvwpf15zphdhi367gy87d8-qtbase-6.11.1/lib/libQt6Core.so.6(+0x234938) [0x700a95434938]
#13  /nix/store/abshcy3kc5ba5lqdsb6bk0h50y292b65-pyside6-6.11.1/lib/libpyside6.abi3.so.6.11(+0x22d62) [0x700a995d9d62]
#14  0x700a995db078 in PySide::SignalManager::qt_metacall(QObject*, QMetaObject::Call, int, void**) from /nix/store/abshcy3kc5ba5lqdsb6bk0h50y292b65-pyside6-6.11.1/lib/libpyside6.abi3.so.6.11+0xe2
#15  /nix/store/abshcy3kc5ba5lqdsb6bk0h50y292b65-pyside6-6.11.1/lib/libpyside6.abi3.so.6.11(+0x27940) [0x700a995de940]
#16  /nix/store/abshcy3kc5ba5lqdsb6bk0h50y292b65-pyside6-6.11.1/lib/libpyside6.abi3.so.6.11(+0x2b2b0) [0x700a995e22b0]
#17  /nix/store/rgnappqqc5vbq60gza5fflyk84sylwl6-python3-3.14.6/lib/libpython3.14.so.1.0(+0x121e82) [0x700a97f21e82]
#18  /nix/store/rgnappqqc5vbq60gza5fflyk84sylwl6-python3-3.14.6/lib/libpython3.14.so.1.0(PyObject_Vectorcall+0x39) [0x700a97f0b569]
#19  /nix/store/rgnappqqc5vbq60gza5fflyk84sylwl6-python3-3.14.6/lib/libpython3.14.so.1.0(_PyEval_EvalFrameDefault+0x5188) [0x700a980b06c8]
#20  /nix/store/rgnappqqc5vbq60gza5fflyk84sylwl6-python3-3.14.6/lib/libpython3.14.so.1.0(+0x2bd6a7) [0x700a980bd6a7]
#21  /nix/store/rgnappqqc5vbq60gza5fflyk84sylwl6-python3-3.14.6/lib/libpython3.14.so.1.0(+0x110b1b) [0x700a97f10b1b]
#22  /nix/store/abshcy3kc5ba5lqdsb6bk0h50y292b65-pyside6-6.11.1/lib/libpyside6.abi3.so.6.11(+0x21dea) [0x700a995d8dea]
#23  0x700a995d8f5e in PySide::SignalManager::callPythonMetaMethod(QMetaMethod, void**, _object*) from /nix/store/abshcy3kc5ba5lqdsb6bk0h50y292b65-pyside6-6.11.1/lib/libpyside6.abi3.so.6.11+0xa4
#24  /nix/store/abshcy3kc5ba5lqdsb6bk0h50y292b65-pyside6-6.11.1/lib/libpyside6.abi3.so.6.11(+0x22fcb) [0x700a995d9fcb]
#25  0x700a995db07f in PySide::SignalManager::qt_metacall(QObject*, QMetaObject::Call, int, void**) from /nix/store/abshcy3kc5ba5lqdsb6bk0h50y292b65-pyside6-6.11.1/lib/libpyside6.abi3.so.6.11+0xe9
#26  0x700a95424374 in QObject::event(QEvent*) from /nix/store/pnzq8phvychvwpf15zphdhi367gy87d8-qtbase-6.11.1/lib/libQt6Core.so.6+0x174
#27  /nix/store/abshcy3kc5ba5lqdsb6bk0h50y292b65-pyside6-6.11.1/lib/python3.14/site-packages/PySide6/QtCore.abi3.so(+0x211b41) [0x700a32e11b41]
#28  0x700a967a9eaf in QApplicationPrivate::notify_helper(QObject*, QEvent*) from /nix/store/pnzq8phvychvwpf15zphdhi367gy87d8-qtbase-6.11.1/lib/libQt6Widgets.so.6+0x8f
#29  0x700a9a9e8990 in Gui::GUIApplication::notify(QObject*, QEvent*) from /nix/store/8ljnv2b09iwvjdi9sgxqbrv0i4rnxaaj-freecad-1.1.1/lib/libFreeCADGui.so+0xd0
#30  0x700a953c0318 in QCoreApplication::notifyInternal2(QObject*, QEvent*) from /nix/store/pnzq8phvychvwpf15zphdhi367gy87d8-qtbase-6.11.1/lib/libQt6Core.so.6+0x168
#31  0x700a953c41e9 in QCoreApplicationPrivate::sendPostedEvents(QObject*, int, QThreadData*) from /nix/store/pnzq8phvychvwpf15zphdhi367gy87d8-qtbase-6.11.1/lib/libQt6Core.so.6+0x379
#32  /nix/store/pnzq8phvychvwpf15zphdhi367gy87d8-qtbase-6.11.1/lib/libQt6Core.so.6(+0x51612f) [0x700a9571612f]
#33  /nix/store/y3z5sr16sxd50bgcn2zkn46afn8fy0na-glib-2.88.1/lib/libglib-2.0.so.0(+0x62c0b) [0x700a91bc6c0b]
#34  /nix/store/y3z5sr16sxd50bgcn2zkn46afn8fy0na-glib-2.88.1/lib/libglib-2.0.so.0(+0x661d8) [0x700a91bca1d8]
#35  /nix/store/y3z5sr16sxd50bgcn2zkn46afn8fy0na-glib-2.88.1/lib/libglib-2.0.so.0(g_main_context_iteration+0x2f) [0x700a91bcaa9f]
#36  0x700a957155ed in QEventDispatcherGlib::processEvents(QFlags<QEventLoop::ProcessEventsFlag>) from /nix/store/pnzq8phvychvwpf15zphdhi367gy87d8-qtbase-6.11.1/lib/libQt6Core.so.6+0x5d
#37  0x700a953ce4ab in QEventLoop::exec(QFlags<QEventLoop::ProcessEventsFlag>) from /nix/store/pnzq8phvychvwpf15zphdhi367gy87d8-qtbase-6.11.1/lib/libQt6Core.so.6+0x1ab
#38  0x700a953c9879 in QCoreApplication::exec() from /nix/store/pnzq8phvychvwpf15zphdhi367gy87d8-qtbase-6.11.1/lib/libQt6Core.so.6+0xa9
#39  0x700a9a8ec550 in Gui::Application::runApplication() from /nix/store/8ljnv2b09iwvjdi9sgxqbrv0i4rnxaaj-freecad-1.1.1/lib/libFreeCADGui.so+0xaa0
#40  /nix/store/8ljnv2b09iwvjdi9sgxqbrv0i4rnxaaj-freecad-1.1.1/bin/freecad(+0x887f) [0x5b065516e87f]
#41  /nix/store/l8si8gnvvq93yzms1jsgh5aixyf9rl5x-glibc-2.42-67/lib/libc.so.6(+0x2b285) [0x700a94a2b285]
#42  /nix/store/l8si8gnvvq93yzms1jsgh5aixyf9rl5x-glibc-2.42-67/lib/libc.so.6(__libc_start_main+0x88) [0x700a94a2b338]
#43  /nix/store/8ljnv2b09iwvjdi9sgxqbrv0i4rnxaaj-freecad-1.1.1/bin/freecad(+0x8b15) [0x5b065516eb15]
```
It points to `XML_SetHashSalt16Bytes` in `expat` from `cpython`.
There is similar report from person on void-linux in `cpython` PR that added that function:
https://github.com/python/cpython/pull/149646#issuecomment-4703374107

On unstable I tried to revert `python313` update (https://github.com/NixOS/nixpkgs/commit/584d8c9e355d66259bc5d6627e8d8d034bee8897) and build `freecad` with `python313Packages` (so there are less things to rebuild):

diff
```diff
diff --git a/pkgs/development/interpreters/python/default.nix b/pkgs/development/interpreters/python/default.nix
index fc26db38dc..1033784621 100644
--- a/pkgs/development/interpreters/python/default.nix
+++ b/pkgs/development/interpreters/python/default.nix
@@ -59,10 +59,10 @@
       sourceVersion = {
         major = "3";
         minor = "13";
-        patch = "14";
+        patch = "13";
         suffix = "";
       };
-      hash = "sha256-Y55DJDxiCjCPloIT354A8vj2IzL3rbqnp+65eDBXxpA=";
+      hash = "sha256-Krkf9AF4PMymT3XRDIgulXvf1g4r9acvhCF5Nym3inE=";
       inherit passthruFun;
     };
diff --git a/pkgs/by-name/fr/freecad/package.nix b/pkgs/by-name/fr/freecad/package.nix
index da18b7958b..4e8368db4a 100644
--- a/pkgs/by-name/fr/freecad/package.nix
+++ b/pkgs/by-name/fr/freecad/package.nix
@@ -21,7 +21,7 @@
   opencascade-occt,
   microsoft-gsl,
   pkg-config,
-  python3Packages,
+  python313Packages,
   stdenv,
   swig,
   xercesc,
@@ -35,6 +35,7 @@
   gsettings-desktop-schemas,
 }:
 let
+  python3Packages = python313Packages;
   pythonDeps = with python3Packages; [
     boost
     gitpython # for addon manager
```
This seems to work, but it is not a real solution for nixpkgs.
