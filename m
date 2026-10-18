From: "dmfrpro" <dmfrpro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] spflashtool: init at x.2228
Date: Sun, 18 Oct 2026 02:27:26 +0000
Message-ID: <575466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575466
X-GitHub-Login: dmfrpro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Basically, those cringy r2 patches remove hardcoded colors to fix appearance on dark themes.

Additionally, SPFT5 has a patch which fixes BROM connection issues on linux kernel 6.1+ due to breaking change in tty subsystem - kernel propagates `-EOPNOTSUPP` which is not handled in SPFT - it throws error. No way, yet another broken userspace award.

Maybe theme-fixes is an overkill.

Alternative proposal for BROM connection patch is to hook ioctl via LD_PRELOAD and small shim:
```c
#define _GNU_SOURCE
#include <dlfcn.h>
#include <errno.h>
#include <stdarg.h>
#include <stddef.h>
#include <sys/ioctl.h>
#include <termios.h>

int
ioctl(int fd, unsigned long request, ...)
{
  static int (*real_ioctl)(int, unsigned long, ...) = NULL;
  va_list ap;
  void *arg;
  int rc, err;

  if (real_ioctl == NULL)
    real_ioctl = dlsym(RTLD_NEXT, "ioctl");

  va_start(ap, request);
  arg = va_arg(ap, void *);
  va_end(ap);

  rc = real_ioctl(fd, request, arg);
  err = errno;

  if (rc == -1 && err == EOPNOTSUPP &&
      (request == TIOCSBRK || request == TIOCCBRK))
    return 0;

  errno = err;
  return rc;
}
```
Which technically may preserve pre-BROM-flash guard checks and mask `EOPNOTSUPP` while current radare2 patch removes guard at all. However, `LD_PRELOAD` hooks may conflict with other `LD_PRELOAD` hooks added externally, like fakeroot and other similar tools.

Initially I proposed `.bspatch` versions but due to inability for others to review them properly I enabled my slop-machine and re-slopped to radare2 patches which are crazy

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/575466
base-commit: aa807708382a03588f0d3a1235f89a4caf4b84ba
