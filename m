From: "neonvoidx" <neonvoidx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: sgdboop
Date: Thu, 01 Jan 2026 18:52:45 +0000
Message-ID: <475987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475987
X-GitHub-Login: neonvoidx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

After running `nix flake update` sgdboop is failing to build. Which seems related to https://github.com/NixOS/nixpkgs/issues/475479

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/318189480

### Relevant log output

```console
nix log /nix/store/2jvv25hmxdgcfg909fxwr9fccmw21h5j-sgdboop-1.3.1.drv
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/bn3mn67a8gvqj3bb4y2jb0gcbw9vnya2-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/4j21p4f6pj4ql0psjsg3mg9c63fkdnkm-hide_desktop_entry.patch
patching file linux-release/com.steamgriddb.SGDBoop.desktop
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: SHELL=/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash FLATPAK_ID=fake
gcc -g sgdboop.c curl-helper.c gui-helper-gtk.c string-helpers.c crc.c -I/nix/store/fh39ai11kl06jijkj2xjcgka8slkf7q8-gtk+3-3.24.51-dev/include/gtk-3.0 -I/nix/store/q1vzxc56fj1pqdipzh89m4mz278n9fiz-at-spi2-core-2.58.2-dev/include/atk-1.0 -I/nix/store/j359ndglk11>
sgdboop.c: In function 'main':
sgdboop.c:1280:60: error: too many arguments to function 'getMods'; expected 0, have 1
 1280 |                                                 appsMods = getMods(includeMods);
      |                                                            ^~~~~~~ ~~~~~~~~~~~
sgdboop.c:933:21: note: declared here
  933 | struct nonSteamApp* getMods() {
      |                     ^~~~~~~
make: *** [Makefile:17: build] Error 1
```

### Additional context

_No response_

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.63, NixOS, 26.05 (Yarara), 26.05.20251228.c0b0e0f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+1`
 - nixpkgs: `/nix/store/xzl5dhddgjxp2p18h5qpkhvlkp8128j1-source`
```

### Notify maintainers

@Saturn745  @fxzzi 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/475987
