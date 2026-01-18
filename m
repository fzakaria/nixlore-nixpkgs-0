From: "JulianGro" <JulianGro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: appimage-run: sets QT_PLUGIN_PATH
Date: Sun, 18 Jan 2026 23:34:18 +0000
Message-ID: <481467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/481467
X-GitHub-Login: JulianGro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

When running an AppImage using appimage-run, the `QT_PLUGIN_PATH` is set. According to [this comment](https://github.com/NixOS/nixpkgs/issues/238820#issuecomment-1599456711) `QT_PLUGIN_PATH` is set when KDE applications are installed on the system.

This breaks any Qt-based AppImage that doesn't have the exact same Qt version as is listed in `QT_PLUGIN_PATH`. To quote Qt's documentation *"Do not export QT_PLUGIN_PATH as a system-wide environment variable because it can interfere with other Qt installations."* https://doc.qt.io/qt-6/deployment-plugins.html#the-plugin-directory

### Steps to reproduce

Try running any Qt based AppImage which does not contain the exact same Qt version that is installed on NixOS with KDE. An example is https://public.overte.org/build/overte/release/2025.12.1/Overte-2025.12.1-x86_64.AppImage

### Expected behaviour

appimage-run should not set `QT_PLUGIN_PATH`. 

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Closely related issue: https://github.com/NixOS/nixpkgs/issues/238820


### System metadata

-

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/481467
