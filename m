From: "mnixry" <mnixry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: evdi
Date: Thu, 04 Dec 2025 09:16:33 +0000
Message-ID: <467780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467780
X-GitHub-Login: mnixry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

```
nix shell "nixpkgs#linuxPackages_testing.evdi"
```

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
evdi_gem.c: In function 'evdi_gem_mmap':
evdi_gem.c:405:24: error: 'struct drm_device' has no member named 'struct_mutex'
  405 |         mutex_lock(&dev->struct_mutex);
      |                        ^~
evdi_gem.c:433:26: error: 'struct drm_device' has no member named 'struct_mutex'
  433 |         mutex_unlock(&dev->struct_mutex);
      |                          ^~
make[5]: *** [/nix/store/pyix2bwixdp8yw4qlhqv5xsxygyf6nhy-linux-6.18-dev/lib/modules/6.18.0/source/scripts/Makefile.build:287: evdi_gem.o] Error 1
/nix/store/pyix2bwixdp8yw4qlhqv5xsxygyf6nhy-linux-6.18-dev/lib/modules/6.18.0/source/include/linux/tty_port.h: In function 'class_tty_port_tty_destructor':
/nix/store/pyix2bwixdp8yw4qlhqv5xsxygyf6nhy-linux-6.18-dev/lib/modules/6.18.0/source/include/linux/cleanup.h:346:36: warning: comparison of integer expressions of different si>
  346 |                 unlikely((_rc - 1) >= -MAX_ERRNO - 1);             \
      |                                    ^~
/nix/store/pyix2bwixdp8yw4qlhqv5xsxygyf6nhy-linux-6.18-dev/lib/modules/6.18.0/source/include/linux/compiler.h:77:45: note: in definition of macro 'unlikely'
   77 | # define unlikely(x)    __builtin_expect(!!(x), 0)
      |                                             ^
/nix/store/pyix2bwixdp8yw4qlhqv5xsxygyf6nhy-linux-6.18-dev/lib/modules/6.18.0/source/include/linux/cleanup.h:471:14: note: in expansion of macro '__GUARD_IS_ERR'
  471 |         if (!__GUARD_IS_ERR(_T->lock)) { _unlock; }                     \
      |              ^~~~~~~~~~~~~~
/nix/store/pyix2bwixdp8yw4qlhqv5xsxygyf6nhy-linux-6.18-dev/lib/modules/6.18.0/source/include/linux/tty_port.h:276:1: note: in expansion of macro '__DEFINE_UNLOCK_GUARD'
  276 | __DEFINE_UNLOCK_GUARD(tty_port_tty, struct tty_struct, tty_kref_put(_T->lock));
      | ^~~~~~~~~~~~~~~~~~~~~
make[4]: *** [/nix/store/pyix2bwixdp8yw4qlhqv5xsxygyf6nhy-linux-6.18-dev/lib/modules/6.18.0/source/Makefile:2010: .] Error 2
make[3]: *** [/nix/store/pyix2bwixdp8yw4qlhqv5xsxygyf6nhy-linux-6.18-dev/lib/modules/6.18.0/source/Makefile:248: __sub-make] Error 2
make[3]: Leaving directory '/build/source/module'
make[2]: *** [/nix/store/pyix2bwixdp8yw4qlhqv5xsxygyf6nhy-linux-6.18-dev/lib/modules/6.18.0/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory '/nix/store/pyix2bwixdp8yw4qlhqv5xsxygyf6nhy-linux-6.18-dev/lib/modules/6.18.0/build'
make[1]: *** [Makefile:83: module] Error 2
make[1]: Leaving directory '/build/source/module'
make: *** [Makefile:13: module] Error 2
```

### Additional context

Workaround (for using latest git version):

```nix
linuxPackages_testing.evdi.overrideAttrs (_: {
  version = "git";
  src = fetchFromGitHub {
    owner = "DisplayLink";
    repo = "evdi";
    rev = "e89796c565c5ae899b93a8f6323a52f089bb15c5";
    hash = "sha256-L2v7SMScQSRP9gzV4ihxJpRmW7eSvXhvORkTiZjSOu4=";
  };
});
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.9-cachyos, NixOS, 26.05 (Yarara), 26.05.20251202.418468a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Determinate Nix 3.13.2) 2.32.4`
 - nixpkgs: `/nix/store/xsdf4r7hl94n1a1kjj02ibs611jnmadn-source`


### Notify maintainers

:(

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
GitHub: https://github.com/NixOS/nixpkgs/issues/467780
