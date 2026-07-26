From: "attoknot" <attoknot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python314Packages.checksumdir
Date: Sun, 26 Jul 2026 22:48:21 +0000
Message-ID: <546110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/546110
X-GitHub-Login: attoknot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

```
nix build nixpkgs/e2587ca#python314Packages.checksumdir
```


### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/338591711

### Relevant log output

```console
Successfully installed checksumdir-0.0.0-py3-none-any.whl
Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/fa1fzvb4gjf4cpzysk2i28vfk7xzyxcx-python3.14-checksumdir-1.3.0
checking for references to /build/ in /nix/store/fa1fzvb4gjf4cpzysk2i28vfk7xzyxcx-python3.14-checksumdir-1.3.0...
patching script interpreter paths in /nix/store/fa1fzvb4gjf4cpzysk2i28vfk7xzyxcx-python3.14-checksumdir-1.3.0
stripping (with command strip and flags -S -p) in  /nix/store/fa1fzvb4gjf4cpzysk2i28vfk7xzyxcx-python3.14-checksumdir-1.3.0/lib
shrinking RPATHs of ELF executables and libraries in /nix/store/m0821wvljdmjqn4s0zcdfzkaygwq6xzc-python3.14-checksumdir-1.3.0-dist
checking for references to /build/ in /nix/store/m0821wvljdmjqn4s0zcdfzkaygwq6xzc-python3.14-checksumdir-1.3.0-dist...
patching script interpreter paths in /nix/store/m0821wvljdmjqn4s0zcdfzkaygwq6xzc-python3.14-checksumdir-1.3.0-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: checksumdir
Running phase: pythonMetadataCheckPhase
Executing pythonMetadataCheckPhase
The 'checksumdir' derivation has version '1.3.0' but .dist-info/METADATA specifies version '0.0.0'.
This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}.
Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation's version.
```

### Additional context


This package is used by `ki`, which is failing because of it:

```
nix build nixpkgs/e2587ca#ki
```

If I add `pyprojectVersionPatchPhase` to `nativeBuildInputs`, it is failing:

```
$ nix build -f . python314Packages.checksumdir -L
...
python3.14-checksumdir> Running phase: patchPhase
python3.14-checksumdir> Executing pyprojectVersionPatchPhase
python3.14-checksumdir> The version in pyproject.toml already matches the derivation's version. Remove pyprojectVersionPatchHook.
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.0, NixOS, 26.11 (Zokor), 26.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/wlk9a5827bc2pdqisypjkgcv5j72xia8-source`

### Notify maintainers

There are no maintainers 💀 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/546110
