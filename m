From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ezquake
Date: Tue, 24 Mar 2026 21:23:03 +0000
Message-ID: <503161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/503161
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

try building `ezquake` on some decently new commit of nixpkgs, for me it's 6c9a78c09ff4d6c21d0319114873508a6ec01655

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/324465270

### Relevant log output

```console
[ 29%] Building C object CMakeFiles/ezquake.dir/src/linux_signals.c.o
In file included from /build/source/src/common.h:43,
                 from /build/source/src/quakedef.h:28,
                 from /build/source/src/sys_posix.c:48:
/build/source/src/fs.h:26:10: fatal error: unzip.h: No such file or directory
   26 | #include "unzip.h"
      |          ^~~~~~~~~
compilation terminated.
make[2]: *** [CMakeFiles/ezquake.dir/build.make:79: CMakeFiles/ezquake.dir/src/sys_posix.c.o] Error 1
make[2]: *** Waiting for unfinished jobs....
In file included from /build/source/src/common.h:43,
                 from /build/source/src/quakedef.h:28,
                 from /build/source/src/linux_signals.c:27:
/build/source/src/fs.h:26:10: fatal error: unzip.h: No such file or directory
   26 | #include "unzip.h"
      |          ^~~~~~~~~
compilation terminated.
make[2]: *** [CMakeFiles/ezquake.dir/build.make:107: CMakeFiles/ezquake.dir/src/linux_signals.c.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:230: CMakeFiles/ezquake.dir/all] Error 2
make: *** [Makefile:91: all] Error 2
```

### Additional context

`unzip.h` comes from the package `minizip` which is already in the `buildInputs` of `ezquake`

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.13-xanmod1, NixOS, 26.05 (Yarara), 26.05.20260321.6c9a78c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.2`
 - channels(root): `""`
 - nixpkgs: `/nix/store/d6yfpava24jbcklgzr2jizb0fgik5avm-source`

### Notify maintainers

@edwtjo 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/503161
