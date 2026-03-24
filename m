From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: kubo
Date: Tue, 24 Mar 2026 06:03:34 +0000
Message-ID: <502938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/502938
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

1. `nom build --no-link --print-out-paths --print-build-logs -v -f . kubo` (or any equivalent)

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/324246598

### Relevant log output

```console
Building subPackage ./cmd/ipfs
# github.com/cockroachdb/swiss
vendor/github.com/cockroachdb/swiss/map.go:286:7: undefined: hashFn
vendor/github.com/cockroachdb/swiss/map.go:337:14: undefined: getRuntimeHasher
vendor/github.com/cockroachdb/swiss/map.go:338:22: undefined: fastrand64
vendor/github.com/cockroachdb/swiss/map.go:600:23: undefined: fastrand64
vendor/github.com/cockroachdb/swiss/map.go:649:19: undefined: fastrand64
vendor/github.com/cockroachdb/swiss/map.go:670:20: undefined: fastrand64
vendor/github.com/cockroachdb/swiss/options.go:30:14: undefined: hashFn
```

### Additional context

- *kubo* fails to compile with Golang 1.26 bumped by #490142
  - switching to *buildGo125Module* fixes the build
- *ipfs-cluster* had the same error with the prior version (1.25): #449514
- upstream reports issues with 1.26 on Windows: https://github.com/ipfs/kubo/issues/11214

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.13, NixOS, 26.05 (Yarara), 26.05`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.0-092064d
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/benaryorg/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/benaryorg/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/benaryorg/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/benaryorg/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/aj6mc4mna9fiddw6k2xq8yxdpb9d7myk-lix-2.95.0-092064d/share`
 - nixpkgs: `/nix/store/a3gywf68ms2qbcxq4mpj3awz7g10gq0c-source`

### Notify maintainers

- @Luflosi

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/502938
