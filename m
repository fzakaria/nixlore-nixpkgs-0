From: "YTG1234" <YTG1234@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: qt6.qtbase
Date: Sun, 26 Oct 2025 12:13:05 +0000
Message-ID: <455815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455815
X-GitHub-Login: YTG1234
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

Try to build the package, such as in the Nix REPL (using the flake for convenience):

```nix
> :lf github:nixos/nixpkgs/nixos-unstable
> :b legacyPackages.aarch64-darwin.qt6.qtbase
```

Requires a Darwin system. I don't know whether this fails on platforms other than `aarch64-darwin`.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/311272224

### Relevant log output

```console
-- Configuring done (55.0s)
CMake Error: The following variables are used in this project, but they are set to NOTFOUND.
Please set them or make sure they are set and tested correctly in the CMake files:
FWNetwork
    linked by target "Network" in directory /nix/store/p8dkm0aadr4qjs825gk8fzkfspx84lid-qtbase-6.10.0/.build/qtbase-everywhere-src-6.10.0/src/network
    linked by target "QAppleNetworkInformationPlugin" in directory /nix/store/p8dkm0aadr4qjs825gk8fzkfspx84lid-qtbase-6.10.0/.build/qtbase-everywhere-src-6.10.0/src/plugins/networkinformation/apple
```

### Additional context

The package isn't listed in the package search. In Hydra, it failed as a dependency of `python312Packages.pivy`, and in my case it was as a dependency of `qbittorrent`.

### System metadata

``` 
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.6.0, macOS 15.6`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: aarch64-darwin
Additional system types: x86_64-darwin
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /Users/[user removed]/.config/nix/nix.conf:/Users/[user removed]/.nix-profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/[user removed]/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/53a3l0dbingi2ki7680fqpxg13r172gz-lix-2.93.3/share`
 - nixpkgs: `/nix/store/7agp54mgffm9m1wc1kgmkm37pvy18qhf-source`
 ```

### Notify maintainers

@NickCao @LunNova 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/455815
