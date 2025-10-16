From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: sentry-cli
Date: Thu, 16 Oct 2025 17:45:19 +0000
Message-ID: <452661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/452661
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

 https://hydra.nixos.org/build/306666704

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

 https://hydra.nixos.org/build/306666704

### Relevant log output

```console
Compiling apple-catalog-parsing v0.0.0 (/private/tmp/nix-build-sentry-cli-2.53.0.drv-0/source/apple-catalog-parsing)
error: failed to run custom build command for `apple-catalog-parsing v0.0.0 (/private/tmp/nix-build-sentry-cli-2.53.0.drv-0/source/apple-catalog-parsing)`

Caused by:
  process didn't exit successfully: `/private/tmp/nix-build-sentry-cli-2.53.0.drv-0/source/target/release/build/apple-catalog-parsing-de21086ce82a964f/build-script-build` (exit status: 101)
  --- stdout
  cargo:rerun-if-changed=native/swift/AssetCatalogParser
  cargo:rerun-if-env-changed=SWIFT_DISABLE_SANDBOX

  --- stderr

  thread 'main' panicked at apple-catalog-parsing/build.rs:55:10:
  Failed to compile SPM: Os { code: 2, kind: NotFound, message: "No such file or directory" }
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...
```

### Additional context

Seems it got broken here https://github.com/NixOS/nixpkgs/pull/439235

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.6.0, macOS 15.6.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Lix, like Nix) 2.93.2
System type: aarch64-darwin
Additional system types: x86_64-darwin
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /Users/arian/.config/nix/nix.conf:/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/ggppip3wfx4vbdc0kxsdniw118viymdg-lix-2.93.2/share`
 - nixpkgs: `/nix/store/znhfiza0p3jc6p24nxbkp2npwsviw8nc-source`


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
GitHub: https://github.com/NixOS/nixpkgs/issues/452661
