From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: elogind
Date: Fri, 10 Jul 2026 18:43:18 +0000
Message-ID: <540473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540473
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce
```
$ git checkout a10fa34e11b1d0aaf9a7bd7a0f9a56e2bff14d5e
$ git show
commit a10fa34e11b1d0aaf9a7bd7a0f9a56e2bff14d5e
Merge: 282bfac0eb7b 7c8da776237d
Author: Nick Cao <nickcao@nichi.co>
Date:   2026-07-10 18:07:42 +0000

    fluxcd-operator: 0.52.0 -> 0.54.0 (#539475)
$ nix-build -A elogind
```
### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/336888485

### Relevant log output
```console
error: builder for '/nix/store/lig9hmmqa69dv4l0pz7r8346j8ddd13h-elogind-255.5.drv' failed with exit code 1;
       last 30 log lines:
       > src/basic/errno-to-name.h:71:23: note: (near initialization for 'errno_names[74]')
       > src/basic/errno-to-name.h:114:26: error: initialized field overwritten [-Werror=override-init]
       >   114 |         [EFSCORRUPTED] = "EFSCORRUPTED",
       >       |                          ^~~~~~~~~~~~~~
       > src/basic/errno-to-name.h:114:26: note: (near initialization for 'errno_names[117]')
       > cc1: some warnings being treated as errors
       > [96/548] Compiling C object src/libelogind/libelogind_static.a.p/sd-login_sd-login.c.o
       > [97/548] Compiling C object src/basic/libbasic.a.p/env-util.c.o
       > [98/548] Compiling C object src/basic/libbasic.a.p/conf-files.c.o
       > [99/548] Compiling C object src/basic/libbasic.a.p/capability-util.c.o
       > [100/548] Compiling C object src/basic/libbasic.a.p/dirent-util.c.o
       > [101/548] Compiling C object src/basic/libbasic.a.p/chattr-util.c.o
       > [102/548] Compiling C object src/libelogind/libelogind_static.a.p/sd-bus_bus-socket.c.o
       > [103/548] Compiling C object src/basic/libbasic.a.p/devnum-util.c.o
       > [104/548] Compiling C object src/basic/libbasic.a.p/filesystems.c.o
       > [105/548] Compiling C object src/basic/libbasic.a.p/efivars.c.o
       > [106/548] Compiling C object src/basic/libbasic.a.p/format-util.c.o
       > [107/548] Compiling C object src/basic/libbasic.a.p/extract-word.c.o
       > [108/548] Compiling C object src/basic/libbasic.a.p/env-file.c.o
       > [109/548] Compiling C object src/basic/libbasic.a.p/escape.c.o
       > [110/548] Compiling C object src/basic/libbasic.a.p/fd-util.c.o
       > [111/548] Compiling C object src/basic/libbasic.a.p/chase.c.o
       > [112/548] Compiling C object src/basic/libbasic.a.p/cgroup-util.c.o
       > [113/548] Compiling C object src/libelogind/libelogind_static.a.p/sd-device_sd-device.c.o
       > [114/548] Compiling C object src/libelogind/libelogind_static.a.p/sd-bus_bus-objects.c.o
       > [115/548] Compiling C object src/basic/libbasic.a.p/fileio.c.o
       > [116/548] Compiling C object src/libelogind/libelogind_static.a.p/sd-bus_bus-message.c.o
       > [117/548] Compiling C object src/libelogind/libelogind_static.a.p/sd-bus_sd-bus.c.o
       > [118/548] Compiling C object src/libelogind/libelogind_static.a.p/sd-event_sd-event.c.o
       > ninja: build stopped: subcommand failed.
       For full logs, run:
           nix log /nix/store/lig9hmmqa69dv4l0pz7r8346j8ddd13h-elogind-255.5.drv
```
### Additional context

_No response_

### System metadata
```
$ NIX_PATH=nixpkgs=. nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.3, NixOS, 26.11 (Zokor), 26.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.2
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/colin/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/etc/profiles/per-user/colin/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/rgipslgkrkwc7qkkdygcya7vbvrz6jd6-lix-2.95.2/share`
 - nixpkgs: `/home/colin/ref/repos/NixOS/nixpkgs/master`
```
### Notify maintainers

@nh2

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
GitHub: https://github.com/NixOS/nixpkgs/issues/540473
