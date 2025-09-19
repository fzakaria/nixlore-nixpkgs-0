From: "Noratrieb" <Noratrieb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: wasmtime
Date: Fri, 19 Sep 2025 19:22:32 +0000
Message-ID: <444423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444423
X-GitHub-Login: Noratrieb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

```
  boot.binfmt = {
    emulatedSystems = [ "wasm32-wasi" ];
    preferStaticEmulators = true;
  };
```

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output

```console
>    Compiling wasmtime-wasi-io v36.0.2 (/build/source/crates/wasi-io)
       >    Compiling wasmtime-internal-explorer v36.0.2 (/build/source/crates/explorer)
       >    Compiling wasmtime-cli-flags v36.0.2 (/build/source/crates/cli-flags)
       >    Compiling wasmtime-wast v36.0.2 (/build/source/crates/wast)
       >    Compiling wasmtime-wasi-config v36.0.2 (/build/source/crates/wasi-config)
       >    Compiling wasmtime-wasi-keyvalue v36.0.2 (/build/source/crates/wasi-keyvalue)
       >    Compiling wasi-common v36.0.2 (/build/source/crates/wasi-common)
       >    Compiling wasmtime-wasi v36.0.2 (/build/source/crates/wasi)
       >    Compiling wasmtime-wasi-threads v36.0.2 (/build/source/crates/wasi-threads)
       >    Compiling wasmtime-wasi-http v36.0.2 (/build/source/crates/wasi-http)
       >    Compiling wasmtime-wasi-tls v36.0.2 (/build/source/crates/wasi-tls)
       >    Compiling wasmtime-c-api v36.0.2 (/build/source/crates/c-api/artifact)
       > warning: dropping unsupported crate type `cdylib` for target `x86_64-unknown-linux-musl`
       >
       > warning: `wasmtime-c-api` (lib) generated 1 warning
       >     Finished `release` profile [optimized] target(s) in 3m 20s
       > Executing cargoInstallPostBuildHook
       > Finished cargoInstallPostBuildHook
       > Finished cargoBuildHook
       > buildPhase completed in 3 minutes 22 seconds
       > Running phase: installPhase
       > Executing cargoInstallHook
       > Moving /nix/store/rw5ahvan35c8hs64fgvzj54h17ps607f-wasmtime-static-x86_64-unknown-linux-musl-36.0.2/lib to /nix/store/03hp08zn7sj532pwgvhfzbwf6a17dh3k-wasmtime-static-x86_64-unknown-linux-musl-36.0.2-dev/lib
       > rm: missing operand
       > Try 'rm --help' for more information.
       For full logs, run:
         nix log /nix/store/ahhr42cnyzsxfsrpf8635zlzdxwyb2p1-wasmtime-static-x86_64-unknown-linux-musl-36.0.2.drv
error: 1 dependencies of derivation '/nix/store/2l2s1ig5hfq1lap2dk7d0bjmdzjrpikp-X-Restart-Triggers-systemd-binfmt.drv' failed to build
error: 1 dependencies of derivation '/nix/store/4g5gggfpmjdwr8d75l2vdarlvvfh3sh8-nix.conf.drv' failed to build
error: 1 dependencies of derivation '/nix/store/r68yr9pvi4kp8m9slpav2vm322nnfpdg-nixos-tmpfiles.d.drv' failed to build
error: 1 dependencies of derivation '/nix/store/mj0klmhjrh8pgv2jlldwlywy9c8c279r-etc.drv' failed to build
```

### Additional context

Updating nixpkgs caused my config to fail to build, likely from #440501.

This is likely from this line: https://github.com/NixOS/nixpkgs/blob/0147c2f1d54b30b5dd6d4a8c8542e8d7edf93b5d/pkgs/by-name/wa/wasmtime/package.nix#L68

And 
> warning: dropping unsupported crate type `cdylib` for target `x86_64-unknown-linux-musl`

Wasmtime as a binfmt runtime is statically linked with musl. But rustc doesn't support shared libraries on the musl target by default, so there are no shared libraries, so the `rm` has no arguments and fails.


### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.4, 🏳️‍⚧️, 25.11 (Xantusia), 25.11.20250902.d0fc308`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos"`
 - channels(nils): `"nixos"`
 - nixpkgs: `/nix/store/8vfhnwmmzqqzy97q9c5m4bzyaqqf63zy-source`

### Notify maintainers

@ereslibre @matthewbauer @nekowinston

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
GitHub: https://github.com/NixOS/nixpkgs/issues/444423
