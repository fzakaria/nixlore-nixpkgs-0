From: "verement" <verement@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pkgsCross.musl64.openssl_4_1
Date: Thu, 26 Nov 2026 19:51:05 +0000
Message-ID: <593796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/593796
X-GitHub-Login: verement
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Steps to reproduce

`nix-build 'channel:nixos-26.05' -A pkgsCross.musl64.openssl_4_1`

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
structuredAttrs is enabled
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/901mz0kcgfxdrcy12g9sd68pzk87cd46-openssl-4.1.0.tar.gz
source root is openssl-4.1.0
separate-debug-info: recording checksum of source files for debug support...
setting SOURCE_DATE_EPOCH to timestamp 1792757804 of file "openssl-4.1.0/util/wrap.pl.in"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/sq4h6bqjx12v9whvm65pjss25hg1538q-nix-ssl-cert-file.patch
patching file crypto/x509/by_file.c
Hunk #1 succeeded at 55 with fuzz 1 (offset 1 line).
applying patch /nix/store/cklrwbwi889pp2fdsswdjvn12sdy5i5j-openssl-disable-kernel-detection.patch
patching file Configure
Hunk #1 succeeded at 1917 with fuzz 1 (offset 203 lines).
applying patch /nix/store/i58agvhx8bmdjlspgkk4m3ylh5348iim-use-etc-ssl-certs.patch
patching file include/internal/common.h
Hunk #1 succeeded at 85 (offset 2 lines).
patching script interpreter paths in Configure
Configure: interpreter directive changed from "#! /usr/bin/env perl" to "/nix/store/f41qarmcx7bdva55fg3b4mlwk93w12s4-perl-5.42.3/bin/perl"
substituteStream() in derivation openssl-x86_64-unknown-linux-musl-4.1.0: WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file 'config')
substituteStream() in derivation openssl-x86_64-unknown-linux-musl-4.1.0: WARNING: pattern /usr/bin/env doesn't match anything in file 'config'
substitute(): ERROR: file 'crypto/async/arch/async_posix.h' does not exist
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.57, NixOS, 26.05 (Yarara), 26.05.12297.cd4ea8d57de1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - channels(root): `"nixos-26.05"`
 - nixpkgs: `/nix/store/dbv56m0sg5yb26pakpwcqq7z33g0l831-nixos-26.05/nixos`


### Notify maintainers

@thillux @balsoft @andir @leona-ya @pyrox0

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/593796
