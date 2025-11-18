From: "minhtrancccp" <minhtrancccp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kdePackages.plasma-welcome: missing `share/wallpapers` directory
Date: Tue, 18 Nov 2025 15:29:11 +0000
Message-ID: <462921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462921
X-GitHub-Login: minhtrancccp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

the directory `share/wallpapers` does not exist in the store's build, causing `QML QQuickImage` to complain about not being able to open images in the terminal log

### Steps to reproduce

`nix run github:NixOS/nixpkgs/50a96ed#legacyPackages.x86_64-linux.kdePackages.plasma-welcome`

### Expected behaviour

`share/wallpapers` exists

### Screenshots

_No response_

### Relevant log output

```console
> nix run github:NixOS/nixpkgs/50a96ed#legacyPackages.x86_64-linux.kdePackages.plasma-welcome

qrc:/qt/qml/org/kde/plasma/welcome/private/MockCard.qml:59:9: QML QQuickImage: Cannot open: file:///nix/store/qlgw47ybpsfx3w1cikqgqvs4khh4zbl2-plasma-welcome-6.5.2/share/wallpapers/Next/contents/images/5120x2880.png
qrc:/qt/qml/org/kde/plasma/welcome/private/MockCard.qml:59:9: QML QQuickImage: Cannot open: file:///nix/store/qlgw47ybpsfx3w1cikqgqvs4khh4zbl2-plasma-welcome-6.5.2/share/wallpapers/Next/contents/images/5120x2880.png
kf.kcmutils: Trying to use rootObject before initialization is completed, whilst using setInitializationDelayed. Forcing completion

> ls /nix/store/qlgw47ybpsfx3w1cikqgqvs4khh4zbl2-plasma-welcome-6.5.2/share/wallpapers

ls: cannot access '/nix/store/qlgw47ybpsfx3w1cikqgqvs4khh4zbl2-plasma-welcome-6.5.2/share/wallpapers': No such file or directory
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.8, NixOS, 25.11 (Xantusia), 25.11.20251116.50a96ed`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.33pre20251107_479b6b73`
 - nixpkgs: `/nix/store/qjg5hnnkydk3mri5k6rydhj08x9s7xya-source`

### Notify maintainers

@ttuegel @FRidh @K900 @LunNova @NickCao @SCOTT-HAMILTON @SuperSandro2000 @bkchr @ilya-fedin @mjm @nyanloutre @peterhoeg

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
GitHub: https://github.com/NixOS/nixpkgs/issues/462921
