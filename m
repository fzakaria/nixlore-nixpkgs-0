From: "maxhille" <maxhille@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/qt: color schemes not linked into profiles, KDE platform theme falls back to BreezeLight
Date: Tue, 20 Oct 2026 07:24:43 +0000
Message-ID: <576268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576268
X-GitHub-Login: maxhille
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Qt applications using the KDE platform theme (`qt.enable = true; qt.platformTheme = "kde"`) print a warning on startup and receive a light palette instead of the configured dark one:
```
Could not find color scheme "BreezeDark" falling back to BreezeLight
```
Example, observed with qBittorrent:
```
$ qbittorrent --help
Could not find color scheme "BreezeDark" falling back to BreezeLight
Usage:
    qbittorrent [options] [(<filename> | <url>)...]
```
This affects every Qt application launched with `QT_QPA_PLATFORMTHEME=kde`, not just qBittorrent. Additionally, `KColorSchemeModel` (the colour-scheme picker used in KDE Frameworks applications) finds no schemes at all, so installed schemes never appear in those settings dialogs.

### Steps to reproduce

1. Configure:

   ```nix
   qt = {
     enable = true;
     platformTheme = "kde";
   };
   ```
2. Reference a colour scheme by name in `~/.config/kdeglobals` (the standard form written by Plasma's *System Settings*, and by Home Manager's `xdg.configFile."kdeglobals"`) — for example:

   ```ini
   [General]
   ColorScheme=BreezeDark
   ```
   (The scheme name must *not* be accompanied by a `Colors:View` group in `kdeglobals` — when that group exists, plasma-integration reads the palette directly from the config file and the lookup below is skipped. Referencing the scheme by name alone is the common configuration.)

3. Have `kdePackages.breeze` (or any package shipping `share/color-schemes/*.colors`) in the user or system profile — it is pulled in automatically by `qt.style = "breeze"` or by using KDE applications.

4. Launch any Qt application, e.g. `qbittorrent --help`.

5. Observe the warning on stderr and the light palette in the GUI.

### Expected behaviour

The color scheme `BreezeDark` is found via `QStandardPaths` and applications receive the configured dark palette, without a warning.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

## AI usage disclosure

I stumbled over the bug while using my machine. I asked an AI assistant to help me fix it. The assistant provided me the workaround (see below). I suggested to look if the underlying issue should be considered a bug. The analysis and fix were created by the assistant.

## Root cause

`plasma-integration`'s `KHintsSettings::loadPalettes()`
([qt6/src/platformtheme/khintssettings.cpp](https://github.com/KDE/plasma-integration/blob/master/qt6/src/platformtheme/khintssettings.cpp),
around line 457) resolves the scheme by name:
```cpp
const QString scheme = readConfigValue(QStringLiteral("General"),
                                       QStringLiteral("ColorScheme"),
                                       QStringLiteral("BreezeLight")).toString();
path = QStandardPaths::locate(QStandardPaths::GenericDataLocation,
                              QStringLiteral("color-schemes/") + scheme + QStringLiteral(".colors"));

if (path.isEmpty()) {
    qWarning() << "Could not find color scheme" << scheme << "falling back to BreezeLight";
    ...
}
```
`QStandardPaths::locate(GenericDataLocation, ...)` searches the XDG data dirs, which on NixOS include `/etc/profiles/per-user/$USER/share`, `$HOME/.nix-profile/share`, and `/run/current-system/sw/share`. These are built by `pkgs.buildEnv`, which only links the subdirectories listed in `environment.pathsToLink`.

The default `environment.pathsToLink` includes the other KDE/Qt plumbing — `/share/kservices5`, `/share/kservicetypes5`, `/share/kxmlgui5`, `/share/themes`, `/share/icons`, ... — but **not `/share/color-schemes`**. The `*.colors` files shipped by `kdePackages.breeze` therefore exist in the Nix store but are never linked into any profile that `QStandardPaths` searches, and the lookup fails for every scheme referenced by name.

Verified directly: `kdePackages.breeze`'s `share/color-schemes/BreezeDark.colors` is present in the store and in the home-manager closure, but the per-user environment `/etc/profiles/per-user/$USER/share/` contains no `color-schemes/` directory.

## Workaround

Adding this to the system configuration resolves the warning and restores the configured palette for all Qt applications:
```nix
environment.pathsToLink = [ "/share/color-schemes" ];
```
## Suggested fix

Add
```nix
environment.pathsToLink = [ "/share/color-schemes" ];
```
to the `config` block of `nixos/modules/config/qt.nix` (guarded by `qt.enable`), since the module is what pulls in `plasma-integration` (via `platformPackages.kde`) and `breeze` (via `stylePackages.breeze`), and the directory is only needed when Qt platform integration is enabled. I have this change ready as a PR.

Alternatively the entry could be added to the global defaults in `nixos/modules/config/system-path.nix`, but that would link the directory on every NixOS installation including headless servers, whereas scoping it to `qt.enable` limits the change to configurations that actually use Qt platform theming.

### System metadata

- system: `"x86_64-linux"`
- host os: `Linux 7.2.10-xanmod1, NixOS, 26.11 (Zokor), 26.11.20261014.55bfb4d`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.34.9`
- channels(root): `""`
- nixpkgs: `/nix/store/j09c6s8p6jnf5sd0wvnfj96hivzixb3n-source` (unstable, 26.11pre-git)

### Notify maintainers

@romildo

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/576268
