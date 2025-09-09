From: "loewenheim" <loewenheim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: sentry-cli
Date: Tue, 09 Sep 2025 10:46:38 +0000
Message-ID: <441427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/441427
X-GitHub-Login: loewenheim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

`sentry-cli` 2.53.0 does not build on `aarch64-darwin` because on that system it now requires a a Swift compiler. Unfortunately, merely adding `swift` and `swiftpm` to `nativeBuildInputs` does not fix the problem for me.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/306666704

### Relevant log output

```console
As the package is currently defined:

error: failed to run custom build command for `apple-catalog-parsing v0.0.0 (/nix/var/nix/builds/nix-build-sentry-cli-2.53.0.drv-0/source/apple-catalog-parsing)`

Caused by:
  process didn't exit successfully: `/nix/var/nix/builds/nix-build-sentry-cli-2.53.0.drv-0/source/target/release/build/apple-catalog-parsing-de21086ce82a964f/build-script-build` (exit s>
  --- stdout
  cargo:rerun-if-changed=native/swift/AssetCatalogParser
  cargo:rerun-if-env-changed=SWIFT_DISABLE_SANDBOX

  --- stderr

  thread 'main' panicked at apple-catalog-parsing/build.rs:55:10:
  Failed to compile SPM: Os { code: 2, kind: NotFound, message: "No such file or directory" }


If `swift` and `swiftpm` are added to `nativeBuildInputs`:

Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/fwb7z9gfadqkp94zhc5s2h0azh21yjrr-source
source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Executing cargoSetupPostPatchHook
Validating consistency between /nix/var/nix/builds/nix-build-sentry-cli-2.53.0.drv-0/source/Cargo.lock and /nix/var/nix/builds/nix-build-sentry-cli-2.53.0.drv-0/sentry-cli-2.53.0-vendor>
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j 10 -c release
error: Could not find Package.swift in this directory or any of its parent directories.
```

### Additional context

_No response_

### System metadata

```
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.5.0, macOS 15.5`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.2
System type: aarch64-darwin
Additional system types: x86_64-darwin
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /Users/sebastian/.config/nix/nix.conf:/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/ggppip3wfx4vbdc0kxsdniw118viymdg-lix-2.93.2/share`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `not found`
```

### Notify maintainers

@rizary 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/441427
