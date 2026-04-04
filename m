From: "giggio" <giggio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: dvdstyler
Date: Sat, 04 Apr 2026 22:08:09 +0000
Message-ID: <506767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/506767
X-GitHub-Login: giggio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

Fails with:

```
nix-shell -p dvdstyler
```

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

https://hydra.nixos.org/build/325287551

### Relevant log output

```console
/nix/store/j8irrc0mpx029dw0rmadsjylg7h31ync-glibc-2.42-51-dev/include/bits/getopt_core.h:91:12: error: conflicting types for 'getopt'; have 'int(int,  char * const*, const char *)'
   91 | extern int getopt (int ___argc, char *const *___argv, const char *__shortopts)
      |            ^~~~~~
In file included from options.c:29:
../../src/common/getopt.h:136:12: note: previous declaration of 'getopt' with type 'int(void)'
  136 | extern int getopt ();
      |            ^~~~~~
make[3]: *** [Makefile:502: options.o] Error 1
make[3]: Leaving directory '/build/hg-archive/src/fb'
make[2]: *** [Makefile:431: all-recursive] Error 1
make[2]: Leaving directory '/build/hg-archive/src'
make[1]: *** [Makefile:502: all-recursive] Error 1
make[1]: Leaving directory '/build/hg-archive'
make: *** [Makefile:443: all] Error 2
error: Cannot build '/nix/store/87vggil7aiafc1w0zgvp6ca6261ng1aw-xine-ui-0.99.14-unstable-2024-08-26.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/1x9rn6j7d06qpnbhniv8m0906z1j64di-xine-ui-0.99.14-unstable-2024-08-26
         /nix/store/4mqgp9i93ypdnnwirwqrr4fvnkribgi6-xine-ui-0.99.14-unstable-2024-08-26-lib
         /nix/store/d8g57l5dpbp1f3s6n7lbpadp4k8y49ll-xine-ui-0.99.14-unstable-2024-08-26-man
         /nix/store/xzrz4pp3j90fmc2qjrz1668ykgk4csl2-xine-ui-0.99.14-unstable-2024-08-26-dev
       Last 25 log lines:
       > make[3]: Leaving directory '/build/hg-archive/src/dfb'
       > Making all in fb
       > make[3]: Entering directory '/build/hg-archive/src/fb'
       >   CC       main.o
       >   CC       actions.o
       >   CC       keys.o
       >   CC       options.o
       > In file included from /nix/store/j8irrc0mpx029dw0rmadsjylg7h31ync-glibc-2.42-51-dev/include/bits/getopt_posix.h:27,
       >                  from /nix/store/j8irrc0mpx029dw0rmadsjylg7h31ync-glibc-2.42-51-dev/include/unistd.h:903,
       >                  from main.h:28,
       >                  from options.c:34:
       > /nix/store/j8irrc0mpx029dw0rmadsjylg7h31ync-glibc-2.42-51-dev/include/bits/getopt_core.h:91:12: error: conflicting types for 'getopt'; have 'int(int,  char * const*, const char *)'
       >    91 | extern int getopt (int ___argc, char *const *___argv, const char *__shortopts)
       >       |            ^~~~~~
       > In file included from options.c:29:
       > ../../src/common/getopt.h:136:12: note: previous declaration of 'getopt' with type 'int(void)'
       >   136 | extern int getopt ();
       >       |            ^~~~~~
       > make[3]: *** [Makefile:502: options.o] Error 1
       > make[3]: Leaving directory '/build/hg-archive/src/fb'
       > make[2]: *** [Makefile:431: all-recursive] Error 1
       > make[2]: Leaving directory '/build/hg-archive/src'
       > make[1]: *** [Makefile:502: all-recursive] Error 1
       > make[1]: Leaving directory '/build/hg-archive'
       > make: *** [Makefile:443: all] Error 2
       For full logs, run:
         nix log /nix/store/87vggil7aiafc1w0zgvp6ca6261ng1aw-xine-ui-0.99.14-unstable-2024-08-26.drv
error: Cannot build '/nix/store/3h2ijz8k5pdsd7va54c4bprb2201j4h6-dvdstyler-3.3b4.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/7wk8qgrgfwd9ypi93n5hl6cy058fkd6a-dvdstyler-3.3b4
```

### Additional context

I'm running Nix standalone with home manager on Ubuntu 24.04.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.0-107-generic, Ubuntu, 24.04.4 LTS (Noble Numbat), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/jm5bicvgh8xvmr3lp1avkgkw7168vsmc-nixpkgs/nixpkgs`

### Notify maintainers

There are no maintainers in this package.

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
GitHub: https://github.com/NixOS/nixpkgs/issues/506767
