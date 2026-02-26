From: "frekw" <frekw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: backblaze-b2
Date: Thu, 26 Feb 2026 08:13:11 +0000
Message-ID: <494282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494282
X-GitHub-Login: frekw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

Looks like a dependency mismatch.

Arch: x86-64

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/322269554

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
Sourcing pytest-check-hook
Using pytestCheckPhase
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/4b3fifqgyk2c80i752qj55vz81bgy8yj-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/test/unit/test_represent_file_metadata.py"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/k6iy3afbjp3ssj0n9ds4y84ji2vxmdad-0001-fix-error-with-pytest-4.0.patch
patching file test/conftest.py
patching file test/integration/conftest.py
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing pypaBuildPhase
Setting PDM_BUILD_SCM_VERSION to 4.5.1
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
[1m* Getting build dependencies for wheel...[0m
[1m* Building wheel...[0m
 - Adding .pdm-build/b2-4.5.1.dist-info/METADATA -> b2-4.5.1.dist-info/METADATA
 - Adding .pdm-build/b2-4.5.1.dist-info/WHEEL -> b2-4.5.1.dist-info/WHEEL
 - Adding .pdm-build/b2-4.5.1.dist-info/entry_points.txt -> b2-4.5.1.dist-info/entry_points.txt
 - Adding .pdm-build/b2-4.5.1.dist-info/licenses/LICENSE -> b2-4.5.1.dist-info/licenses/LICENSE
 - Adding b2/LICENSE -> b2/LICENSE
 - Adding b2/__init__.py -> b2/__init__.py
 - Adding b2/_internal/__init__.py -> b2/_internal/__init__.py
 - Adding b2/_internal/_cli/__init__.py -> b2/_internal/_cli/__init__.py
 - Adding b2/_internal/_cli/arg_parser_types.py -> b2/_internal/_cli/arg_parser_types.py
 - Adding b2/_internal/_cli/argcompleters.py -> b2/_internal/_cli/argcompleters.py
 - Adding b2/_internal/_cli/autocomplete_cache.py -> b2/_internal/_cli/autocomplete_cache.py
 - Adding b2/_internal/_cli/autocomplete_install.py -> b2/_internal/_cli/autocomplete_install.py
 - Adding b2/_internal/_cli/b2api.py -> b2/_internal/_cli/b2api.py
 - Adding b2/_internal/_cli/b2args.py -> b2/_internal/_cli/b2args.py
 - Adding b2/_internal/_cli/const.py -> b2/_internal/_cli/const.py
 - Adding b2/_internal/_cli/obj_dumps.py -> b2/_internal/_cli/obj_dumps.py
 - Adding b2/_internal/_cli/obj_loads.py -> b2/_internal/_cli/obj_loads.py
 - Adding b2/_internal/_cli/shell.py -> b2/_internal/_cli/shell.py
 - Adding b2/_internal/_utils/__init__.py -> b2/_internal/_utils/__init__.py
 - Adding b2/_internal/_utils/uri.py -> b2/_internal/_utils/uri.py
 - Adding b2/_internal/arg_parser.py -> b2/_internal/arg_parser.py
 - Adding b2/_internal/b2v3/__init__.py -> b2/_internal/b2v3/__init__.py
 - Adding b2/_internal/b2v3/__main__.py -> b2/_internal/b2v3/__main__.py
 - Adding b2/_internal/b2v3/registry.py -> b2/_internal/b2v3/registry.py
 - Adding b2/_internal/b2v3/rm.py -> b2/_internal/b2v3/rm.py
 - Adding b2/_internal/b2v3/sync.py -> b2/_internal/b2v3/sync.py
 - Adding b2/_internal/b2v4/__init__.py -> b2/_internal/b2v4/__init__.py
 - Adding b2/_internal/b2v4/__main__.py -> b2/_internal/b2v4/__main__.py
 - Adding b2/_internal/b2v4/registry.py -> b2/_internal/b2v4/registry.py
 - Adding b2/_internal/class_registry.py -> b2/_internal/class_registry.py
 - Adding b2/_internal/console_tool.py -> b2/_internal/console_tool.py
 - Adding b2/_internal/json_encoder.py -> b2/_internal/json_encoder.py
 - Adding b2/_internal/version.py -> b2/_internal/version.py
 - Adding b2/_internal/version_listing.py -> b2/_internal/version_listing.py
 - Adding b2-4.5.1.dist-info/RECORD -> b2-4.5.1.dist-info/RECORD
[1m[92mSuccessfully built [4mb2-4.5.1-py3-none-any.whl[0m[1m[92m[0m
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/b2-4.5.1...OK
Repacking wheel as ./b2-4.5.1-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for b2-4.5.1-py3-none-any.whl
  - docutils<0.22,>=0.18.1 not satisfied by version 0.22.4
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.10, NixOS, 26.05 (Yarara), 26.05.20260213.a82ccc3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/4ggd0kb8as38xa0kr730qpnsa89df0x7-source`

### Notify maintainers

@hrdinka

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/494282
