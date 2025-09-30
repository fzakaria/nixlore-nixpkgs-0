From: "LordMZTE" <LordMZTE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kdePackages.qt6ct: plugin files installed incorrectly
Date: Tue, 30 Sep 2025 12:02:01 +0000
Message-ID: <447457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447457
X-GitHub-Login: LordMZTE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Since commit 8e889daad3d157c398c73c684cc0cc2b31d69013, the plugin files of qt6ct are installed into a path literally containing `$out`:
```
$ tree /nix/store/z8z0xy26fdbl7j691rslk7zjbpn0qa8m-qt6ct-0.11/
/nix/store/z8z0xy26fdbl7j691rslk7zjbpn0qa8m-qt6ct-0.11/
├── $out
│   └── lib
│       └── qt-6
│           └── plugins
│               ├── platformthemes
│               │   └── libqt6ct.so
│               └── styles
│                   └── libqt6ct-style.so
├── bin
│   └── qt6ct
├── lib
│   ├── libqt6ct-common.so -> libqt6ct-common.so.0.11
│   └── libqt6ct-common.so.0.11
└── share
    ├── applications
    │   └── qt6ct.desktop
    └── qt6ct
        ├── colors
        │   ├── airy.conf
        │   ├── darker.conf
        │   ├── dusk.conf
        │   ├── ia_ora.conf
        │   ├── sand.conf
        │   ├── simple.conf
        │   └── waves.conf
        └── qss
            ├── fusion-fixes.qss
            ├── scrollbar-simple.qss
            ├── sliders-simple.qss
            ├── tooltip-simple.qss
            └── traynotification-simple.qss

14 directories, 18 files
```
This causes qt6ct's themes to not be applied to applications and the warning banner and popup (when "Information" is clicked) posted under screenshots to be shown in the GUI.

### Steps to reproduce

- Build and run `kdePackages.qt6ct` on a revision after the above commit.
- Observe the described behavior

### Expected behaviour

The plugin files are installed in the correct location

### Screenshots

https://github.com/user-attachments/assets/f190726e-a910-4086-97c1-d53b539c9cf6

### Relevant log output
```console
Configuration path: "/home/lordmzte/.config/qt6ct"
Shared QSS paths: QList("/home/lordmzte/.local/share/qt6ct/qss", "/nix/store/z8z0xy26fdbl7j691rslk7zjbpn0qa8m-qt6ct-0.11/share/qt6ct/qss", "/home/lordmzte/.nix-profile/share/qt6ct/qss", "/nix/profile/share/qt6ct/qss", "/home/lordmzte/.local/state/nix/profile/share/qt6ct/qss", "/etc/profiles/per-user/lordmzte/share/qt6ct/qss", "/nix/var/nix/profiles/default/share/qt6ct/qss", "/run/current-system/sw/share/qt6ct/qss", "/usr/share/qt6ct/qss")
Shared color scheme paths: QList("/home/lordmzte/.local/share/qt6ct/colors", "/nix/store/z8z0xy26fdbl7j691rslk7zjbpn0qa8m-qt6ct-0.11/share/qt6ct/colors", "/home/lordmzte/.nix-profile/share/qt6ct/colors", "/nix/profile/share/qt6ct/colors", "/home/lordmzte/.local/state/nix/profile/share/qt6ct/colors", "/etc/profiles/per-user/lordmzte/share/qt6ct/colors", "/nix/var/nix/profiles/default/share/qt6ct/colors", "/run/current-system/sw/share/qt6ct/colors", "/usr/share/qt6ct/colors")
```
### Additional context

This overlay seems to fix the issue by removing the `"$out"`-prefix.
```nix
(final: prev: {
  kdePackages = prev.kdePackages // {
    qt6ct = prev.qt6ct.overrideAttrs {
      cmakeFlags = [
        (lib.cmakeFeature "PLUGINDIR" prev.kdePackages.qtbase.qtPluginPrefix)
      ];
    };
  };
})
```
### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.47, NixOS, 25.11 (Xantusia), 25.11.20250929.2832ea4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/i78cryn92gv4pjkq1nanc8h3frz48y1m-source`

### Notify maintainers

@Flakebi @Scrumplex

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
GitHub: https://github.com/NixOS/nixpkgs/issues/447457
