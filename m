From: "KristianKarl" <KristianKarl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: davinci-resolve-studio: Build failure; hash mismatch in fixed-output derivation
Date: Tue, 15 Sep 2026 16:29:09 +0000
Message-ID: <563630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/563630
X-GitHub-Login: KristianKarl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

davinci-resolve-studio 21.1 fails to build when running `sudo nixos-rebuild switch`
```
error:  hash mismatch in fixed-output derivation '/nix/store/xslakpl1d6zzhvx5m8g2drvd3cjd9f3a-davinci-resolve-studio-src.zip.drv':
         specified: sha256-D5RjUukwKMpULrDfMJOPsPWW9FxhQ/IUMh76u5JLytA=
            got:    sha256-P+zu8/OuFcDcIkwV3UMq0qg9U2JEGRkKDP+VLQesZjw=
```
### Steps to reproduce

Run: `sudo nixos-rebuild switch --upgrade`

### Expected behaviour

The build should finnsh be successful.

### Screenshots

_No response_

### Relevant log output
```console
sudo nixos-rebuild switch --upgrade
:
:
error: hash mismatch in fixed-output derivation '/nix/store/xslakpl1d6zzhvx5m8g2drvd3cjd9f3a-davinci-resolve-studio-src.zip.drv':
         specified: sha256-D5RjUukwKMpULrDfMJOPsPWW9FxhQ/IUMh76u5JLytA=
            got:    sha256-P+zu8/OuFcDcIkwV3UMq0qg9U2JEGRkKDP+VLQesZjw=
error: Cannot build '/nix/store/6jaffmv52nfmvz7cs94rahpr7lff6y5g-davinci-resolve-studio-21.1.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/l7lgrcjyj7ycg7i6dj9fd8vhd3nb6rhy-davinci-resolve-studio-21.1
error: Cannot build '/nix/store/isn71x06rr4vhsi5r6p82sc758nis47f-davinci-resolve-studio-21.1.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/9dgcslbv9q0ql3m0ig9012w6g1zk12sz-davinci-resolve-studio-21.1
error: Cannot build '/nix/store/3gwkj9mh0jnfcc88spy643363s6wxpj0-davinci-resolve-studio-21.1_fish-completions.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/s8fiskyxrvdn5gbj4sw58v8pmfr1a1m9-davinci-resolve-studio-21.1_fish-completions
error: Cannot build '/nix/store/6bl39h4hppdbdkfdn5fd0qbjsm2c6l6j-man-paths.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/m565h1mkl8322m4bv1fbw6pd6skd0iq4-man-paths
error: Cannot build '/nix/store/ss741xagzzijy4n0cd7j7hqg8q3wyb0i-system-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/61rnyj4cwi5n6il52ydkgvi9napxrg75-system-path
error: Cannot build '/nix/store/q4cypx82kjmb035sldhi0mqv5ylay6kl-nixos-system-desktop-26.11pre1073009.ef34387ddd75.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/y7mhs0lpl0fivcb60d1rl1hr352ynvza-nixos-system-desktop-26.11pre1073009.ef34387ddd75
Command 'nix-build '<nixpkgs/nixos>' --attr config.system.build.toplevel --no-out-link' returned non-zero exit status 102.
```
### Additional context

I manage to build davinici resolve studio 21.1 locally when updating the hash to `sha256-P+zu8/OuFcDcIkwV3UMq0qg9U2JEGRkKDP+VLQesZjw=`

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.4, NixOS, 26.11 (Zokor), 26.11pre1069856.d6524aaca2ff`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixos, nixpkgs"`
 - nixpkgs: `/nix/store/gk6xi32pyyyh79knk65jznnq4c4gskwx-nixos/nixos`

### Notify maintainers

@amarshall @XBagon @toXel @cafkafk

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
GitHub: https://github.com/NixOS/nixpkgs/issues/563630
