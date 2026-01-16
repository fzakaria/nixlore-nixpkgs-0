From: "adamcik" <adamcik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: groff (musl)
Date: Fri, 16 Jan 2026 18:30:27 +0000
Message-ID: <480776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480776
X-GitHub-Login: adamcik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

`nix build --impure --expr 'with import <nixpkgs> {}; pkgsMusl.groff'`

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
error: Cannot build '/nix/store/7c0nh8yy0chxnm8lfx28v87msfm6ly6m-groff-1.23.0.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/18laqlsapjvd81qzx9izj6f8lnxgbq9r-groff-1.23.0-info
         /nix/store/8kgglc1kzpskaz8g79mi7qzaniggfnns-groff-1.23.0-man
         /nix/store/ispcrkkii2jv3dlzwq78yz267zbzrr5w-groff-1.23.0-perl
         /nix/store/kh6agl5n7cs3n48wbh4ng05hy1w0c5br-groff-1.23.0-doc
         /nix/store/lq4d1i7zhjp0blpwhrybac6rav4qm8q2-groff-1.23.0
       Last 25 log lines:
       >   CC       src/libs/libgroff/libgroff_a-iftoa.o
       > src/libs/libgroff/getopt.c:125:14: error: conflicting types for ‘getenv’; have ‘char *(void)’
       >   125 | extern char *getenv ();
       >       |              ^~~~~~
       > In file included from /nix/store/vrk5547xdddfwylz394jdzbyz45y3id7-fortify-headers-1.1alpine3/include/stdlib.h:23,
       >                  from ./lib/stdlib.h:36,
       >                  from ./src/include/getopt.h:34,
       >                  from src/libs/libgroff/getopt.c:77:
       > /nix/store/nw1i234qfqfg16xvpbn73k6q3f6638sg-musl-1.2.5-dev/include/stdlib.h:53:7: note: previous declaration of ‘getenv’ with type ‘char *(const char *)’
       >    53 | char *getenv (const char *);
       >       |       ^~~~~~
       > src/libs/libgroff/getopt.c: In function ‘_getopt_initialize’:
       > src/libs/libgroff/getopt.c:264:47: error: too many arguments to function ‘getenv’; expected 0, have 1
       >   264 |   d->__posixly_correct = posixly_correct || !!getenv ("POSIXLY_CORRECT");
       >       |                                               ^~~~~~  ~~~~~~~~~~~~~~~~~
       > src/libs/libgroff/getopt.c:125:14: note: declared here
       >   125 | extern char *getenv ();
       >       |              ^~~~~~
       >   CXX      src/libs/libgroff/libgroff_a-invalid.o
       >   CC       src/libs/libgroff/libgroff_a-itoa.o
       >   CXX      src/libs/libgroff/libgroff_a-lf.o
       > make[1]: *** [Makefile:7905: src/libs/libgroff/libgroff_a-getopt.o] Error 1
       > make[1]: *** Waiting for unfinished jobs....
       > make[1]: Leaving directory '/build/groff-1.23.0'
       > make: *** [Makefile:6183: all] Error 2
       For full logs, run:
         nix log /nix/store/7c0nh8yy0chxnm8lfx28v87msfm6ly6m-groff-1.23.0.drv
```
### Additional context

https://bugs.gentoo.org/945918 has a patch, but a newer/next groff might fix this. They linked to https://git.alpinelinux.org/aports/plain/main/groff/getopt-gcc15.patch which seems to do the trick with an overlay.

I tried searching for this in hydra, but I don't think groff is built for musl, at least not anywhere I can find it.

### System metadata

  /nix/store/gjikaah2apy6s1h03jcyw2fqd11j0nw1-nix-info
copying path '/nix/store/gjikaah2apy6s1h03jcyw2fqd11j0nw1-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.63+deb13-amd64, Debian GNU/Linux, 13 (trixie), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Determinate Nix 3.11.2) 2.31.1`
 - nixpkgs: `/nix/store/rcmh3pyadyy2rrv2xalgw9pcbfnw06j7-source`

### Notify maintainers

@pSub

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
GitHub: https://github.com/NixOS/nixpkgs/issues/480776
