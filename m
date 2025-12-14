From: "jotasi" <jotasi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python313Packages.nitrokey (and as a result pynitrokey)
Date: Sun, 14 Dec 2025 11:24:20 +0000
Message-ID: <470699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/470699
X-GitHub-Login: jotasi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

- Try to include `pynitrokey` (or the underlying `python313Packages.nitrokey`, which causes the failure) from nixpkgs  on current unstable results in the failure:
  - `nix-build -I nixpkgs=channel:nixos-unstable '<nixpkgs>' -A pynitrokey --no-out-link`
  - `nix-build -I nixpkgs=channel:nixos-unstable '<nixpkgs>' -A python313Packages.nitrokey --no-out-link`
- In both cases, the build fails when checking the runtime dependencies because of the package `hidapi`'s version 0.15.0 not satisfying the required `hidapi<0.15,>=0.14`.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/316106729

### Relevant log output
```console
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing pypa-build-hook
Using pypaBuildPhase
Sourcing python-runtime-deps-check-hook
Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Running phase: unpackPhase
unpacking source archive /nix/store/gd63ri1l0wk3qac12349ssdajjnj6pvb-nitrokey-0.4.1.tar.gz
source root is nitrokey-0.4.1
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "nitrokey-0.4.1/src/nitrokey/updates.py"
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built nitrokey-0.4.1-py3-none-any.whl
Finished creating a wheel...
/build/nitrokey-0.4.1/dist /build/nitrokey-0.4.1
Unpacking to: unpacked/nitrokey-0.4.1...OK
Repacking wheel as ./nitrokey-0.4.1-py3-none-any.whl...OK
/build/nitrokey-0.4.1
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for nitrokey-0.4.1-py3-none-any.whl
  - hidapi<0.15,>=0.14 not satisfied by version 0.15.0
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.0, NixOS, 26.05 (Yarara), 26.05.20251208.addf7cf`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/98mad1s6hrryyflb6qf6hd4xyb8r7cy4-source`

### Notify maintainers

@panicgh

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
GitHub: https://github.com/NixOS/nixpkgs/issues/470699
