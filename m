From: "edgar-vincent" <edgar-vincent@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: shntool
Date: Fri, 02 Jan 2026 00:09:02 +0000
Message-ID: <476079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476079
X-GitHub-Login: edgar-vincent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

nix-build -A shntool

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/318189779

### Relevant log output

```console
make[1]: Entering directory '/build/source/src'
gcc -DHAVE_CONFIG_H -I. -I../include  -I../include  -I../include -g -O2 -c core_convert.c
In file included from ../include/format-types.h:27,
                 from ../include/format.h:26,
                 from ../include/shntool.h:30,
                 from core_convert.c:19:
../include/module-types.h:48:13: error: 'bool' cannot be defined via 'typedef'
   48 | typedef int bool;
      |             ^~~~
../include/module-types.h:48:13: note: 'bool' is a keyword with '-std=c23' onwards
../include/module-types.h:48:1: warning: useless type name in empty declaration
   48 | typedef int bool;
      | ^~~~~~~
make[1]: *** [Makefile:311: core_convert.o] Error 1
make[1]: Leaving directory '/build/source/src'
make: *** [Makefile:249: all-recursive] Error 1
error: build of '/nix/store/izr4hw4c0n5czi4virn2gm6alwqx4cp7-shntool-3.0.10+git20130108.4ca41f4-1.drv' on 'ssh-ng://remotebuild@adynamia' failed: Cannot build '/nix/store/izr4hw4c0n5czi4virn2gm6alwqx4cp7-shntool-3.0.10+git20130108.4ca41f4-1.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/p45252zk3zxy7xfxlvizm0apcqy24frv-shntool-3.0.10+git20130108.4ca41f4-1
       Last 25 log lines:
       > install :  /nix/store/p45252zk3zxy7xfxlvizm0apcqy24frv-shntool-3.0.10+git20130108.4ca41f4-1/bin
       >
       > Running phase: buildPhase
       > build flags: SHELL=/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash
       > Making all in man
       > make[1]: Entering directory '/build/source/man'
       > make[1]: Nothing to be done for 'all'.
       > make[1]: Leaving directory '/build/source/man'
       > Making all in src
       > make[1]: Entering directory '/build/source/src'
       > gcc -DHAVE_CONFIG_H -I. -I../include  -I../include  -I../include -g -O2 -c core_convert.c
       > In file included from ../include/format-types.h:27,
       >                  from ../include/format.h:26,
       >                  from ../include/shntool.h:30,
       >                  from core_convert.c:19:
       > ../include/module-types.h:48:13: error: 'bool' cannot be defined via 'typedef'
       >    48 | typedef int bool;
       >       |             ^~~~
       > ../include/module-types.h:48:13: note: 'bool' is a keyword with '-std=c23' onwards
       > ../include/module-types.h:48:1: warning: useless type name in empty declaration
       >    48 | typedef int bool;
       >       | ^~~~~~~
       > make[1]: *** [Makefile:311: core_convert.o] Error 1
       > make[1]: Leaving directory '/build/source/src'
       > make: *** [Makefile:249: all-recursive] Error 1
       For full logs, run:
         nix log /nix/store/izr4hw4c0n5czi4virn2gm6alwqx4cp7-shntool-3.0.10+git20130108.4ca41f4-1.drv
error: Cannot build '/nix/store/izr4hw4c0n5czi4virn2gm6alwqx4cp7-shntool-3.0.10+git20130108.4ca41f4-1.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/p45252zk3zxy7xfxlvizm0apcqy24frv-shntool-3.0.10+git20130108.4ca41f4-1
```

### Additional context

Related to https://github.com/NixOS/nixpkgs/issues/475479

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.63, NixOS, 26.05 (Yarara), 26.05.20251228.c0b0e0f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+1`
 - nixpkgs: `/nix/store/xzl5dhddgjxp2p18h5qpkhvlkp8128j1-source`

### Notify maintainers

@jcumming 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/476079
