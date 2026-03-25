From: "viserctul" <viserctul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: easyeffects: fails to start from DMS launcher
Date: Wed, 25 Mar 2026 22:10:56 +0000
Message-ID: <503520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/503520
X-GitHub-Login: viserctul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

Dank Material Shell prefixes NIXPKGS_QT6_QML_IMPORT_PATH, which is passed on to programs started from dms launcher, specifically easyeffects, causing it to not start, due to incompatible kirigami version being present before prefixing.

### Steps to reproduce

1. Use dms-shell from unstable channel
2. Have easyeffects from stable channel installed
3. Run easyeffects using dms launcher

Or, alternatively:
1. Run ```NIXPKGS_QT6_QML_IMPORT_PATH=$(nix build --print-out-paths --no-link 'github:NixOS/nixpkgs/nixos-unstable#kdePackages.kirigami.unwrapped')/lib/qt-6/qml nix run 'github:NixOS/nixpkgs/nixos-25.11#easyeffects'```

### Expected behaviour

easyefects working despite NIXPKGS_QT6_QML_IMPORT_PATH having incompatible kirigami version before its own prefixing.
easyeffects' own prefixing should work but it doesn't.

### Screenshots

_No response_

### Relevant log output

```console
QQmlApplicationEngine failed to load component
qrc:/qt/qml/ee/ui/contents/ui/Main.qml:214:5: Type PreferencesSheet unavailable
qrc:/qt/qml/ee/ui/contents/ui/PreferencesSheet.qml:339:17: Type FormCard.FormComboBoxDelegate unavailable
qrc:/qt/qml/org/kde/kirigamiaddons/formcard/FormComboBoxDelegate.qml:298:21: Type Components.DialogRoundedBackground unavailable
qrc:/qt/qml/org/kde/kirigamiaddons/components/DialogRoundedBackground.qml:5:1: module "org.kde.kirigami" version 2.20 cannot be imported because:
Cannot load library /nix/store/id7ngnggb9lkiwpwy32qb30i62yybr2q-kirigami-6.24.0/lib/qt-6/qml/org/kde/kirigami/controls/libKirigamiControlsplugin.so: /nix/store/id7ngnggb9lkiwpwy32qb30i62yybr2q-kirigami-6.24.0/lib/qt-6/qml/org/kde/kirigami/controls/libKirigamiControlsplugin.so: undefined symbol: _ZN8Kirigami8Platform13StyleSelector21componentUrlForModuleERK7QStringS4_
terminate called after throwing an instance of 'std::runtime_error'
  what():  Failed to load QML UI
```

### Additional context

https://github.com/AvengeMedia/DankMaterialShell/issues/2039

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.13-zen1, NixOS, 25.11 (Xantusia), 25.11.20260320.812b398`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"home-manager-25.11.tar.gz, nixos-25.11, unstable"`
 - channels(romay): `""`
 - nixpkgs: `/nix/store/8ggk1060asqg0dl17gbysd9zknlzhjca-source`



### Notify maintainers

@getchoo
@aleksana
@Gliczy
      
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/503520
