From: "zwang20" <zwang20@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: `bmake`
Date: Tue, 09 Jun 2026 08:22:23 +0000
Message-ID: <529822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/529822
X-GitHub-Login: zwang20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

Build `bmake` for `armv7l` or `armv6l` on an `x86_64` host using `binfmt` fails
```bash
nix build --rebuild nixpkgs#legacyPackages.armv7l-linux.bmake
```
Building for `armv7l` or  `armv6l` on `aarch64` works

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: Cannot build '/nix/store/b5q9qy0j0r95qw092k01jhyg7k2frnqp-bmake-20260313.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/fhml1kqpc2yv7igmggz5jjyw8z3nysq7-bmake-20260313
         /nix/store/qzv6sr9c9zqfyfsswcyip6yx8n4x4xs6-bmake-20260313-man
       Last 25 log lines:
       > gcc -c -g -O2 -I. -I/build/bmake -DHAVE_CONFIG_H -DMAKE_NATIVE -DUSE_META -DBMAKE_PATH_MAX=1024 -o dir.o /build/bmake/dir.c
       > gcc -c -g -O2 -I. -I/build/bmake -DHAVE_CONFIG_H -DMAKE_NATIVE -DUSE_META -DBMAKE_PATH_MAX=1024 -o for.o /build/bmake/for.c
       > gcc -c -g -O2 -I. -I/build/bmake -DHAVE_CONFIG_H -DMAKE_NATIVE -DUSE_META -DBMAKE_PATH_MAX=1024 -o hash.o /build/bmake/hash.c
       > gcc -c -g -O2 -I. -I/build/bmake -DHAVE_CONFIG_H -DMAKE_NATIVE -DUSE_META -DBMAKE_PATH_MAX=1024 -o lst.o /build/bmake/lst.c
       > gcc -c -g -O2 -I. -I/build/bmake -DHAVE_CONFIG_H -DMAKE_NATIVE -DUSE_META -DBMAKE_PATH_MAX=1024 -o make.o /build/bmake/make.c
       > gcc -c -g -O2 -I. -I/build/bmake -DHAVE_CONFIG_H -DMAKE_NATIVE -DUSE_META -DBMAKE_PATH_MAX=1024 -o make_malloc.o /build/bmake/make_malloc.c
       > gcc -c -g -O2 -I. -I/build/bmake -DHAVE_CONFIG_H -DMAKE_NATIVE -DUSE_META -DBMAKE_PATH_MAX=1024 -o metachar.o /build/bmake/metachar.c
       > gcc -c -g -O2 -I. -I/build/bmake -DHAVE_CONFIG_H -DMAKE_NATIVE -DUSE_META -DBMAKE_PATH_MAX=1024 -o parse.o /build/bmake/parse.c
       > gcc -c -g -O2 -I. -I/build/bmake -DHAVE_CONFIG_H -DMAKE_NATIVE -DUSE_META -DBMAKE_PATH_MAX=1024 -o sigcompat.o /build/bmake/sigcompat.c
       > gcc -c -g -O2 -I. -I/build/bmake -DHAVE_CONFIG_H -DMAKE_NATIVE -DUSE_META -DBMAKE_PATH_MAX=1024 -o str.o /build/bmake/str.c
       > gcc -c -g -O2 -I. -I/build/bmake -DHAVE_CONFIG_H -DMAKE_NATIVE -DUSE_META -DBMAKE_PATH_MAX=1024 -o suff.o /build/bmake/suff.c
       > gcc -c -g -O2 -I. -I/build/bmake -DHAVE_CONFIG_H -DMAKE_NATIVE -DUSE_META -DBMAKE_PATH_MAX=1024 -o targ.o /build/bmake/targ.c
       > gcc -c -g -O2 -I. -I/build/bmake -DHAVE_CONFIG_H -DMAKE_NATIVE -DUSE_META -DBMAKE_PATH_MAX=1024 -o trace.o /build/bmake/trace.c
       > gcc -c -g -O2 -I. -I/build/bmake -DHAVE_CONFIG_H -DMAKE_NATIVE -DUSE_META -DBMAKE_PATH_MAX=1024 -o var.o /build/bmake/var.c
       > gcc -c -g -O2 -I. -I/build/bmake -DHAVE_CONFIG_H -DMAKE_NATIVE -DUSE_META -DBMAKE_PATH_MAX=1024 -o util.o /build/bmake/util.c
       > gcc -c -g -O2 -I. -I/build/bmake -DHAVE_CONFIG_H -DMAKE_NATIVE -DUSE_META -DBMAKE_PATH_MAX=1024 -o stresep.o /build/bmake/stresep.c
       > gcc -c -g -O2 -I. -I/build/bmake -DHAVE_CONFIG_H -DMAKE_NATIVE -DUSE_META -DBMAKE_PATH_MAX=1024 -o meta.o /build/bmake/meta.c
       > gcc -c -g -O2 -I. -I/build/bmake -DHAVE_CONFIG_H -DMAKE_NATIVE -DUSE_META -DBMAKE_PATH_MAX=1024 -o job.o /build/bmake/job.c
       > gcc -o bmake main.o job.o meta.o arch.o buf.o compat.o cond.o dir.o for.o hash.o lst.o make.o make_malloc.o metachar.o parse.o sigcompat.o str.o suff.o targ.o trace.o var.o util.o stresep.o
       > buildPhase completed in 3 minutes 0 seconds
       > Running phase: checkPhase
       > NOTE: default prefix=
       > bmake: bmake: no system rules (sys.mk).
       >
       > bmake: stopped making "test" in /build/bmake
       For full logs, run:
         nix log /nix/store/b5q9qy0j0r95qw092k01jhyg7k2frnqp-bmake-20260313.drv
```

### Additional context

[nix log](https://github.com/user-attachments/files/28745764/log.txt)

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.11, NixOS, 26.11 (Zokor), 26.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/2n2axrr9js5xfkwdgj5nijnhwxhjcbnh-nixos-25.11/nixos`
```

### Notify maintainers


@thoughtpolice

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
GitHub: https://github.com/NixOS/nixpkgs/issues/529822
