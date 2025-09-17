From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: llvmPackages.compiler-rt-libc cross to ppc64-musl
Date: Wed, 17 Sep 2025 12:37:08 +0000
Message-ID: <443728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/443728
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

`nix-build '<nixpkgs>' -A llvmPackages.compiler-rt-libc --arg crossSystem '(import <nixpkgs/lib>).systems.examples.ppc64-musl'`

Same issue with `llvmPackages_git`, so no patch to backport for this yet.

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
[10/163] Building C object lib/builtins/CMakeFiles/clang_rt.builtins-powerpc64.dir/ppc/fixunstfti.c.o
FAILED: [code=1] lib/builtins/CMakeFiles/clang_rt.builtins-powerpc64.dir/ppc/fixunstfti.c.o 
/nix/store/is7m521kwczmr6ji3fi75qw7pl6qdz7h-powerpc64-unknown-linux-musl-gcc-wrapper-14.3.0/bin/powerpc64-unknown-linux-musl-gcc -DVISIBILITY_HIDDEN -I/build/compiler-rt-src-22.0.0-unstable-2025-09-07/compiler-rt/lib/builtins/../../../third-party/siphash/include -Wall -Wno>
cc1: warning: command-line option '-nostdinc++' is valid for C++/ObjC++ but not for C
/build/compiler-rt-src-22.0.0-unstable-2025-09-07/compiler-rt/lib/builtins/ppc/fixunstfti.c: In function '__fixunstfti':
/build/compiler-rt-src-22.0.0-unstable-2025-09-07/compiler-rt/lib/builtins/ppc/fixunstfti.c:47:57: error: 'ldUnion.ull[1]' may be used uninitialized [-Werror=maybe-uninitialized]
   47 |   loExponent = ((ldUnion.ull[1] & 0x7FFFFFFFFFFFFFFFll) >> 52) - BIAS;
      |                ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~
/build/compiler-rt-src-22.0.0-unstable-2025-09-07/compiler-rt/lib/builtins/ppc/fixunstfti.c:34:5: note: 'ldUnion.ull[1]' was declared here
   34 |   } ldUnion;
      |     ^~~~~~~
cc1: some warnings being treated as errors
```
### Additional context

Checking this for #443234.

Using the `ppc64-elfv1` example passes, code in question hasn't been touched upstream in afew years. Maybe something that musl is doing differently here w/r/t IBM long double shenanigans.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.7, NixOS, 25.11 (Xantusia), 25.11pre861038.c23193b943c6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.0-dev
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/puna/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/puna/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/puna/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/puna/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/store/6hbhsylkvc45vpc20f8nbi0p0zvldh32-gnome-settings-daemon-48.1/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/lylq8nq50prigdjii08mpc49hzyd3nkr-lix-2.94.0-pre-20250807_8bbd5e1d0df9/share`
 - channels(bt1cn): `"unstable"`
 - channels(root): `"nixos, nixos-25.05-25.05, unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers

@dtzWill @emilazy @Ericson2314 @lovek323 @alyssais @RossComputerGuy @rrbutani @sternenseemann

(I'm putting this on my own TODO list as well, mainly opening this for tracking/referencing purposes)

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
GitHub: https://github.com/NixOS/nixpkgs/issues/443728
