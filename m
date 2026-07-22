From: "Winor" <Winor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: freeCAD: Crash on launch
Date: Wed, 22 Jul 2026 16:42:59 +0000
Message-ID: <544607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/544607
X-GitHub-Login: Winor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

When starting freeCAD it crashes on start. I tired deleting my config folder and it starts but when opening Addon manger it would crash with the exact same error.

### Steps to reproduce

Start freeCAD via terminal or desktop

### Expected behaviour

FreeCAD not crash.

### Screenshots

_No response_

### Relevant log output
```console
FreeCAD 1.1.1, Libs: 1.1.1RUnknown
(C) 2001-1980 FreeCAD contributors
FreeCAD is free and open-source software licensed under the terms of LGPL2+ license.

Program received signal SIGSEGV, Segmentation fault.
#0  /nix/store/34dkjp1wxxh6djsvxk8nhvzp0izasds0-glibc-2.42-67/lib/libc.so.6(+0x42790) [0x7fd5eee42790]
#1  0x7fd5ef81f942 in QObjectData::dynamicMetaObject() const from /nix/store/q3950i0xn84cdv9dq9qy7jq1nlizhcqb-qtbase-6.11.1/lib/libQt6Core.so.6+0x12
#2  0x7fd5ef7cff4e in QMetaObject::cast(QObject const*) const from /nix/store/q3950i0xn84cdv9dq9qy7jq1nlizhcqb-qtbase-6.11.1/lib/libQt6Core.so.6+0x1e
#3  0x7fd5ef82ccd2 in qt_qFindChildren_helper(QObject const*, QAnyStringView, QMetaObject const&, QList<void*>*, QFlags<Qt::FindChildOption>) from /nix/store/q3950i0xn84cdv9dq9qy7jq1nlizhcqb-qtbase-6.11.1/lib/libQt6Core.so.6+0x342
#4  0x7fd5ef82ce71 in qt_qFindChildren_helper(QObject const*, QAnyStringView, QMetaObject const&, QList<void*>*, QFlags<Qt::FindChildOption>) from /nix/store/q3950i0xn84cdv9dq9qy7jq1nlizhcqb-qtbase-6.11.1/lib/libQt6Core.so.6+0x4e1
#5  0x7fd5ef82ce71 in qt_qFindChildren_helper(QObject const*, QAnyStringView, QMetaObject const&, QList<void*>*, QFlags<Qt::FindChildOption>) from /nix/store/q3950i0xn84cdv9dq9qy7jq1nlizhcqb-qtbase-6.11.1/lib/libQt6Core.so.6+0x4e1
#6  0x7fd5f557d4c1 in Gui::ToolBarManager::toolBars() const from /nix/store/04samphjxpcx0j1n0yziq2kyixjvj2s4-freecad-1.1.1/lib/libFreeCADGui.so+0x71
#7  0x7fd5f557d913 in Gui::ToolBarManager::saveState() const from /nix/store/04samphjxpcx0j1n0yziq2kyixjvj2s4-freecad-1.1.1/lib/libFreeCADGui.so+0x33
#8  0x7fd5f557fd37 in Gui::ToolBarManager::setup(Gui::ToolBarItem*) from /nix/store/04samphjxpcx0j1n0yziq2kyixjvj2s4-freecad-1.1.1/lib/libFreeCADGui.so+0x187
#9  0x7fd5f558d5ed in Gui::Workbench::activate() from /nix/store/04samphjxpcx0j1n0yziq2kyixjvj2s4-freecad-1.1.1/lib/libFreeCADGui.so+0x3d
#10  0x7fd5f5590d63 in Gui::WorkbenchManager::activate(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&) from /nix/store/04samphjxpcx0j1n0yziq2kyixjvj2s4-freecad-1.1.1/lib/libFreeCADGui.so+0x23
#11  0x7fd5f4cead1b in Gui::Application::activateWorkbench(char const*) from /nix/store/04samphjxpcx0j1n0yziq2kyixjvj2s4-freecad-1.1.1/lib/libFreeCADGui.so+0x84b
#12  0x7fd5f4e2c547 in Gui::StartupPostProcess::autoloadModules(QList<QString> const&) from /nix/store/04samphjxpcx0j1n0yziq2kyixjvj2s4-freecad-1.1.1/lib/libFreeCADGui.so+0x507
#13  0x7fd5f4e2e87a in Gui::StartupPostProcess::activateWorkbench() from /nix/store/04samphjxpcx0j1n0yziq2kyixjvj2s4-freecad-1.1.1/lib/libFreeCADGui.so+0x60a
#14  0x7fd5f4e303d9 in Gui::StartupPostProcess::execute() from /nix/store/04samphjxpcx0j1n0yziq2kyixjvj2s4-freecad-1.1.1/lib/libFreeCADGui.so+0x79
#15  0x7fd5f4cebeb2 in Gui::Application::runApplication() from /nix/store/04samphjxpcx0j1n0yziq2kyixjvj2s4-freecad-1.1.1/lib/libFreeCADGui.so+0x442
#16  freecad(+0x887f) [0x573c50ae987f]
#17  /nix/store/34dkjp1wxxh6djsvxk8nhvzp0izasds0-glibc-2.42-67/lib/libc.so.6(+0x2b285) [0x7fd5eee2b285]
#18  /nix/store/34dkjp1wxxh6djsvxk8nhvzp0izasds0-glibc-2.42-67/lib/libc.so.6(__libc_start_main+0x88) [0x7fd5eee2b338]
#19  freecad(+0x8b15) [0x573c50ae9b15]
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.4, NixOS, 26.05 (Yarara), 26.05.5591.fd1462031fde`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixos-26.05, nixpkgs-unstable"`
 - nixpkgs: `/nix/store/snxhmyb92x00abvr1xwb85b74hncx9cj-nixos-26.05/nixos`

### Notify maintainers

@srounce  @LordGrimmauld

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
GitHub: https://github.com/NixOS/nixpkgs/issues/544607
