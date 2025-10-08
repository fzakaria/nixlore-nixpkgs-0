From: "BifbofII" <BifbofII@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: aflplusplus
Date: Wed, 08 Oct 2025 12:55:04 +0000
Message-ID: <449914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449914
X-GitHub-Login: BifbofII
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

The unstable build for `aflplusplus` seems to have broken due to an LLVM update in nixpkgs.

`nix build .#aflplusplus` fails on the `nixpkgs-unstable` branch.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/308802336

### Relevant log output

```console
make -j -f GNUmakefile.llvm
make[1]: Entering directory '/build/source'
make[1]: warning: -j0 forced in submake: resetting jobserver mode.
GNUmakefile.llvm:81: *** llvm_mode only supports llvm from version 3.8 onwards - or your version is too new. Upgrade AFL++ if possible or downgrade LLVM..  Stop.
make[1]: Leaving directory '/build/source'
make: [GNUmakefile:354: llvm] Error 2 (ignored)
[-] Compiling afl-cc failed. You seem not to have a working compiler.
make: *** [GNUmakefile:355: llvm] Error 1
```

### Additional context

It might be easiest to update `aflplusplus` to `[v4.34c](https://github.com/AFLplusplus/AFLplusplus/releases/tag/v4.34c)`, which comes with support for LLVM 22.

### System metadata

->> nix-shell -p nix-info --run "nix-info -m"
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.47, NixOS, 25.11 (Xantusia), 25.11.20250919.8eaee11`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/081zspnjiwbq85jqhx89gkk2nbyrfg3y-source`

### Notify maintainers

@risicle @Mindavi @msanft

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
GitHub: https://github.com/NixOS/nixpkgs/issues/449914
