From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python313Packages.pyarrow on darwin - possible python bug malloc error
Date: Thu, 13 Nov 2025 23:23:07 +0000
Message-ID: <461396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461396
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

nix build .#python313Packages.pyarrow

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
nix build .#python313Packages.pyarrow
error: Cannot build '/nix/store/6agsxcc7ifxlxskb6jmz97pbbmnp741f-python3.13-pyarrow-20.0.0.drv'.
       Reason: builder failed with exit code 134.
       Output paths:
         /nix/store/3ciy9xr7sh2qmm5ssrmax03nfw9sxavh-python3.13-pyarrow-20.0.0
         /nix/store/kmxbsh1vzhv31z4hxj1751kd6ncahram-python3.13-pyarrow-20.0.0-dist
       Last 25 log lines:
       > Running phase: installPhase
       > Executing pypaInstallPhase
       > Successfully installed pyarrow-20.0.0-cp313-cp313-macosx_14_0_arm64.whl
       > Finished executing pypaInstallPhase
       > Running phase: pythonOutputDistPhase
       > Executing pythonOutputDistPhase
       > Finished executing pythonOutputDistPhase
       > Running phase: fixupPhase
       > checking for references to /nix/var/nix/builds/nix-5740-3076103686/ in /nix/store/3ciy9xr7sh2qmm5ssrmax03nfw9sxavh-python3.13-pyarrow-20.0.0...
       > patching script interpreter paths in /nix/store/3ciy9xr7sh2qmm5ssrmax03nfw9sxavh-python3.13-pyarrow-20.0.0
       > stripping (with command strip and flags -S) in  /nix/store/3ciy9xr7sh2qmm5ssrmax03nfw9sxavh-python3.13-pyarrow-20.0.0/lib
       > checking for references to /nix/var/nix/builds/nix-5740-3076103686/ in /nix/store/kmxbsh1vzhv31z4hxj1751kd6ncahram-python3.13-pyarrow-20.0.0-dist...
       > patching script interpreter paths in /nix/store/kmxbsh1vzhv31z4hxj1751kd6ncahram-python3.13-pyarrow-20.0.0-dist
       > Executing pythonRemoveTestsDir
       > Finished executing pythonRemoveTestsDir
       > Running phase: installCheckPhase
       > no Makefile or custom installCheckPhase, doing nothing
       > Running phase: pythonCatchConflictsPhase
       > Running phase: pythonRemoveBinBytecodePhase
       > Running phase: pythonImportsCheckPhase
       > Executing pythonImportsCheckPhase
       > Check whether the following modules can be imported: pyarrow pyarrow.compute pyarrow.csv pyarrow.dataset pyarrow.feather pyarrow.flight pyarrow.fs pyarrow.json pyarrow.orc pyarrow.parquet
       > python3.13(9980,0x1fba16240) malloc: *** error for object 0x103902de0: pointer being freed was not allocated
       > python3.13(9980,0x1fba16240) malloc: *** set a breakpoint in malloc_error_break to debug
       > /nix/store/cl3z8l3pja2pxcrmvqbwx13x7wbfd94d-python-imports-check-hook.sh/nix-support/setup-hook: line 6:  9980 Abort trap: 6              ( cd "$pythonImportsCheckOutput" && /nix/store/hv7qldswrqvg1sjys1lmgjg875hkffng-python3-3.13.9/bin/python3.13 -c 'import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))' ${pythonImportsCheck[*]} )
       For full logs, run:
         nix log /nix/store/6agsxcc7ifxlxskb6jmz97pbbmnp741f-python3.13-pyarrow-20.0.0.drv
```
### Additional context
```
git log|head
commit a603d123fc44af98e868e83f56cfc450b46aac73
Merge: 5f36aef8969a 26e836795048
Author: Aaron Andersen <aaron@fosslib.net>
Date:   Thu Nov 13 17:59:44 2025 -0500

    zzz: init at 0.2.0 (#460833)
```
### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.6.0, macOS 15.7.3`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/yff8cp4mrjrf71i1g9llxqpip8a6sfyj-source`

### Notify maintainers

@veprbl @cpcloud @mweinelt @natsukium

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
GitHub: https://github.com/NixOS/nixpkgs/issues/461396
