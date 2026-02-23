From: "p0ro70" <p0ro70@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ffado-mixer: fails to start, missing a QT XCB plugin
Date: Mon, 23 Feb 2026 19:42:02 +0000
Message-ID: <493421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493421
X-GitHub-Login: p0ro70
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

# Observed failure

  I can install the package, but I can't start it.

  Calling for `ffado-mixer` in a terminal will inform that it can't start because a Qt platform plugin is missing.

  I also tried to run it in a nix-shell providing dependencies but got different errors.

  It might be worth clarifying that I'm running a minimal desktop interface with XMonad and I'm probably missing a desktop dependency that is discoverable in most user's systems in PATH.

# Error messages

## While calling the mixer


```
qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

[1]    931140 abort (core dumped)  ffado-mixer
```

## Calling the mixer with `QT_DEBUG_PLUGINS`

```
QFactoryLoader::QFactoryLoader() checking directory path "/home/oc/.local/lib/qt-5.15.18/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/run/wrappers/lib/qt-5.15.18/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/home/oc/.nix-profile/lib/qt-5.15.18/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/profile/lib/qt-5.15.18/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/home/oc/.local/state/nix/profile/lib/qt-5.15.18/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/etc/profiles/per-user/oc/lib/qt-5.15.18/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/var/nix/profiles/default/lib/qt-5.15.18/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/run/current-system/sw/lib/qt-5.15.18/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/home/oc/.npm-global/lib/qt-5.15.18/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/home/oc/.nargo/lib/qt-5.15.18/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/home/oc/lib/qt-5.15.18/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/jj6jldlw37r8yy9kc1smrax9dhnjm2x4-python3-3.13.9/bin/platforms" ...
qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

[1]    931203 abort (core dumped)  ffado-mixer
```

### Steps to reproduce

Invoke `ffado-mixer`.

### Expected behaviour

A GUI should lanch and a DBus server should be started.

### Screenshots

_No response_

### Relevant log output

```console
monolito :: ~ 130 » export QT_DEBUG_PLUGINS=1 && ffado-mixer
QFactoryLoader::QFactoryLoader() checking directory path "/home/oc/.local/lib/qt-5.15.18/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/run/wrappers/lib/qt-5.15.18/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/home/oc/.nix-profile/lib/qt-5.15.18/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/profile/lib/qt-5.15.18/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/home/oc/.local/state/nix/profile/lib/qt-5.15.18/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/etc/profiles/per-user/oc/lib/qt-5.15.18/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/var/nix/profiles/default/lib/qt-5.15.18/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/run/current-system/sw/lib/qt-5.15.18/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/home/oc/.npm-global/lib/qt-5.15.18/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/home/oc/.nargo/lib/qt-5.15.18/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/home/oc/lib/qt-5.15.18/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/jj6jldlw37r8yy9kc1smrax9dhnjm2x4-python3-3.13.9/bin/platforms" ...
qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

[1]    931203 abort (core dumped)  ffado-mixer
```

### Additional context

The system is not running a full Gnome or KDE installation.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.63, NixOS, 25.11 (Xantusia), 25.11.3202.30a3c519afcf`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-25.11"`
 - channels(oc): `"inestable"`
 - nixpkgs: `/nix/store/2ax5fc7s1w96xkav8kjmp29g9gb1sd1y-nixos-25.11/nixos`

### Notify maintainers

@michojel 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/493421
