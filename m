From: "libewa" <libewa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: linux-manual-7.3
Date: Fri, 23 Oct 2026 17:59:22 +0000
Message-ID: <577968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/577968
X-GitHub-Login: libewa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce
```shellsession
$ nix build github:nixos/nixpkgs/b5f26b4#linux-manual
```
### Can Hydra reproduce this build failure?

Hydra is currently rebuilding this package.

### Link to Hydra build job

https://hydra.nixos.org/build/350021038

### Relevant log output
```console
linux-manual> Running phase: unpackPhase
linux-manual> unpacking source archive /nix/store/c6pm40ggi8yfbs2rgd371m3fnqzbia35-linux-7.3.tar.xz
linux-manual> source root is linux-7.3
linux-manual> setting SOURCE_DATE_EPOCH to timestamp 1792365298 of file "linux-7.3/virt/lib/irqbypass.c"
linux-manual> Running phase: patchPhase
linux-manual> patching script interpreter paths in tools/docs scripts/kernel-doc.py
linux-manual> find: 'scripts/kernel-doc.py': No such file or directory
linux-manual> tools/docs/check-variable-fonts.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3"
linux-manual> tools/docs/checktransupdate.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3"
linux-manual> tools/docs/find-unused-docs.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/nnm9gdr70ihc6zc9298mzz8jpcgaciql-bash-5.3p20/bin/bash"
linux-manual> tools/docs/gen-redirects.py: interpreter directive changed from "#! /usr/bin/env python3" to "/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3"
linux-manual> tools/docs/gen-renames.py: interpreter directive changed from "#! /usr/bin/env python3" to "/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3"
linux-manual> tools/docs/get_abi.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3"
linux-manual> tools/docs/get_feat.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3"
linux-manual> tools/docs/kdoc_diff: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3"
linux-manual> tools/docs/kernel-doc: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3"
linux-manual> tools/docs/parse-headers.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3"
linux-manual> tools/docs/sphinx-build-wrapper: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3"
linux-manual> tools/docs/sphinx-pre-install: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3"
linux-manual> tools/docs/test_doc_build.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3"
linux-manual> Running phase: updateAutotoolsGnuConfigScriptsPhase
linux-manual> Running phase: buildPhase
linux-manual> Traceback (most recent call last):
linux-manual>   File "/build/linux-7.3/tools/docs/sphinx-build-wrapper", line 911, in <module>
linux-manual>     main()
linux-manual>     ~~~~^^
linux-manual>   File "/build/linux-7.3/tools/docs/sphinx-build-wrapper", line 901, in main
linux-manual>     builder = SphinxBuilder(builddir=args.builddir, venv=args.venv,
linux-manual>                             verbose=args.verbose, n_jobs=args.jobs,
linux-manual>                             interactive=args.interactive)
linux-manual>   File "/build/linux-7.3/tools/docs/sphinx-build-wrapper", line 225, in __init__
linux-manual>     for file in glob(os.environ["srctree"] + "/localversion*"):
linux-manual>                      ~~~~~~~~~~^^^^^^^^^^^
linux-manual>   File "<frozen os>", line 709, in __getitem__
linux-manual> KeyError: 'srctree'
error: builder for '/nix/store/nh7li8rm63wl4nwawswcmdmnbrmyzqhd-linux-manual-7.3.drv' failed with exit code 1;
       last 25 log lines:
       > tools/docs/gen-redirects.py: interpreter directive changed from "#! /usr/bin/env python3" to "/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3"
       > tools/docs/gen-renames.py: interpreter directive changed from "#! /usr/bin/env python3" to "/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3"
       > tools/docs/get_abi.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3"
       > tools/docs/get_feat.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3"
       > tools/docs/kdoc_diff: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3"
       > tools/docs/kernel-doc: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3"
       > tools/docs/parse-headers.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3"
       > tools/docs/sphinx-build-wrapper: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3"
       > tools/docs/sphinx-pre-install: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3"
       > tools/docs/test_doc_build.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3"
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: buildPhase
       > Traceback (most recent call last):
       >   File "/build/linux-7.3/tools/docs/sphinx-build-wrapper", line 911, in <module>
       >     main()
       >     ~~~~^^
       >   File "/build/linux-7.3/tools/docs/sphinx-build-wrapper", line 901, in main
       >     builder = SphinxBuilder(builddir=args.builddir, venv=args.venv,
       >                             verbose=args.verbose, n_jobs=args.jobs,
       >                             interactive=args.interactive)
       >   File "/build/linux-7.3/tools/docs/sphinx-build-wrapper", line 225, in __init__
       >     for file in glob(os.environ["srctree"] + "/localversion*"):
       >                      ~~~~~~~~~~^^^^^^^^^^^
       >   File "<frozen os>", line 709, in __getitem__
       > KeyError: 'srctree'
       For full logs, run:
            nix log /nix/store/nh7li8rm63wl4nwawswcmdmnbrmyzqhd-linux-manual-7.3.drv
```
### Additional context

The last Hydra build job was manually cancelled and has now apparently disappeared.

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 7.2.8, NixOS, 26.11 (Zokor), 26.11.20261001.c59305b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.3
System type: x86_64-linux
Additional system types: aarch64-linux, i686-linux, i686-windows, riscv64-linux, x86_64-windows
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/linus/.config/nix/nix.conf:/nix/store/62rdfr4a3770b9p8c2pzsvwh2vb60s07-stylix-kde-config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/linus/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/linus/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/linus/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/266a47qinw628xmr6309i5b8923mz8xz-lix-2.95.3/share`
 - nixpkgs: `/nix/store/fd5qgysvbfx27wj651swlr899w6jnbwd-source`

### Notify maintainers

The package has been orphaned since Mikael Voss was removed from Nix spaces last month in aeb1a49.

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
GitHub: https://github.com/NixOS/nixpkgs/issues/577968
