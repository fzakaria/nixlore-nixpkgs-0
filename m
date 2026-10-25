From: "swsammy" <swsammy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: brave, brave-origin: abort at startup when QT_PLUGIN_PATH holds plugins from another Qt version
Date: Sun, 25 Oct 2026 21:18:25 +0000
Message-ID: <578982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/578982
X-GitHub-Login: swsammy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

On KDE Plasma, `brave` and `brave-origin` from nixos-unstable abort (SIGABRT) right after they start, while Plasma itself comes from nixos-26.05. Every launch crashes, before any window opens.

`brave` and `brave-origin` 1.97.59 from unstable are both built against Qt 6.12.0. Plasma 6.6.6 from 26.05 uses Qt 6.11.2 and exports a `QT_PLUGIN_PATH` listing Qt 6.11.2 plugin directories (`qtbase-6.11.2`, `qtwayland-6.11.2`, …).

On KDE, Chromium loads `libqt6_shim.so` for theming, which starts a `QApplication`. Since #352667, Brave has `qt6.qtbase` on its library path so this works. Its wrapper does not set `QT_PLUGIN_PATH`, though, so Qt 6.12 searches the session's 6.11.2 directories before its own compiled-in plugin directory.

The 6.12 `libqwayland.so` platform plugin loads. Qt then takes the Wayland shell-integration plugins from the 6.11.2 directories. They cannot load (undefined symbol), so Qt reports that no platform plugin could be initialized and aborts through `qFatal`. Brave's launcher discards Qt's messages, so the user sees only the abort. The log below was captured with `QT_FORCE_STDERR_LOGGING=1 QT_DEBUG_PLUGINS=1`.

Normal Qt apps don't hit this, because `wrapQtAppsHook` prepends their own plugin directory to `QT_PLUGIN_PATH`. `kdePackages.keepsecret` from the same unstable pin is also built against Qt 6.12.0. Its wrapper prepends `qtbase-6.12.0/lib/qt-6/plugins`, and it starts fine in the same session.

### Steps to reproduce

1. Save the flake from **Minimal reproducer** as `flake.nix` in an empty directory. It pins `brave` from nixos-unstable (`3ec636362e18`, Qt 6.12.0) and `qt6.qtbase` from nixos-26.05 (`1f607aa79b63`, Qt 6.11.2).
2. In a Wayland session, run `brave` with only the 26.05 `qtbase` plugin directory in `QT_PLUGIN_PATH` and `XDG_CURRENT_DESKTOP=KDE`. A Plasma 6 session from 26.05 sets both of these already.

   ```console
   $ QT_PLUGIN_PATH=$(nix build --no-link --print-out-paths .#stable-qtbase)/lib/qt-6/plugins \
     XDG_CURRENT_DESKTOP=KDE \
     nix run . -- --user-data-dir=$(mktemp -d)
   ```
3. Brave aborts at once.

Results of the test:

- With `XDG_CURRENT_DESKTOP=KDE` and no `QT_PLUGIN_PATH`, Brave starts.
- With `XDG_CURRENT_DESKTOP=GNOME` and the same 26.05 plugin path, Brave starts. Chromium does not load its Qt shim outside KDE.

I tested this in a Plasma Wayland session, overriding the two variables. I have not tested X11 or a different compositor.

### Minimal reproducer
```nix
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/3ec636362e1816bc2f0888fa0fa2c69f1bc9e504"; # nixos-unstable, Qt 6.12.0
    nixpkgs-stable.url = "github:NixOS/nixpkgs/1f607aa79b6356ed45d3cd3c8079c196e79efa2c"; # nixos-26.05, Qt 6.11.2
  };

  outputs =
    { nixpkgs, nixpkgs-stable, ... }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs { inherit system; };
      stable = nixpkgs-stable.legacyPackages.${system};
    in
    {
      packages.${system} = {
        default = pkgs.brave;
        stable-qtbase = stable.qt6.qtbase;
      };
    };
}
```
### Expected behaviour

Brave starts. Either its Qt shim uses plugins matching the Qt it links, or it falls back without Qt theming instead of aborting.

### Screenshots

_No response_

### Relevant log output
```console
qt.core.library: "/nix/store/jxf1rg30rvzssqq8p15grnrdda1axvlz-qtbase-6.11.2/lib/qt-6/plugins/wayland-shell-integration/libxdg-shell.so" cannot load: Cannot load library /nix/store/jxf1rg30rvzssqq8p15grnrdda1axvlz-qtbase-6.11.2/lib/qt-6/plugins/wayland-shell-integration/libxdg-shell.so: undefined symbol: _ZTIN9QtWayland22xx_toplevel_session_v1E, version Qt_6
qt.qpa.wayland: Loading shell integration failed.
qt.qpa.wayland: Attempted to load the following shells QList("xdg-shell", "wl-shell", "ivi-shell", "qt-shell")
qt.qpa.plugin: Could not load the Qt platform plugin "wayland" in "" even though it was found.
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Stack trace of the aborting thread (systemd-coredump, brave-origin 1.97.59; brave 1.97.59 matches frame for frame):
#3  qAbort() (libQt6Core.so.6)
#5  QMessageLogger::fatal (libQt6Core.so.6)
#6  init_platform (libQt6Gui.so.6)
#7  QGuiApplicationPrivate::createPlatformIntegration() (libQt6Gui.so.6)
#11 QApplicationPrivate::init() (libQt6Widgets.so.6)
#13 CreateQtInterface (libqt6_shim.so)
#26 ChromeMain (brave)
```
### Additional context

**Earlier reports and related fixes**

- #359159 (Nov 2024) is very likely the same crash: Brave from unstable on KDE aborted with `Could not find the Qt platform plugin "wayland"`, while Brave from 24.05 worked. It was opened three weeks after #352667 and closed by the reporter without a diagnosis or fix.
- Vivaldi had the same abort (#309056, #393074). #406915 fixed it by passing `qtWrapperArgs` to its wrapper.
- `google-chrome` prepends its own Qt plugin directories in its wrapper (#375279, refined in #483541 behind `plasmaSupport`). `microsoft-edge` does the same.
- #228751 tracks Qt support across Chromium derivatives. Its latest comment suggests copying #375279 and #483541 to the others. Brave has not had this done.
- This is a case of the general Qt-versions-sharing-one-plugin-path issue (#86369). The difference is that Brave's wrapper has no protection against it, while `wrapQtAppsHook`-wrapped apps, `google-chrome`, `microsoft-edge` and `vivaldi` do.

**Workarounds (tested on both `brave` and `brave-origin`)**

- `env -u QT_PLUGIN_PATH -u QML2_IMPORT_PATH brave`
- `QT_PLUGIN_PATH=<qtbase-6.12.0>/lib/qt-6/plugins:$QT_PLUGIN_PATH brave`

**Possible fix**

Copy the `google-chrome` wrapper lines (#375279, #483541) into the `gappsWrapperArgs` in `pkgs/applications/networking/browsers/brave/make-brave.nix`:
```nix
--prefix QT_PLUGIN_PATH : "${qt6.qtbase}/lib/qt-6/plugins"
--prefix QT_PLUGIN_PATH : "${qt6.qtwayland}/lib/qt-6/plugins"
--prefix QT_PLUGIN_PATH : "${kdePackages.plasma-integration}/lib/qt-6/plugins"
--prefix QT_PLUGIN_PATH : "${kdePackages.breeze}/lib/qt-6/plugins"
--prefix NIXPKGS_QT6_QML_IMPORT_PATH : "${qt6.qtwayland}/lib/qt-6/qml"
```
`qt6.qtbase` is already in the package's `deps`. Like `google-chrome`, this could sit behind a `plasmaSupport` option. `brave` and `brave-origin` share `make-brave.nix`, so one change fixes both. The current `make-brave.nix` on `master` (after the 1.98.60 update, #578106) still does not set `QT_PLUGIN_PATH`.

I tested the first, second and last lines by setting the same variables by hand on the unpatched 1.97.59 `brave` and `brave-origin` packages. Both started. For `brave-origin` I also checked the plugin log: the Wayland platform and xdg-shell plugins loaded from Qt 6.12.0. The only remaining plugin errors were the session's Qt 6.11.2 style plugins (`breeze6.so` and a third-party style). Those failures are not fatal. The `plasma-integration` and `breeze` lines are meant to cover them, so that Qt theming matches Plasma. I could not test those two lines, because only Qt 6.11.2 builds of them were available. I have not built a patched package.

**Disclosure (automation/AI policy)**

I used Claude (Anthropic's Claude Opus 5.5, through Claude Code) to investigate this crash and to draft this report. It ran the tests and searches described above on my machine. I reviewed the report and the test results before posting it.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.0, NixOS, 26.05 (Yarara), 26.05.12658.1f607aa79b63`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - nixpkgs: `/nix/store/3kdyk85p180ya894a4qnq41h8hb5b2ig-source`

The system runs nixos-26.05 (`1f607aa79b63`). `brave` and `brave-origin` come from a separately pinned nixos-unstable (`3ec636362e18`), which `nix-info` does not show.

### Notify maintainers

@uskudnik @jefflabonte @buckley310 @rachalaraj 🫡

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
GitHub: https://github.com/NixOS/nixpkgs/issues/578982
