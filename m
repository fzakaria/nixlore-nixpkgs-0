From: "relief-melone" <relief-melone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: poetry: dependency conflict with pbs-installer
Date: Mon, 19 Jan 2026 12:51:20 +0000
Message-ID: <481626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/481626
X-GitHub-Login: relief-melone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

It looks like there is a depencency mismatch between poetry 2.2.1 and its dependency at the moment. When running

`nix shell nixpkgs#poetry`

it results in a build error during "pythonRuntimeDepsCheckHook" phase.
```
       > Checking runtime dependencies for poetry-2.2.1-py3-none-any.whl
       >   - pbs-installer<2026.0.0,>=2025.1.6 not satisfied by version 2026.1.13
```Now I am still far from a nix expert but looking at the package specifically [unwrapped.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/po/poetry/unwrapped.nix) and the pbs-installer input my guess is that the pbs-installer package was updated recently to version 2026.1.13 which now breaks the build of poetry.

### Steps to reproduce

`nix shell nixpkgs#poetry`

### Expected behaviour

A shell should be opened where the command poetry is accessible

### Relevant log output
```console
λ nix shell nixpkgs#poetry
error: Cannot build '/nix/store/aacrh2lq2dmgdcdn1a1m07d0w01b9c8z-python3.13-poetry-2.2.1.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/rdng3ma6y0rvv74z1c4xp1fpqxybd0ny-python3.13-poetry-2.2.1-dist
         /nix/store/s92nndxsh5rrkh1ddj7iy59ng1s04zi3-python3.13-poetry-2.2.1
       Last 25 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/l5iwg8jrqm1l3s1zjyqnzsjpdmcvs3cs-source
       > source root is source
       > setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/tests/vcs/git/test_system.py"
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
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
```
### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.5, NixOS, 26.05 (Yarara), 26.05.20260116.e4bae1b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+2`
 - nixpkgs: `/nix/store/xcv4ac2l5ga64crw3566696xiv5af3rk-nixpkgs/nixpkgs`

### Notify maintainers

@dotlambda
@jbaum98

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
GitHub: https://github.com/NixOS/nixpkgs/issues/481626
