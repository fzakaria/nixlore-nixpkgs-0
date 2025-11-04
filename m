From: "riking" <riking@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python314Packages.pydantic-core
Date: Tue, 04 Nov 2025 22:26:37 +0000
Message-ID: <458629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458629
X-GitHub-Login: riking
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

`nix-shell -p python314Packages.geopandas`
`nix-shell -p python314Packages.pydantic-core`


### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

https://hydra.nixos.org/build/312541216

### Relevant log output

```console
💥 maturin failed
  Caused by: Failed to build a native library through cargo
       >   error: the configured Python interpreter version (3.14) is newer than PyO3's maximum supported version (3.13)
       >   = help: please check if an updated version of PyO3 is available. Current version: 0.24.1
       >   = help: set PYO3_USE_ABI3_FORWARD_COMPATIBILITY=1 to suppress this check and build anyway using the stable ABI
```

### Additional context

I suspect this needs a package update to pull the correct version of pyO3. The current release is 0.27.1.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.48, NixOS, 25.11 (Xantusia), 25.11pre866707.e643668fd71b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.0-devpre20250928-f31e8e2
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: (snip)
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/ss81kkyv7nqiylwfya0d9lq8vsg3110y-lix-2.94.0-devpre20250928-f31e8e2/share`
 - channels(root): `""`
 - nixpkgs: `/nix/store/bq58vq5mcb420z7a34snpzd70zg9690k-source`

### Notify maintainers

@wd15 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/458629
