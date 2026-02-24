From: "jackwilsdon" <jackwilsdon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: gnutls (cross compiled to aarch64 from x86_64)
Date: Tue, 24 Feb 2026 02:19:58 +0000
Message-ID: <493526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493526
X-GitHub-Login: jackwilsdon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

```shell
nix build github:NixOS/nixpkgs/956dc0b2160a9d7cd8ce418ad42cab517f62bdd8#pkgsCross.aarch64-multiplatform.gnutls
```

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
make[3]: Entering directory '/build/gnutls-3.8.12/doc'
make  errcodes printlist alert-printlist
make[4]: Entering directory '/build/gnutls-3.8.12/doc'
  CC       errcodes.o
  CC       common.o
  CC       printlist.o
  CC       alert-printlist.o
  CCLD     alert-printlist
  CCLD     errcodes
  CCLD     printlist
make[4]: Leaving directory '/build/gnutls-3.8.12/doc'
./errcodes > error_codes.texi-tmp
./errcodes: line 117: /build/gnutls-3.8.12/doc/.libs/lt-errcodes: cannot execute binary file: Exec format error
make[3]: *** [Makefile:6310: stamp_error_codes] Error 126
make[3]: Leaving directory '/build/gnutls-3.8.12/doc'
make[2]: *** [Makefile:5662: all-recursive] Error 1
make[2]: Leaving directory '/build/gnutls-3.8.12/doc'
make[1]: *** [Makefile:2933: all-recursive] Error 1
make[1]: Leaving directory '/build/gnutls-3.8.12'
make: *** [Makefile:2858: all] Error 2
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.9, NixOS, 26.05 (Yarara), 26.05.20260208.5a7f318`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/lmrm4cl4yiai1gzsigxb7nw51r1843w4-source`

### Notify maintainers

@vcunat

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
GitHub: https://github.com/NixOS/nixpkgs/issues/493526
