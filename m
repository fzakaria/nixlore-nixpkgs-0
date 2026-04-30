From: "rkjnsn" <rkjnsn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nbd (expired test certs on 25.11)
Date: Thu, 30 Apr 2026 20:32:15 +0000
Message-ID: <515167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/515167
X-GitHub-Login: rkjnsn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Steps to reproduce
```
# Dummy postPatch to force building from source.
nix-build -E '(import <nixpkgs> {}).nbd.overrideAttrs (prevAttr: { postPatch = (prevAttr.postPatch or "") + "\ntrue\n"; })'
```
### Can Hydra reproduce this build failure?

Hydra has not tried to build this package since the certificate expired. (Current unstable is using a build cached from April 7th.)

### Link to Hydra build job

https://hydra.nixos.org/job/nixos/release-25.11/nixpkgs.nbd.x86_64-linux
https://hydra.nixos.org/job/nixos/unstable/nixpkgs.nbd.x86_64-linux

### Relevant log output
```console
./handshake
** Message: 20:15:55.361: Handshake test completed. No errors encountered.
PASS: handshake
./tls
TLS handshake failed: Error in the certificate.

** (process:6039): WARNING **: 20:15:56.403: Could not open socket: Could not read size: Resource temporarily unavailable

** (process:6039): WARNING **: 20:15:56.404: Could not read size: Resource temporarily unavailable

** (process:6039): WARNING **: 20:15:56.404: Could not run test: Could not read size: Resource temporarily unavailable
FAIL: tls
./tlswrongcert
TLS handshake failed: An unexpected TLS packet was received.

** (process:6057): WARNING **: 20:15:57.447: Could not open socket: Could not read size: Connection reset by peer
** Message: 20:15:57.448: Test failed, as expected
PASS: tlswrongcert
./tlshuge
TLS handshake failed: Error in the certificate.

** (process:6074): WARNING **: 20:15:58.490: Could not open socket: Could not read size: Resource temporarily unavailable

** (process:6074): WARNING **: 20:15:58.492: Could not read size: Resource temporarily unavailable

** (process:6074): WARNING **: 20:15:58.492: Could not run test: Could not read size: Resource temporarily unavailable
FAIL: tlshuge
=====================================
2 of 18 tests failed
(1 test was not run)
Please report to nbd@other.debian.org
=====================================
make[4]: *** [Makefile:573: check-TESTS] Error 1
make[4]: Leaving directory '/build/nbd-3.25/tests/run'
make[3]: *** [Makefile:699: check-am] Error 2
make[3]: Leaving directory '/build/nbd-3.25/tests/run'
make[2]: *** [Makefile:370: check-recursive] Error 1
make[2]: Leaving directory '/build/nbd-3.25/tests'
make[1]: *** [Makefile:913: check-recursive] Error 1
make[1]: Leaving directory '/build/nbd-3.25'
make: *** [Makefile:1209: check] Error 2
```
### Additional context

The test certificates distributed with nbd-3.25 expired on Apr 17th. Upstream updated the certificates in https://github.com/NetworkBlockDevice/nbd/commit/58b356bd19e63e39aae9a5d24a66c3f42bd17180. This needs to be applied to ndb-3.25 (or the tests skipped).

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.66, NixOS, 25.11 (Xantusia), 25.11.4506.078d69f03934`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"home-manager-25.11.tar.gz, nixos-25.11"`
 - nixpkgs: `/nix/store/szmqghdws97jkwl4sszqwpfp03bcmya6-nixos-25.11/nixos`

### Notify maintainers

@NickCao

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
GitHub: https://github.com/NixOS/nixpkgs/issues/515167
