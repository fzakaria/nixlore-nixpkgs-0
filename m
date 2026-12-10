From: "jannickr2j1" <jannickr2j1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python314Packages.openexr
Date: Thu, 10 Dec 2026 13:01:47 +0000
Message-ID: <600339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/600339
X-GitHub-Login: jannickr2j1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.11)

### Steps to reproduce

After updating my flake, rebuilding my NixOS homeserver fails while building
the Python wheel for OpenEXR 3.5.4 on Python 3.14.10 (nixpkgs 4d32be5).

The wheel build reports two unmet build dependencies:
- build: requires >=1.6.1, found 1.5.1
- scikit-build-core: requires >=1.1.1, found 1.0.2

This blocks the Immich machine-learning service because immich-ml depends
on pillow-jxl-plugin, which depends on openexr.

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
# nix build --inputs-from . --no-link -L 'nixpkgs#python314Packages.openexr'
warning: Git tree '/home/user/nix-config' is dirty
python3.14-openexr> Sourcing python-remove-tests-dir-hook
python3.14-openexr> Sourcing python-catch-conflicts-hook.sh
python3.14-openexr> Sourcing python-remove-bin-bytecode-hook.sh
python3.14-openexr> Sourcing pypa-build-hook
python3.14-openexr> Using pypaBuildPhase
python3.14-openexr> Sourcing python-runtime-deps-check-hook
python3.14-openexr> Using pythonRuntimeDepsCheckHook
python3.14-openexr> Sourcing pypa-install-hook
python3.14-openexr> Using pypaInstallPhase
python3.14-openexr> Sourcing python-imports-check-hook.sh
python3.14-openexr> Using pythonImportsCheckPhase
python3.14-openexr> Sourcing python-metadata-check-hook.sh
python3.14-openexr> Using pythonMetadataCheckPhase
python3.14-openexr> Sourcing python-namespaces-hook
python3.14-openexr> Sourcing python-catch-conflicts-hook.sh
python3.14-openexr> Sourcing pytest-check-hook
python3.14-openexr> Using pytestCheckPhase
python3.14-openexr> Using checkPhaseThreadLimitHook
python3.14-openexr> Running phase: unpackPhase
python3.14-openexr> unpacking source archive /nix/store/25d00sb05dwl47a97xd40d14f8n0771n-source
python3.14-openexr> source root is source
python3.14-openexr> setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/website/tools.rst"
python3.14-openexr> Running phase: patchPhase
python3.14-openexr> Running phase: updateAutotoolsGnuConfigScriptsPhase
python3.14-openexr> Running phase: configurePhase
python3.14-openexr> no configure script, doing nothing
python3.14-openexr> Running phase: buildPhase
python3.14-openexr> Executing pypaBuildPhase
python3.14-openexr> Creating a wheel...
python3.14-openexr> pypa build flags: --no-isolation --outdir dist/ --wheel -Ccmake.args=-DOPENEXR_FORCE_INTERNAL_IMATH=OFF
python3.14-openexr> * Getting build dependencies for wheel...
python3.14-openexr> WARNING: Minimum CMake version set as 'CMakeLists.txt' is less than 3.15. This is not supported by scikit-build-core; set manually or increase to avoid this warning.
python3.14-openexr>
python3.14-openexr> ERROR Unmet dependencies (checked against /nix/store/phzh0ymkfypfmmcgcdmj6rhd73iypiax-python3-3.14.10/bin/python3.14):
python3.14-openexr>     build>=1.6.1
python3.14-openexr>             wanted: >=1.6.1
python3.14-openexr>             found: 1.5.1
python3.14-openexr>     scikit-build-core>=1.1.1
python3.14-openexr>             wanted: >=1.1.1
python3.14-openexr>             found: 1.0.2
error: Cannot build '/nix/store/gwbmzr3dnnzndnbw4xbya07l9mrhlz9z-python3.14-openexr-3.5.4.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/wq6m5r2y9nkg6jp2kzzc2w47k8kwvldq-python3.14-openexr-3.5.4-dist
         /nix/store/xlm0s6la5vlrvv78qqcvfn9w3898pg1i-python3.14-openexr-3.5.4
       Last 25 log lines:
       > Sourcing pytest-check-hook
       > Using pytestCheckPhase
       > Using checkPhaseThreadLimitHook
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/25d00sb05dwl47a97xd40d14f8n0771n-source
       > source root is source
       > setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/website/tools.rst"
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > Executing pypaBuildPhase
       > Creating a wheel...
       > pypa build flags: --no-isolation --outdir dist/ --wheel -Ccmake.args=-DOPENEXR_FORCE_INTERNAL_IMATH=OFF
       > * Getting build dependencies for wheel...
       > WARNING: Minimum CMake version set as 'CMakeLists.txt' is less than 3.15. This is not supported by scikit-build-core; set manually or increase to avoid this warning.
       >
       > ERROR Unmet dependencies (checked against /nix/store/phzh0ymkfypfmmcgcdmj6rhd73iypiax-python3-3.14.10/bin/python3.14):
       >      build>=1.6.1
       >            wanted: >=1.6.1
       >                 found: 1.5.1
       >    scikit-build-core>=1.1.1
       >                wanted: >=1.1.1
       >                 found: 1.0.2
       For full logs, run:
         nix log /nix/store/gwbmzr3dnnzndnbw4xbya07l9mrhlz9z-python3.14-openexr-3.5.4.drv
 user on  ~/nix-config  main
# nix log /nix/store/gwbmzr3dnnzndnbw4xbya07l9mrhlz9z-python3.14-openexr-3.5.4.drv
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
Sourcing python-metadata-check-hook.sh
Using pythonMetadataCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing pytest-check-hook
Using pytestCheckPhase
Using checkPhaseThreadLimitHook
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/25d00sb05dwl47a97xd40d14f8n0771n-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/website/tools.rst"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
```

### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.18.57, NixOS, 26.11 (Zokor), 26.11.20261202.ddb397f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/znipx41z92fgfp7galaffpaafd2shxjg-source`


### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/600339
