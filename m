From: "fenhl" <fenhl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cargo-ndk: does not work with virtual workspaces
Date: Tue, 15 Jul 2025 07:24:53 +0000
Message-ID: <425311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425311
X-GitHub-Login: fenhl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

Nixpkgs provides version 3.5.7 of the `cargo-ndk` package, which does not work with virtual Rust workspaces, as originally reported at https://github.com/bbqsrc/cargo-ndk/issues/137. The `cargo-ndk` maintainer responded to that report by yanking the affected versions from crates.io, making 3.5.4 the latest supported version.

### Steps to reproduce

1. Create the following directory structure:
    * `Cargo.toml`:
        ```toml
        [workspace]
        members = ["crate"]
        ```
    * `crate/Cargo.toml`:
        ```toml
        [package]
        name = "cargo-ndk-test"

        [lib]
        name = "cargondktest"
        crate-type = ["cdylib"]
        ```
    * `crate/src/lib.rs`: (empty file)
    * `shell.nix`:
        ```nix
        { pkgs ? import <nixpkgs> {
            config = {
                allowUnfree = true;
                android_sdk.accept_license = true;
            };
        } }: let
            android-sdk = (pkgs.androidenv.composeAndroidPackages {
                includeNDK = true;
            }).androidsdk;
        in pkgs.mkShell {
            packages = with pkgs; [
                cargo
                cargo-ndk
            ];
            shellHook = ''
                export ANDROID_HOME=${android-sdk}/libexec/android-sdk;
                export ANDROID_NDK_HOME=$ANDROID_HOME/ndk-bundle;
            '';
        }
        ```
2. `nix-shell`
3. `cargo ndk build`

### Expected behaviour

cargo-ndk should start to compile the crate, failing with “can't find crate for `std`”

### Screenshots

_No response_

### Relevant log output
```console
$ cargo ndk build
error: Failed loading manifest
error: Could not derive library name from Cargo.toml
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.37, NixOS, 25.05 (Warbler), 25.05.20250712.650e572`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/3y2jb4nbmrxx5qwhja3njvvxhjs1bxla-source`

### Notify maintainers

@MGlolenstine

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/425311
