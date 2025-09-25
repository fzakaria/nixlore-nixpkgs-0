From: "totoroot" <totoroot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: samba4Full
Date: Thu, 25 Sep 2025 11:32:38 +0000
Message-ID: <446011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/446011
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

Build failure of samba4Full due to ceph build failure:
https://github.com/NixOS/nixpkgs/issues/442652

Reproduce with:
`nix build .#samba4Full`

Opening this issue since people like me might be wondering why their system rebuilds fail with some `python-3.11`/`tkinter` build failures, when it is actually samba.

I think there is an alias `sambaFull` for `samba4Full`.

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
λ nix build .#samba4Full

warning: Git tree '/home/mathym/Development/private/nixpkgs' is dirty
error: builder for '/nix/store/zdi06d8rz9wbsn8hg4dd7k7l6qrhv5zw-python3.11-tkinter-3.11.13.drv' failed with exit code 1;
       last 25 log lines:
       > copying tkinter/__main__.py -> build/lib.linux-x86_64-cpython-311/tkinter
       > copying tkinter/constants.py -> build/lib.linux-x86_64-cpython-311/tkinter
       > copying tkinter/tix.py -> build/lib.linux-x86_64-cpython-311/tkinter
       > copying tkinter/commondialog.py -> build/lib.linux-x86_64-cpython-311/tkinter
       > copying tkinter/colorchooser.py -> build/lib.linux-x86_64-cpython-311/tkinter
       > copying tkinter/__init__.py -> build/lib.linux-x86_64-cpython-311/tkinter
       > copying tkinter/scrolledtext.py -> build/lib.linux-x86_64-cpython-311/tkinter
       > running egg_info
       > writing tkinter.egg-info/PKG-INFO
       > writing dependency_links to tkinter.egg-info/dependency_links.txt
       > writing top-level names to tkinter.egg-info/top_level.txt
       > reading manifest file 'tkinter.egg-info/SOURCES.txt'
       > writing manifest file 'tkinter.egg-info/SOURCES.txt'
       > running build_ext
       > building '_tkinter' extension
       > creating build/temp.linux-x86_64-cpython-311
       > gcc -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -I/nix/store/bcsfx7baf00f6bldlpshfsd6fnaxi8xx-libxcrypt-4.4.38/include -fPIC -I/nix/store/gf7b5x6vh2g3bq054lm5pj7zqzfx7vjc-python3-3.11.13/include/python3.11/internal/ -I/nix/store/gf7b5x6vh2g3bq054lm5pj7zqzfx7vjc-python3-3.11.13/include/python3.11 -c _tkinter.c -o build/temp.linux-x86_64-cpython-311/_tkinter.o
       > In file included from _tkinter.c:61:
       > /nix/store/zkvp5mrs2x620labv8gy506rrqdd9r35-tcl-9.0.1/include/tclTomMath.h:45:13: fatal error: tommath.h: No such file or directory
       >    45 | #   include "tommath.h"
       >       |             ^~~~~~~~~~~
       > compilation terminated.
       > error: command '/nix/store/95k9rsn1zsw1yvir8mj824ldhf90i4qw-gcc-wrapper-14.3.0/bin/gcc' failed with exit code 1
       >
       > ERROR Backend subprocess exited when trying to invoke build_wheel
       For full logs, run 'nix log /nix/store/zdi06d8rz9wbsn8hg4dd7k7l6qrhv5zw-python3.11-tkinter-3.11.13.drv'.
error: 1 dependencies of derivation '/nix/store/s84y0lgksiglw01ad1c0wkzz2wd2b311-python3.11-matplotlib-3.10.5.drv' failed to build
error: 1 dependencies of derivation '/nix/store/3x5ab89gwkcp9qc7syx515kz1c550yw9-python3.11-pytest-regressions-2.8.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/s9mmcm4najf69l7zyqxlz40h4d29x932-python3.11-markdown-it-py-3.0.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/4a15x5cfbj2cdz22mnldn4fpgh9ddbv3-python3.11-myst-parser-4.0.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/f1mykvdqm1v3wll269vfg6a55p3cmxsf-python3-3.11.13-env.drv' failed to build
error (ignored): error: cannot unlink 'source' in directory '/nix/var/nix/builds/nix-build-arrow-cpp-19.0.1.drv-2': Directory not empty
error: 1 dependencies of derivation '/nix/store/aszvhidbrd21jqfgva3qgbiafl1p0w0d-ceph-19.2.3.drv' failed to build
error: 1 dependencies of derivation '/nix/store/pd42yyy2ql13m1x0lfa4qcq2h361ghah-samba-4.22.3.drv' failed to build
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.5, NixOS, 25.11 (Xantusia), 25.11.20250708.9807714`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: ...
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/3j073h93daccd3sk5nvm241sdpnd1aqz-lix-2.91.3/share`
 - channels(root): `""`
 - nixpkgs: `/home/<user>/.nix-defexpr/channels/nixpkgs`

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/446011
