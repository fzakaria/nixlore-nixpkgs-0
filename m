From: "bmillwood" <bmillwood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: vllm due to missing `torch==2.6.0`
Date: Mon, 25 Aug 2025 17:27:32 +0000
Message-ID: <436825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436825
X-GitHub-Login: bmillwood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Steps to reproduce

I don't think any special steps are needed -- e.g. I tried `nix-shell -p vllm` on the latest nixos-25.05 and that was enough.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/304357701/nixlog/3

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
unpacking source archive /nix/store/waaxf332mf6lw4hccz09f567r1x1ijpx-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/vllm/worker/xpu_worker.py"
Running phase: patchPhase
applying patch /nix/store/rgygdazkdpmg5kf5nxg3v6igra4l8wxf-0002-setup.py-nix-support-respect-cmakeFlags.patch
patching file setup.py
Hunk #1 succeeded at 18 with fuzz 2 (offset 3 lines).
Hunk #2 succeeded at 156 with fuzz 2 (offset -12 lines).
applying patch /nix/store/2rcbrlj5rhmx6kz64jj1kwpfqsi80idr-0003-propagate-pythonpath.patch
patching file vllm/model_executor/models/registry.py
Hunk #1 succeeded at 566 (offset 45 lines).
applying patch /nix/store/x24k237h6frqbp4l8fgsq3rcxvwa9i5v-0004-drop-lsmod.patch
patching file setup.py
Hunk #1 succeeded at 424 (offset 84 lines).
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Setting SETUPTOOLS_SCM_PRETEND_VERSION to 0.8.3
Including all tracked files automatically
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
/nix/store/62bmzail90bb47vcp7kr4w28lckn7mf4-python3.12-setuptools-78.1.1/lib/python3.12/site-packages/setuptools/config/_apply_pyprojecttoml.py:82: SetuptoolsDeprecationWarning: `project.license` as a TOML table is deprecated
!!

        ********************************************************************************
        Please use a simple string containing a SPDX expression for `project.license`. You can also use `project.license-files`. (Both options available on setuptools>=77.0.0).

        By 2026-Feb-18, you need to update your project and remove deprecated calls
        or your builds will no longer be supported.

        See https://packaging.python.org/en/latest/guides/writing-pyproject-toml/#license for details.
        ********************************************************************************

!!
  corresp(dist, value, root_dir)
/nix/store/62bmzail90bb47vcp7kr4w28lckn7mf4-python3.12-setuptools-78.1.1/lib/python3.12/site-packages/setuptools/config/_apply_pyprojecttoml.py:61: SetuptoolsDeprecationWarning: License classifiers are deprecated.
!!

        ********************************************************************************
        Please consider removing the following classifiers in favor of a SPDX license expression:

        License :: OSI Approved :: Apache Software License

        See https://packaging.python.org/en/latest/guides/writing-pyproject-toml/#license for details.
        ********************************************************************************

!!
  dist._finalize_license_expression()
/nix/store/62bmzail90bb47vcp7kr4w28lckn7mf4-python3.12-setuptools-78.1.1/lib/python3.12/site-packages/setuptools/dist.py:759: SetuptoolsDeprecationWarning: License classifiers are deprecated.
!!

        ********************************************************************************
        Please consider removing the following classifiers in favor of a SPDX license expression:

        License :: OSI Approved :: Apache Software License

        See https://packaging.python.org/en/latest/guides/writing-pyproject-toml/#license for details.
        ********************************************************************************

!!
  self._finalize_license_expression()
running egg_info
creating vllm.egg-info
writing vllm.egg-info/PKG-INFO
writing dependency_links to vllm.egg-info/dependency_links.txt
writing entry points to vllm.egg-info/entry_points.txt
writing requirements to vllm.egg-info/requires.txt
writing top-level names to vllm.egg-info/top_level.txt
writing manifest file 'vllm.egg-info/SOURCES.txt'
reading manifest file 'vllm.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
adding license file 'LICENSE'
writing manifest file 'vllm.egg-info/SOURCES.txt'

ERROR Missing dependencies:
        torch==2.6.0
```

### Additional context

It looks like the version of `vllm` in `nixos-25.05` is `0.8.3` ([permalink](https://github.com/NixOS/nixpkgs/blob/b1b3291469652d5a2edb0becc4ef0246fff97a7c/pkgs/development/python-modules/vllm/default.nix#L231)), which depends on PyTorch 2.6.0 ([ref](https://github.com/vllm-project/vllm/blob/v0.8.3/pyproject.toml#L9)).

I'm not quite sure how PyTorch packaging in nixpkgs works, but it looks like there's a `source` directory at version [2.7.0](https://github.com/NixOS/nixpkgs/blob/b1b3291469652d5a2edb0becc4ef0246fff97a7c/pkgs/development/python-modules/torch/source/default.nix#L271) and a `bin` directory, also at [2.7.0](https://github.com/NixOS/nixpkgs/blob/b1b3291469652d5a2edb0becc4ef0246fff97a7c/pkgs/development/python-modules/torch/bin/default.nix#L38).

- Unstable is on 0.9.1 which does support pytorch 2.7.0, but appears to have its own problems: #429117 

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.43, NixOS, 25.05 (Warbler), 25.05.git.b1b329146965`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `""`
 - channels(ben): `""`
 - nixpkgs: `/etc/nixos/nixpkgs`

(see https://discourse.nixos.org/t/how-i-use-neither-channels-nor-flakes-to-manage-my-nixpkgs-version/55229/2 if you're confused by the lack of channels)

### Notify maintainers

@happysalada @CertainLach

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
GitHub: https://github.com/NixOS/nixpkgs/issues/436825
