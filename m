From: "Lite5h4dow" <Lite5h4dow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nvidia-open: build failure - linux/of_gpio.h: no such file or directory (x86-linux)
Date: Wed, 17 Jun 2026 14:53:48 +0000
Message-ID: <532695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/532695
X-GitHub-Login: Lite5h4dow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

error during build:
```
┃ error: Cannot build '/nix/store/yc00gx9wvhqv9gj167bv82lbi5mpycwk-linux-7.1-modules.drv'.
┃        Reason: 1 dependency failed.
┃        Output paths:
┃          /nix/store/sdd8q8f570k49ljirdq8dkmy0b1i9lbc-linux-7.1-modules
┃ error: Cannot build '/nix/store/7955aksink6ppkp73skcdfcimw2lq4y0-nvidia-open-595.45.04-7.1.drv'.
┃        Reason: builder failed with exit code 2.
┃        Output paths:
┃          /nix/store/gd87sdspww014znnjzdvx6pnpbdhbmhs-nvidia-open-595.45.04-7.1
┃        Last 25 log lines:
┃        >  1730 | #include <linux/of_gpio.h>
┃        >       |          ^~~~~~~~~~~~~~~~~
┃        > compilation terminated.
┃        > make[5]: *** [/nix/store/v9pv0zhn07dhd179wxx3vcj1h11jp5i0-linux-7.1-dev/lib/modules/7.1.0/source/scripts/Makefile.build:289: nvidia/nv-acpi.o] Error 1
┃        > make[5]: *** [/nix/store/v9pv0zhn07dhd179wxx3vcj1h11jp5i0-linux-7.1-dev/lib/modules/7.1.0/source/scripts/Makefile.build:289: nvidia/nv-platform.o] Error 1
┃        > In file included from nvidia/nv-dma.c:27:
┃        > ././common/inc/nv-linux.h:1730:10: fatal error: linux/of_gpio.h: No such file or directory
┃        >  1730 | #include <linux/of_gpio.h>
┃        >       |          ^~~~~~~~~~~~~~~~~
┃        > compilation terminated.
┃        > In file included from nvidia/nv-i2c.c:29:
┃        > ././common/inc/nv-linux.h:1730:10: fatal error: linux/of_gpio.h: No such file or directory
┃        >  1730 | #include <linux/of_gpio.h>
┃        >       |          ^~~~~~~~~~~~~~~~~
┃        > compilation terminated.
┃        > make[5]: *** [/nix/store/v9pv0zhn07dhd179wxx3vcj1h11jp5i0-linux-7.1-dev/lib/modules/7.1.0/source/scripts/Makefile.build:289: nvidia/nv-i2c.o] Error 1
┃        > make[5]: *** [/nix/store/v9pv0zhn07dhd179wxx3vcj1h11jp5i0-linux-7.1-dev/lib/modules/7.1.0/source/scripts/Makefile.build:289: nvidia/nv-dma.o] Error 1
┃        > make[4]: *** [/nix/store/v9pv0zhn07dhd179wxx3vcj1h11jp5i0-linux-7.1-dev/lib/modules/7.1.0/source/Makefile:2144: .] Error 2
┃        > make[3]: *** [/nix/store/v9pv0zhn07dhd179wxx3vcj1h11jp5i0-linux-7.1-dev/lib/modules/7.1.0/source/Makefile:248: __sub-make] Error 2
┃        > make[3]: Leaving directory '/build/source/kernel-open'
┃        > make[2]: *** [Makefile:248: __sub-make] Error 2
┃        > make[2]: Leaving directory '/nix/store/v9pv0zhn07dhd179wxx3vcj1h11jp5i0-linux-7.1-dev/lib/modules/7.1.0/source'
┃        > make[1]: *** [Makefile:138: modules] Error 2
┃        > make[1]: Leaving directory '/build/source/kernel-open'
┃        > make: *** [Makefile:59: modules] Error 2
┃        For full logs, run:
```
### Steps to reproduce

enable nvidia, and enable nvidia.open. set nvidia kernel package to unstable nvidia_stable

### Expected behaviour

nvidia kernel package builds and installs

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.11, NixOS, 26.05 (Yarara), 26.05.20260608.bd0ff2d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/vlq3lnsh2xij0d9blab16pq0sr09z4nl-source`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/532695
