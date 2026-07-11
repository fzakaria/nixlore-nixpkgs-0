From: "NomAnor" <NomAnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qwt: Wrong plugin directory for Qt6
Date: Sat, 11 Jul 2026 10:53:10 +0000
Message-ID: <540705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540705
X-GitHub-Login: NomAnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

The qwt package for Qt6 stores its plugin library in `plugins/designer/libqwt_designer_plugin.so`.
For Qt6, the search path for plugins output by `QLibraryInfo::path(QLibraryInfo::PluginsPath)` is `/nix/store/bmxdr74jgv4z0bkkzjhkbmdpy9y3yvvw-qtbase-6.11.1/lib/qt-6/plugins`. This means the qwt library should me moved to `lib/qt-6/plugins/designer` so the designer can find it in an environmnt created with `qt6.env`.

### Steps to reproduce

```
nix shell --impure --expr 'with (import (builtins.getFlake "nixpkgs") {}); qt6.env "qt-custom" [ qt6Packages.qttools qt6Packages.qwt ]' --command designer
```

The qwt widgets don't show up

### Expected behaviour

The qwt designer plugin should be found.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

My current workaround is
```
qwt = pkgs.qt6Packages.qwt.overrideAttrs (prev: final: {
        preFixup = ''
          mkdir -p "$out/lib/qt-6/plugins"
          mv "$out/plugins/designer" "$out/lib/qt-6/plugins"
          rmdir "$out/plugins"
        '';
      });
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.37-1-lts, Arch Linux, noversion, rolling`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `not found`

### Notify maintainers

@bjornfor 
@panicgh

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
GitHub: https://github.com/NixOS/nixpkgs/issues/540705
