From: "loynoir" <loynoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pacman: wrapper `makepkg` env should includes `PACMAN=${pkgs.pacman}/bin/pacman` by default
Date: Sun, 08 Feb 2026 12:12:02 +0000
Message-ID: <488308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/488308
X-GitHub-Login: loynoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

Please select a version.

### Describe the bug

## bug

package `pacman` wrapper `makepkg` env should includes `PACMAN=${pkgs.pacman}/bin/pacman` by default


### Steps to reproduce

## actual

```nix
installPhase = ''
    ${pkgs.coreutils}/bin/env ... ${pkgs.pacman}/bin/makepkg --config ... --printsrcinfo
```

```console
==> ERROR: An unknown error has occurred. Exiting...
```

Seems caused by `trap_exit` caused by `pacman` not found

https://gitlab.archlinux.org/pacman/pacman/-/blob/master/scripts/makepkg.sh.in?ref_type=heads#L1075

```bash
PACMAN_PATH=$(type -P $PACMAN)
```

## workaround

Tested working using

```nix
installPhase = ''
    ${pkgs.coreutils}/bin/env ... PACMAN=${pkgs.pacman}/bin/pacman ... ${pkgs.pacman}/bin/makepkg --config ... --printsrcinfo
```

### Expected behaviour

package `pacman` wrapper `makepkg` env should includes `PACMAN=${pkgs.pacman}/bin/pacman` by default

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os:
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.33.2`
 - nixpkgs: `/nix/store/7bdxin9c2bnd6asn3hr1j0fwyq73rcz7-nixpkgs/nixpkgs`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/488308
