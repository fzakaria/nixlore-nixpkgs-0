From: "guilherme-n-l" <guilherme-n-l@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linuxKernel.packages.linux_6_16.evdi: Build failure
Date: Fri, 19 Sep 2025 16:56:06 +0000
Message-ID: <444397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444397
X-GitHub-Login: guilherme-n-l
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Fails to build.
```
ld: cannot find -levdi: No such file or directory
```
### Steps to reproduce
```
nix-shell -p linuxKernel.packages.linux_6_16.evdi
```
### Expected behaviour

Should build successfuly

### Screenshots

_No response_

### Relevant log output
```console
error: builder for '/nix/store/isb3m0filip9mfp23g9dqsrn7p165l35-evdi-1.14.10.drv' failed with exit code 2;
       last 25 log lines:
       >   935 |         return index - folio->index < folio_nr_pages(folio);
       >       |                                     ^
       > cc1: all warnings being treated as errors
       > make[5]: *** [/nix/store/vrvgik2kfm2bmb2wjvrpqka933w5pg8w-linux-6.16.3-dev/lib/modules/6.16.3/source/scripts/Makefile.build:287: evdi_gem.o] Error 1
       > cc1: all warnings being treated as errors
       > make[5]: *** [/nix/store/vrvgik2kfm2bmb2wjvrpqka933w5pg8w-linux-6.16.3-dev/lib/modules/6.16.3/source/scripts/Makefile.build:287: evdi_painter.o] Error 1
       > make[4]: *** [/nix/store/vrvgik2kfm2bmb2wjvrpqka933w5pg8w-linux-6.16.3-dev/lib/modules/6.16.3/source/Makefile:2003: .] Error 2
       > make[3]: *** [/nix/store/vrvgik2kfm2bmb2wjvrpqka933w5pg8w-linux-6.16.3-dev/lib/modules/6.16.3/source/Makefile:248: __sub-make] Error 2
       > make[3]: Leaving directory '/build/source/module'
       > make[2]: *** [/nix/store/vrvgik2kfm2bmb2wjvrpqka933w5pg8w-linux-6.16.3-dev/lib/modules/6.16.3/source/Makefile:248: __sub-make] Error 2
       > make[2]: Leaving directory '/nix/store/vrvgik2kfm2bmb2wjvrpqka933w5pg8w-linux-6.16.3-dev/lib/modules/6.16.3/build'
       > make[1]: *** [Makefile:87: module] Error 2
       > make[1]: Leaving directory '/build/source/module'
       > make: *** [Makefile:13: module] Error 2
       > g++ Buffer.o Card.o PyEvdi.o Stats.o -L../library -Wl,--no-undefined $(python3-config --ldflags --embed) -shared -levdi -Wl,-soname,PyEvdi$(python3-config --extension-suffix).so.1 -o PyEvdi$(python3-config --extension-suffix)
       > g++ Buffer.o Card.o PyEvdi.o Stats.o -L../library -Wl,--no-undefined $(python3-config --ldflags --embed) -shared -levdi -Wl,-soname,PyEvdi$(python3-config --extension-suffix).so.1 -o PyEvdi$(python3-config --extension-suffix)
       > /nix/store/xrwdb41dqi2ia6lr2s61w5bzfg2m71pi-binutils-2.44/bin/ld: cannot find -levdi: No such file or directory
       > /nix/store/xrwdb41dqi2ia6lr2s61w5bzfg2m71pi-binutils-2.44/bin/ld: cannot find -levdi: No such file or directory
       > collect2: error: ld returned 1 exit status
       > make[1]: *** [Makefile:36: PyEvdi$(python3-config)] Error 1
       > make[1]: *** Waiting for unfinished jobs....
       > collect2: error: ld returned 1 exit status
       > make[1]: *** [Makefile:36: PyEvdi$(--extension-suffix)] Error 1
       > make[1]: Leaving directory '/build/source/pyevdi'
       > make: *** [Makefile:19: pyevdi] Error 2
       For full logs, run:
         nix log /nix/store/isb3m0filip9mfp23g9dqsrn7p165l35-evdi-1.14.10.drv
```
### Additional context

Already tried the `config.boot.kernelPackages.evdi` as mentioned here: #418072

### System metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.3, NixOS, 25.11 (Xantusia), 25.11.20250825.c53baa6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/84n5cvdb684m7zzc9hfmd5ii8f5cscvn-source`
```
### Notify maintainers

This package has no maintainers.

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/444397
