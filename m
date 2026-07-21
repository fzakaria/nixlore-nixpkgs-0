From: "Phantomwise" <Phantomwise@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ksnip: desktop file hardcodes Exec=/usr/bin/ksnip, fails to launch via app launcher
Date: Tue, 21 Jul 2026 20:59:40 +0000
Message-ID: <544341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/544341
X-GitHub-Login: Phantomwise
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

ksnip fails to launch with rofi, giving the following error:
```
Failed to execute: `/usr/bin/ksnip`
Error: 'Failed to execute child process "/usr/bin/ksnip"
(No such file or directory)`
```
It's not just a rofi failure, ksnip also doesn't show up in nemo's GUI thing to choose an app to open a file with.

Launching it from the terminal bypasses the issue.

The desktop file hard-codes the /usr path:
```
> cat /nix/store/pcsj4bk2z3gx22ir5alv05rlyjpdvjad-ksnip-1.10.1-unstable-2026-02-27/share/applications/org.ksnip.ksnip.desktop
[Desktop Entry]
Type=Application
Exec=/usr/bin/ksnip %F
```
It's only on one line though, the other lines don't use the full path:

Full .desktop file
```
[Desktop Entry]
Type=Application
Exec=/usr/bin/ksnip %F
Icon=ksnip
Terminal=false
StartupNotify=false
Name=ksnip
GenericName=ksnip Screenshot Tool
GenericName[ru]=Создание снимков экрана
Categories=Utility;
Actions=Area;LastArea;FullScreen;Window;
MimeType=image/bmp;image/gif;image/jpeg;image/jpg;image/png;
Comment=Cross-platform screenshot tool that provides many annotation features for your screenshots.
Comment[pt_BR]=Ferramenta de captura de tela de Cross-plataforma que fornece muitos recursos de anotação para suas capturas de tela.
Comment[ru]=Кросс-платформенный инструмент для создания снимков экрана, который предоставляет множество функций их аннотирования.
X-KDE-DBUS-Restricted-Interfaces=org.kde.kwin.Screenshot,org.kde.KWin.ScreenShot2

[Desktop Action Area]
Exec=ksnip -r -c
Icon=ksnip
Name=Capture a rectangular area
Name[ru]=Снимок выделенной области

[Desktop Action LastArea]
Exec=ksnip -l -c
Icon=ksnip
Name=Capture last selected rectangular area
Name[ru]=Снимок последней области

[Desktop Action FullScreen]
Exec=ksnip -m -c
Icon=ksnip
Name=Capture a fullscreen
Name[ru]=Снимок всего экрана

[Desktop Action Window]
Exec=ksnip -a -c
Icon=ksnip
Name=Capture the focused window
Name[ru]=Снимок активного экрана
```
The package is unmaintained so there's no one to tag, and I'm unsure as to whether I should bother upstream with an issue that only affects systems that don't follow the FHS... Advice welcome.

### Steps to reproduce

Install ksnip and try to launch it with an app launcher.

### Expected behaviour

App launchers launch ksnip.
The .desktop file relies on $PATH rather than on a hard-coded path to the executable.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

Affected version: ksnip 1.11.0 (mislabeled as `ksnip-1.10.1-unstable-2026-02-27`)
```
> /nix/store/pcsj4bk2z3gx22ir5alv05rlyjpdvjad-ksnip-1.10.1-unstable-2026-02-27/bin/ksnip --version
Warning: QGuiApplication::setDesktopFileName: the specified desktop file name ends with .desktop. For compatibility reasons, the .desktop suffix will be removed. Please specify a desktop file name without .desktop suffix
Critical: Unknown wayland platform, using default wayland Image Grabber.
Version: 1.11.0
Build: 
```
ksnip used to work fine for me a while back, but I remember when or which version.

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 7.1.4, NixOS, 26.05 (Yarara), 26.05.5591.fd1462031fde`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixos-26.05, nixos-unstable"`
 - nixpkgs: `/nix/store/snxhmyb92x00abvr1xwb85b74hncx9cj-nixos-26.05/nixos`

### Notify maintainers

Unmaintained package.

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
GitHub: https://github.com/NixOS/nixpkgs/issues/544341
