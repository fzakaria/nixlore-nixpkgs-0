From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: rstudio
Date: Mon, 15 Dec 2025 16:12:20 +0000
Message-ID: <471064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471064
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

rstudio fails on master for aarch64-darwin
```
nix-shell -I nixpkgs=. -p rstudio
```
### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output
```console
Running phase: buildPhase
build flags: SHELL=/nix/store/p0k9r5h8qs7220xdbdihhfgzwjcly70x-bash-5.3p3/bin/bash
python3 make-aff-dic.py ko.aff ko.dic dict-ko-builtins.yaml dict-ko-data.yaml
Traceback (most recent call last):
  File "/private/tmp/nix-build-hunspell-dict-ko-kr-0.7.94.drv-0/source/make-aff-dic.py", line 42, in <module>
    import yaml
ModuleNotFoundError: No module named 'yaml'
make: *** [Makefile:32: ko.aff] Error 1
error: builder for '/nix/store/y8m01fccx7ahrcqx5dgpynna4mlv64rx-hunspell-dict-ko-kr-0.7.94.drv' failed with exit code 2;
       last 15 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/rprlb0wfmxg19j0mipcwbhszfnyn1ffv-source
       > source root is source
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > build flags: SHELL=/nix/store/p0k9r5h8qs7220xdbdihhfgzwjcly70x-bash-5.3p3/bin/bash
       > python3 make-aff-dic.py ko.aff ko.dic dict-ko-builtins.yaml dict-ko-data.yaml
       > Traceback (most recent call last):
       >   File "/private/tmp/nix-build-hunspell-dict-ko-kr-0.7.94.drv-0/source/make-aff-dic.py", line 42, in <module>
       >     import yaml
       > ModuleNotFoundError: No module named 'yaml'
       > make: *** [Makefile:32: ko.aff] Error 1
       For full logs, run:
         nix log /nix/store/y8m01fccx7ahrcqx5dgpynna4mlv64rx-hunspell-dict-ko-kr-0.7.94.drv
error: 1 dependencies of derivation '/nix/store/4apy47jd66c43ziwlv77k32w7wdchvb5-RStudio-2025.09.2+418.drv' failed to build
```
### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.5.0, macOS 15.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Determinate Nix 3.0.0) 2.26.3`
 - nixpkgs: `/nix/store/9rf7z9hhnxqvbf5i04labfsxill2zhyl-source`

### Notify maintainers

@TomaSajt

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
GitHub: https://github.com/NixOS/nixpkgs/issues/471064
