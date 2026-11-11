From: "jqueuniet" <jqueuniet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cargo-release: fails to build due to rustc version mismatch
Date: Wed, 11 Nov 2026 06:29:21 +0000
Message-ID: <586578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/586578
X-GitHub-Login: jqueuniet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

Since PR #582469 upgraded cargo-release to 1.1.7 on 26.05, it cannot be built anymore due to a rustc version mismatch: cargo-release requires >= 1.97, but 26.05 only provides 1.95.0.

### Steps to reproduce

Attempt to install cargo-release with the default 26.05 rustc version.

`nix build 'github:NixOS/nixpkgs/ac588ef1c914865dad517b337ea0eb9694a4021c#cargo-release'`

### Minimal reproducer

```nix

```

### Expected behaviour

cargo-release is installed

### Screenshots

_No response_

### Relevant log output

```console
error: builder for '/nix/store/mhlil6mp60sgb7ga31i43aw0z0b9y7ll-cargo-release-1.1.7.drv' failed with exit code 101;
         last 18 log lines:
         > Running phase: unpackPhase
         > unpacking source archive /nix/store/0729xrgi3vs5v2jl87cqkcyplczgzgnr-source
         > source root is source
         > Executing cargoSetupPostUnpackHook
         > Finished cargoSetupPostUnpackHook
         > Running phase: patchPhase
         > Executing cargoSetupPostPatchHook
         > Validating consistency between /build/source/Cargo.lock and /build/cargo-release-1.1.7-vendor/Cargo.lock
         > Finished cargoSetupPostPatchHook
         > Running phase: updateAutotoolsGnuConfigScriptsPhase
         > Running phase: configurePhase
         > Running phase: buildPhase
         > Executing cargoBuildHook
         > cargoBuildHook flags: -j 16 --target x86_64-unknown-linux-gnu --offline --profile release --no-default-features
         > error: rustc 1.95.0 is not supported by the following packages:
         >   cargo-release@1.1.7 requires rustc 1.97
         >   cargo-release@1.1.7 requires rustc 1.97
         >
         For full logs, run:
              nix log /nix/store/mhlil6mp60sgb7ga31i43aw0z0b9y7ll-cargo-release-1.1.7.drv

# nix log /nix/store/mhlil6mp60sgb7ga31i43aw0z0b9y7ll-cargo-release-1.1.7.drv
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/0729xrgi3vs5v2jl87cqkcyplczgzgnr-source
source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/cargo-release-1.1.7-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing cargoBuildHook
cargoBuildHook flags: -j 16 --target x86_64-unknown-linux-gnu --offline --profile release --no-default-features
error: rustc 1.95.0 is not supported by the following packages:
  cargo-release@1.1.7 requires rustc 1.97
  cargo-release@1.1.7 requires rustc 1.97
```

### Additional context

_No response_

### System metadata

fetching path input 'path:/nix/store/07n9a4m7mp105215ms5x0ybli2kc3da4-source'
 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.1, NixOS, 26.05 (Yarara), 26.05.20261031.fa13731`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.3
System type: x86_64-linux
Additional system types: aarch64-linux, i686-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/johann/.config/nix/nix.conf:/home/johann/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/johann/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/johann/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/johann/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/johann/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/nrv9lwz4as6ph0vxj13qd99fc6gd5fh9-lix-2.94.3/share`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/store/07n9a4m7mp105215ms5x0ybli2kc3da4-source`

### Notify maintainers

@Gerschtli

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
GitHub: https://github.com/NixOS/nixpkgs/issues/586578
