From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: borgbackup
Date: Tue, 28 Jul 2026 18:20:07 +0000
Message-ID: <546777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/546777
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

- Checkout master (used ``7a3c139cad34d4c8561f6f129b60991b5e927c3d``)
- run (on x86_64 linux) ``nix-build . -A borgbackup``

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/339919035

### Relevant log output

```console
this derivation will be built:
  /nix/store/mm3dvg9q21xqdm80606xpfwk3sx65bc3-borgbackup-1.4.5.drv
building '/nix/store/mm3dvg9q21xqdm80606xpfwk3sx65bc3-borgbackup-1.4.5.drv'...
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
Sourcing sphinx-hook
Sourcing pytest-check-hook
Using pytestCheckPhase
Using versionCheckHook
Running phase: unpackPhase
unpacking source archive /nix/store/skv49wry5yvy9fgbnp9wd4ff9nj75hw9-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/src/borg/xattr.py"
Running phase: patchPhase
applying patch /nix/store/blap3d0px3mrqgcgc6z46wdnywgqdcaj-msgspec-1.2.0-compat.patch
patching file pyproject.toml
Hunk #1 FAILED at 35.
1 out of 1 hunk FAILED -- saving rejects to file pyproject.toml.rej
patching file src/borg/helpers/msgpack.py
Hunk #1 FAILED at 145.
1 out of 1 hunk FAILED -- saving rejects to file src/borg/helpers/msgpack.py.rej
```

### Additional context

As far as recently applied code goes, I see https://github.com/NixOS/nixpkgs/pull/543360 and and two commit that I can’t find the relevant PR (assuming one exist), 1d9a30906e93ace4ee0773ca76e089b93dec1f4a and b724b726edbd4c3f2f4d51aa8375ce7c8f9cd235 . Those were developed simulteneously, so it is likely there is a conflict between the two changes when they were merged together.

Borgbackup is a dependancy on borgbackup (no idea why. Probably some built-in backup function I don’t use)

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 7.0.10, NixOS, 26.11 (Zokor), 26.11.20260525.f9d8b65`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/0iprnlsgyf6kv98rvfjpxr60xqn42hsw-source`

### Notify maintainers

@dotlambda 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/546777
