From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pkgsMusl.netpbm
Date: Mon, 12 Jan 2026 01:15:22 +0000
Message-ID: <479198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479198
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

nix build nixpkgs/master#pkgsMusl.netpbm

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
In file included from /nix/store/maa6d7kbflymf5ha1gs3553kvjwkwadn-fortify-headers-1.1alpine3/include/unistd.h:23,
                 from importinc/netpbm/pm_config.h:314,
                 from importinc/netpbm/mallocvar.h:13,
                 from params.c:36:
/nix/store/hsvrmvp1i7k326fpvdrg99gmka863fwi-musl-1.2.5-dev/include/unistd.h:127:5: error: conflicting types for ‘getopt’; have ‘int(int,  char * const*, const char *)’
  127 | int getopt(int, char * const [], const char *);
      |     ^~~~~~
In file included from params.c:33:
./getopt.h:104:12: note: previous declaration of ‘getopt’ with type ‘int(void)’
  104 | extern int getopt ();
      |            ^~~~~~
make[3]: *** [/build/advanced-r5141/common.mk:269: params.o] Error 1
make[2]: *** [/build/advanced-r5141/common.mk:573: fiasco/all] Error 2
make[1]: *** [/build/advanced-r5141/common.mk:573: other/all] Error 2
make: *** [/build/advanced-r5141/common.mk:573: converter/all] Error 2
```

### Additional context

nixpkgs master is too broken to attempt the build at the moment

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.4, NixOS, 26.05 (Yarara), 26.05.20260108.41322ef`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.0-pre20260108-dev_851c4e3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/yuka/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/yuka/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/yuka/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/yuka/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/ayki914v8yd5iprzg54rz7z010rlwvc2-lix-2.95.0-pre20260108-dev_851c4e3/share`
 - nixpkgs: `/nix/store/mycwi1428s323w5v6akwrnqk21yqy9z0-source`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/479198
