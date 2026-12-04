From: "mobsenpai" <mobsenpai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wpa_supplicant_gui: missing qt6.qtsvg in buildInputs breaks SVG / tray icon rendering
Date: Fri, 04 Dec 2026 17:46:08 +0000
Message-ID: <597587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/597587
X-GitHub-Login: mobsenpai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.11)

### Describe the bug

`wpa_supplicant_gui` (`wpa_gui`) is built with `qt6.qtbase` and `qt6.wrapQtAppsHook`, but omits `qt6.qtsvg` from `buildInputs`. Because `qtsvg` is missing, `wrapQtAppsHook` does not include Qt6's SVG icon engine plugin in `wpa_gui`'s wrapped `QT_PLUGIN_PATH`, causing Qt6 to find no SVG icon engine and resulting in missing tray/SVG icon rendering (`QSystemTrayIcon::setVisible: No Icon set`).

### Steps to reproduce

1. Build and run `wpa_supplicant_gui` (`wpa_gui`) on NixOS 26.11 with a system tray (such as Waybar).
2. Run `QT_DEBUG_PLUGINS=1 wpa_gui` from a terminal.
3. Observe that Qt6 checks `iconengines` paths without finding `libqsvgicon.so` because `qt6.qtsvg` is missing from `buildInputs` in `wpa_supplicant_gui`.

### Minimal reproducer
```nix

```
### Expected behaviour

`wpa_supplicant_gui` includes `qt6

### Screenshots

_No response_

### Relevant log output
```console
qt.core.plugin.factoryloader: checking directory path "/nix/store/<hash>-qtbase-6.12.0/lib/qt-6/plugins/iconengines" ...
qt.core.plugin.factoryloader: checking directory path "/run/current-system/sw/bin/iconengines" ...
QSystemTrayIcon::setVisible: No Icon set
```
### Additional context

Overriding `wpa_supplicant_gui` to add `qt6.qtsvg` to `buildInputs` resolves the missing SVG plugin immediately.

### System metadata

- system: `"x86_64-linux"`
- host os: `Linux 7.3.7, NixOS, 26.11 (Zokor), 26.11.20261202.ddb397f`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.35.6`
- nixpkgs: `/nix/store/20f0xzpzcavf2jd768lkr8w958c1bykc-source`

### Notify maintainers

@jansol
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
GitHub: https://github.com/NixOS/nixpkgs/issues/597587
