From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lixPackageSets.git.lix: fails to compile with `ERROR: Unknown option: "mimalloc".`
Date: Thu, 22 Oct 2026 01:34:11 +0000
Message-ID: <577149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/577149
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

The most recent revision of NixOS unstable (https://github.com/NixOS/nixpkgs/tree/02c087f3fe673c9e317f206a627cb6b910336dbe) fails to build `lixPackageSets.git.lix` with an error from meson. Hydra can reproduce this failure: https://hydra.nixos.org/build/350323665/step/1/log. Here's a snippet of the log:

```
The Meson build system
Version: 1.12.1
Source dir: /build/source
Build dir: /build/source/build
Build type: native build

meson.build:35:0: ERROR: Unknown option: "mimalloc".

A full log can be found at /build/source/build/meson-logs/meson-log.txt
```

Most recent relevant commit seems to be 8d8ca25b2e7e4abf835f0140183bb659b2d2757e, which gated enabling `mimalloc` behind a version check. I'm unsure why, but it seems to still fail even on this bleeding-edge build of Lix. I compared the Nixpkgs derivation to the upstream derivation at https://git.lix.systems/lix-project/lix/src/branch/main/package.nix, and they both seem to enable mimalloc in the same ways, so I'm unsure what's going on here.

### Steps to reproduce

- `nix build github:NixOS/nixpkgs/02c087f3fe673c9e317f206a627cb6b910336dbe#lixPackageSets.git.lix`

### Minimal reproducer

```nix
{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/02c087f3fe673c9e317f206a627cb6b910336dbe";

  outputs =
    { nixpkgs, ... }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
    in
    {
      packages.${system}.default = pkgs.lixPackageSets.git.lix;
    };
}
```

### Expected behaviour

I would expect it to not fail, since it seems upstream expects this to work.

### Screenshots

N/A

### Relevant log output

```console
structuredAttrs is enabled
Running phase: unpackPhase
unpacking source archive /nix/store/k2xhbzbacswj2yyhfxpkb9lckh1xkb6q-source
source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
separate-debug-info: recording checksum of source files for debug support...
Running phase: patchPhase
patching script interpreter paths in tests doc/manual
tests/functional/mtls-substituter-ssl-client-cert.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/nnm9gdr70ihc6zc9298mzz8jpcgaciql-bash-5.3p20/bin/bash"
tests/functional/mtls-nix-binary-cache-ssl-server.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/yk2blrxsc3vmq9sglh6lvk2cisd5hsb2-python3-3.14.8-env/bin/python3"
tests/functional/user-envs.builder.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/nnm9gdr70ihc6zc9298mzz8jpcgaciql-bash-5.3p20/bin/bash"
tests/functional/push-to-store.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/nnm9gdr70ihc6zc9298mzz8jpcgaciql-bash-5.3p20/bin/bash"
tests/functional/diff-hook.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/nnm9gdr70ihc6zc9298mzz8jpcgaciql-bash-5.3p20/bin/bash"
tests/functional/init.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/nnm9gdr70ihc6zc9298mzz8jpcgaciql-bash-5.3p20/bin/bash"
tests/functional/install-darwin.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/nnm9gdr70ihc6zc9298mzz8jpcgaciql-bash-5.3p20/bin/bash"
tests/functional2/cli/assets/fmt.simple.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/nnm9gdr70ihc6zc9298mzz8jpcgaciql-bash-5.3p20/bin/bash"
tests/functional2/testlib/global_assets/user-envs/user-envs.builder.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/nnm9gdr70ihc6zc9298mzz8jpcgaciql-bash-5.3p20/bin/bash"
doc/manual/process-includes.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/nnm9gdr70ihc6zc9298mzz8jpcgaciql-bash-5.3p20/bin/bash"
doc/manual/json-to-tree.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/yk2blrxsc3vmq9sglh6lvk2cisd5hsb2-python3-3.14.8-env/bin/python3"
doc/manual/generate-deps.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/yk2blrxsc3vmq9sglh6lvk2cisd5hsb2-python3-3.14.8-env/bin/python3"
doc/manual/render-manpage.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/nnm9gdr70ihc6zc9298mzz8jpcgaciql-bash-5.3p20/bin/bash"
doc/manual/substitute.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/yk2blrxsc3vmq9sglh6lvk2cisd5hsb2-python3-3.14.8-env/bin/python3"
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/lix-2.96.0-pre-20260408_bc9fb560ac2d-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
mesonConfigurePhase flags: --prefix=/nix/store/w3v7p38nqd300d8ijww8482509713mky-lix-2.96.0-pre-20260408_bc9fb560ac2d --libdir=/nix/store/w3v7p38nqd300d8ijww8482509713mky-lix-2.96.0-pre-20260408_bc9fb560ac2d/lib --libexecdir=/nix/store/w3v7p38nqd300d8ijww8482509713mky-lix-2.96.0-pre-20260408_bc9fb560ac2d/libexec --bindir=/nix/store/w3v7p38nqd300d8ijww8482509713mky-lix-2.96.0-pre-20260408_bc9fb560ac2d/bin --sbindir=/nix/store/w3v7p38nqd300d8ijww8482509713mky-lix-2.96.0-pre-20260408_bc9fb560ac2d/sbin --includedir=/nix/store/vf02aa9q9hyvjd80giv128yjfzcpw73b-lix-2.96.0-pre-20260408_bc9fb560ac2d-dev/include --mandir=/nix/store/hjnbvilpyk9j3j8zig3znkxr2zam1gzm-lix-2.96.0-pre-20260408_bc9fb560ac2d-man/share/man --infodir=/nix/store/w3v7p38nqd300d8ijww8482509713mky-lix-2.96.0-pre-20260408_bc9fb560ac2d/share/info --localedir=/nix/store/w3v7p38nqd300d8ijww8482509713mky-lix-2.96.0-pre-20260408_bc9fb560ac2d/share/locale -Dauto_features=enabled -Dwrap_mode=nodownload --buildtype=debugoptimized -Db_lto=true -Dgc=enabled -Denable-tests=true -Denable-docs=true -Dinternal-api-docs=enabled -Denable-embedded-sandbox-shell=false -Dmimalloc=disabled -Denable-contrib-plugins=true -Dseccomp-sandboxing=enabled -Dstore-dir=/nix/store -Dstate-dir=/nix/var -Dsysconfdir=/etc -Ddtrace-probes=enabled -Dsandbox-shell=/nix/store/3vpbikxxrwbmkd0jpbji1626spi90v18-busybox-1.37.0/bin/busybox -Dbuild-test-env=/nix/store/8l42mn9r2x9bchga5fkmy0w3cdqrdywx-busybox-static-x86_64-unknown-linux-musl-1.37.0/bin:/nix/store/j9jln4hvkn34rmymky5apffpshh5njhr-acl-static-x86_64-unknown-linux-musl-2.4.0-bin/bin -Dbuild-test-shell=/nix/store/26d5h7013nhfqzsdpjnxl0ylnh1k9lhq-bash-interactive-static-x86_64-unknown-linux-musl-5.3p20/bin --native-file=/nix/store/cmda4sc933j906vgip0762gy2rfx70w1-lix-cross-file.conf
The Meson build system
Version: 1.12.1
Source dir: /build/source
Build dir: /build/source/build
Build type: native build

meson.build:35:0: ERROR: Unknown option: "mimalloc".

A full log can be found at /build/source/build/meson-logs/meson-log.txt
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.9-xanmod1, NixOS, 26.11 (Zokor), 26.11.20261010.6510408`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/frontear/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/frontear/.nix-profile/etc/xdg/nix/nix.conf:/home/frontear/.local/state/nix/profile/etc/xdg/nix/nix.conf:/home/frontear/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/frontear/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/store/yykcmicwbjdn587vy762wippkp5z9w9g-gnome-settings-daemon-50.1/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/06j1ymvybr8z3ckwyxw1bh87ahx1i938-lix-2.95.3/share`
 - nixpkgs: `/nix/store/i0nmzq93rdzpwrr40rz3zdqw8lwmj5k3-input-farm/nixpkgs`

### Notify maintainers

@NixOS/lix-maintainers @TyceHerrman 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/577149
