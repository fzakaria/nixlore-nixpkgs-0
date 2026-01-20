From: "wihanuys" <wihanuys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: poetry: Cannot Build version 2.2.1
Date: Tue, 20 Jan 2026 09:39:25 +0000
Message-ID: <481899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/481899
X-GitHub-Login: wihanuys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Poetry latest version on NixOs unstable cannot build:
```
> Checking runtime dependencies for poetry-2.2.1-py3-none-any.whl
       >   - pbs-installer<2026.0.0,>=2025.1.6 not satisfied by version 2026.1.13
```
### Steps to reproduce

Use NixOs unstable, and try to install the latest poetry version

### Expected behaviour

Build failure

### Screenshots

_No response_

### Relevant log output
```console
❯ sudo nixos-rebuild switch --flake /etc/nixos#laptop
building the system configuration...
error: Cannot build '/nix/store/aacrh2lq2dmgdcdn1a1m07d0w01b9c8z-python3.13-poetry-2.2.1.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/rdng3ma6y0rvv74z1c4xp1fpqxybd0ny-python3.13-poetry-2.2.1-dist                                                                                  /nix/store/s92nndxsh5rrkh1ddj7iy59ng1s04zi3-python3.13-poetry-2.2.1
       Last 25 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/l5iwg8jrqm1l3s1zjyqnzsjpdmcvs3cs-source
       > source root is source
       > setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/tests/vcs/git/test_system.py"
       > Running phase: patchPhase                                                  > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing                                         > Running phase: buildPhase
       > Executing pypaBuildPhase
       > Creating a wheel...
       > pypa build flags: --no-isolation --outdir dist/ --wheel
       > * Getting build dependencies for wheel...
       > * Building wheel...
       > Successfully built poetry-2.2.1-py3-none-any.whl
       > Finished creating a wheel...
       > /build/source/dist /build/source
       > Unpacking to: unpacked/poetry-2.2.1...OK
       > Repacking wheel as ./poetry-2.2.1-py3-none-any.whl...OK
       > /build/source
       > Finished executing pypaBuildPhase
       > Running phase: pythonRuntimeDepsCheckHook
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for poetry-2.2.1-py3-none-any.whl
       >   - pbs-installer<2026.0.0,>=2025.1.6 not satisfied by version 2026.1.13
       For full logs, run:
         nix log /nix/store/aacrh2lq2dmgdcdn1a1m07d0w01b9c8z-python3.13-poetry-2.2.1.drv
error: Cannot build '/nix/store/8wlk4r8qjfw4d58z7fbz67if4w93v2b6-home-manager-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/7dlhl2arxn6n46z3mn3dfg3axgspyil7-home-manager-path
error: Cannot build '/nix/store/971kmpbgx2rzcfwxpq1b1fh11hidrimr-home-manager-generation.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/y29vb7gn4f5p6gax4in78dix8gcxf68v-home-manager-generation
error: Cannot build '/nix/store/iz2zn90wybbd3q443lc27y9jqw4579b6-unit-home-manager-wihan.service.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/axgrbfahmi89fpwdfzzr7crxm8kyfnrp-unit-home-manager-wihan.service
error: Cannot build '/nix/store/ra0p5fy9rnl0g7pgkb3zpfgqvj68bl9h-system-units.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/frr9mvl0nx2w3pi06lnmwz85rdkjva5h-system-units
error: Cannot build '/nix/store/v3ii9kwgam5q84llkzaxg9m26y2yv0fx-etc.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/zxsqxyxc8ddnrvf4mhpmddyw7wl1bpzm-etc
error: Cannot build '/nix/store/wgr4fmflz7rngxg9d30j8p5a9f1pjifz-nixos-system-nixos-26.05.20260116.e4bae1b.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/3cpspi1p36zgn4ffi2482hfnnfg5z438-nixos-system-nixos-26.05.20260116.e4bae1b
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '/etc/nixos#nixosConfigurations."laptop".config.system.build.toplevel' --no-link' returned non-zero exit status 1.
```
### Additional context

_No response_

### System metadata
```
- system: `"x86_64-linux"`
 - host os: `Linux 6.18.4-zen1, NixOS, 26.05 (Yarara), 26.05.20260111.ffbc9f8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+2`
 - nixpkgs: `/nix/store/ln4j1iqnnzs2ynx2cr88bdh65fmds2aq-source`
```
### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/481899
