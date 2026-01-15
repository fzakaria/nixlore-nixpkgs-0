From: "NyanCatTW1" <NyanCatTW1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: thc-secure-delete
Date: Thu, 15 Jan 2026 04:05:17 +0000
Message-ID: <480247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480247
X-GitHub-Login: NyanCatTW1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

Add thc-secure-delete and rebuild

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/318199787

### Relevant log output

```console
error: Cannot build '/nix/store/77a965iyqb6z7y01dpcn6xx4ry7j0bh0-thc-secure-delete-3.1.1.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/jizhapfyxhd03sklg7gxwhybnxx327r0-thc-secure-delete-3.1.1
       Last 25 log lines:
       >       |                     void (*)(void)
       > /nix/store/dj43clc5ff7jjnfmhbaj6q4q0h8kpfpm-glibc-2.40-66-dev/include/signal.h:88:57: note: expected '__sighandler_t' {aka 'void (*)(int)'} but argument is of type 'void (*)(void)'
       >    88 | extern __sighandler_t signal (int __sig, __sighandler_t __handler)
       >       |                                          ~~~~~~~~~~~~~~~^~~~~~~~~
       > sswap.c:66:6: note: 'cleanup' declared here
       >    66 | void cleanup() {
       >       |      ^~~~~~~
       > /nix/store/dj43clc5ff7jjnfmhbaj6q4q0h8kpfpm-glibc-2.40-66-dev/include/signal.h:72:16: note: '__sighandler_t' declared here
       >    72 | typedef void (*__sighandler_t) (int);
       >       |                ^~~~~~~~~~~~~~
       > sswap.c:120:20: error: passing argument 2 of 'signal' from incompatible pointer type [-Wincompatible-pointer-types]
       >   120 |     signal(SIGHUP, cleanup);
       >       |                    ^~~~~~~
       >       |                    |
       >       |                    void (*)(void)
       > /nix/store/dj43clc5ff7jjnfmhbaj6q4q0h8kpfpm-glibc-2.40-66-dev/include/signal.h:88:57: note: expected '__sighandler_t' {aka 'void (*)(int)'} but argument is of type 'void (*)(void)'
       >    88 | extern __sighandler_t signal (int __sig, __sighandler_t __handler)
       >       |                                          ~~~~~~~~~~~~~~~^~~~~~~~~
       > sswap.c:66:6: note: 'cleanup' declared here
       >    66 | void cleanup() {
       >       |      ^~~~~~~
       > /nix/store/dj43clc5ff7jjnfmhbaj6q4q0h8kpfpm-glibc-2.40-66-dev/include/signal.h:72:16: note: '__sighandler_t' declared here
       >    72 | typedef void (*__sighandler_t) (int);
       >       |                ^~~~~~~~~~~~~~
       > make: *** [Makefile:31: sswap] Error 1
       For full logs, run:
         nix log /nix/store/77a965iyqb6z7y01dpcn6xx4ry7j0bh0-thc-secure-delete-3.1.1.drv
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.2-zen2, NixOS, 26.05 (Yarara), 26.05.20251228.c0b0e0f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/xzl5dhddgjxp2p18h5qpkhvlkp8128j1-source`

### Notify maintainers

@Tochiaha 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/480247
