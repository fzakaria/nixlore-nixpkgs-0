From: "jeLee6gi" <jeLee6gi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: alot
Date: Wed, 17 Sep 2025 12:33:02 +0000
Message-ID: <443727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/443727
X-GitHub-Login: jeLee6gi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

alot pins python 3.11 and is now affected by tkinter being incompatible as reported in https://github.com/NixOS/nixpkgs/issues/442652

fwiw alot upstream includes a flake which pulls in python 3.12 and builds fine on my system

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/307611716

### Relevant log output

```console
error: builder for '/nix/store/zdi06d8rz9wbsn8hg4dd7k7l6qrhv5zw-python3.11-tkinter-3.11.13.drv' failed with exit code 1;
       last 25 log lines:
       > copying tkinter/__main__.py -> build/lib.linux-x86_64-cpython-311/tkinter
       > copying tkinter/simpledialog.py -> build/lib.linux-x86_64-cpython-311/tkinter
       > copying tkinter/dnd.py -> build/lib.linux-x86_64-cpython-311/tkinter
       > copying tkinter/messagebox.py -> build/lib.linux-x86_64-cpython-311/tkinter
       > copying tkinter/scrolledtext.py -> build/lib.linux-x86_64-cpython-311/tkinter
       > copying tkinter/dialog.py -> build/lib.linux-x86_64-cpython-311/tkinter
       > copying tkinter/commondialog.py -> build/lib.linux-x86_64-cpython-311/tkinter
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
       For full logs, run:
         nix log /nix/store/zdi06d8rz9wbsn8hg4dd7k7l6qrhv5zw-python3.11-tkinter-3.11.13.drv
error: 1 dependencies of derivation '/nix/store/w8him1vqr57hfyv9y0crj50pdr1fs9ag-python3.11-matplotlib-3.10.5.drv' failed to build
error: 1 dependencies of derivation '/nix/store/rd3a9nif9wqlii8awdp8aj70fbnbnf6k-python3.11-pytest-regressions-2.8.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/pf604y0wrzzbkbgcrza69j2iqwdc23by-python3.11-markdown-it-py-3.0.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/0qa56cflpjwkrvagbmhx4hglz9dp38c7-python3.11-rich-14.1.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/j8bfgwm4x9aip73b7dac4m99niqbx5nz-python3.11-httpx-0.28.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/fwmyw3sf6wly98frcy5hsdffkpr83ywj-python3.11-twisted-25.5.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/n86cbb3mgg4r6z9bh1v0xm0hif1rswvy-alot-0.11.drv' failed to build
error: 1 dependencies of derivation '/nix/store/4bc352zxkxjhhbj1jz5qnp44ifgdxkpl-alot-0.11-fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/px32pnq51ivx3x60mb2cii8cn82n3036-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/3pkbbad7jvcmmx1v2nsq6yi73pn5w553-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/014whm4bpqshs9k09xhl4w99gjw3njnz-home-manager-generation.drv' failed to build
error: 1 dependencies of derivation '/nix/store/w84a2g0s2hclldgr0kmigzqfxpr3n0pr-user-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ipx8h72520nsxn3zvs6985a6cpf5qv4l-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/x8vbzppyhi9afk8i2s3mxanivy6lxihb-nixos-system-test-25.11.20250913.c23193b.drv' failed to build
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.44, NixOS, 25.11 (Xantusia), 25.11.20250902.d0fc308`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(test): `"home-manager-23.05.tar.gz"`
 - channels(root): `"nixos-23.05, nixos-unstable"`
 - nixpkgs: `/nix/store/8vfhnwmmzqqzy97q9c5m4bzyaqqf63zy-source`

### Notify maintainers

@milibopp 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/443727
