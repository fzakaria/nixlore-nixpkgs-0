From: "todork" <todork@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kicad:Kikit fails to build again
Date: Fri, 24 Jul 2026 09:05:47 +0000
Message-ID: <545160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545160
X-GitHub-Login: todork
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

build fails with log:
```
Successfully built kikit-0+unknown-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for kikit-0+unknown-py3-none-any.whl
Finished executing pythonRuntimeDepsCheck
Running phase: installPhase
Executing pypaInstallPhase
Successfully installed kikit-0+unknown-py3-none-any.whl
Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/ij81m7s30zpf0zc6iqcfph5s2d8kpfb9-kikit-1.8.0
checking for references to /build/ in /nix/store/ij81m7s30zpf0zc6iqcfph5s2d8kpfb9-kikit-1.8.0...
patching script interpreter paths in /nix/store/ij81m7s30zpf0zc6iqcfph5s2d8kpfb9-kikit-1.8.0
stripping (with command strip and flags -S -p) in  /nix/store/ij81m7s30zpf0zc6iqcfph5s2d8kpfb9-kikit-1.8.0/lib /nix/store/ij81m7s30zpf0zc6iqcfph5s2d8kpfb9-kikit-1.8.0/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/6jl4h1rs59xx9pvl97shrlhwq1dabp8g-kikit-1.8.0-dist
checking for references to /build/ in /nix/store/6jl4h1rs59xx9pvl97shrlhwq1dabp8g-kikit-1.8.0-dist...
patching script interpreter paths in /nix/store/6jl4h1rs59xx9pvl97shrlhwq1dabp8g-kikit-1.8.0-dist
Rewriting #!/nix/store/rgnappqqc5vbq60gza5fflyk84sylwl6-python3-3.14.6/bin/python3.14 to #!/nix/store/rgnappqqc5vbq60gza5fflyk84sylwl6-python3-3.14.6
wrapping `/nix/store/ij81m7s30zpf0zc6iqcfph5s2d8kpfb9-kikit-1.8.0/bin/kikit'...
Rewriting #!/nix/store/rgnappqqc5vbq60gza5fflyk84sylwl6-python3-3.14.6/bin/python3.14 to #!/nix/store/rgnappqqc5vbq60gza5fflyk84sylwl6-python3-3.14.6
wrapping `/nix/store/ij81m7s30zpf0zc6iqcfph5s2d8kpfb9-kikit-1.8.0/bin/kikit-info'...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
Executing versionCheckPhase
Successfully managed to find version 1.8.0 in the output of the command /nix/store/ij81m7s30zpf0zc6iqcfph5s2d8kpfb9-kikit-1.8.0/bin/kikit --version
kikit, version 1.8.0
Finished versionCheckPhase
setting known thread variables to default: 1
 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 BLIS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 NUMBA_NUM_THREADS=1 NUMEXPR_NUM_THREADS=1
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: kikit
Running phase: pythonMetadataCheckPhase
Executing pythonMetadataCheckPhase
The 'kikit' derivation has version '1.8.0' but .dist-info/METADATA specifies version '0+unknown'.
This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}.
Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation's version.
error: Cannot build '/nix/store/n15r7nf8k0ch50h2s8ry4vhfhrw7wdvk-kikit-1.8.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/6jl4h1rs59xx9pvl97shrlhwq1dabp8g-kikit-1.8.0-dist
         /nix/store/ij81m7s30zpf0zc6iqcfph5s2d8kpfb9-kikit-1.8.0
error: Cannot build '/nix/store/lnfc47ac75p4wcc5i0v0sfbcxbv0iva8-kicadaddon-kikit-1.8.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/g6zrvqb3vikwgim8arjlma8xn15jphis-kicadaddon-kikit-1.8.0
error: Cannot build '/nix/store/60ad0v45lz3ax0c1zqi7l97l7ik5awi6-kicad-10.0.4.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/6lx8q3faxy8mhhmihjyqc43m2098rgdb-kicad-10.0.4
error: Cannot build '/nix/store/psb32ksxazwhy21084dc89qksw8x43a7-system-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/hbp9x7m02mzdan59hxx5wa1d70ajhdsj-system-path
error: Cannot build '/nix/store/h91gbjvif4ajc06rxbx7x4nkf32gna3l-nixos-system-nixos-26.11pre1040357.e2587caef70c.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/gmrai4xybxk8za6jbjiz4qrk7b757p8i-nixos-system-nixos-26.11pre1040357.e2587caef70c
Command 'nix-build '<nixpkgs/nixos>' --attr config.system.build.toplevel --no-out-link' returned non-zero exit status 100.

```
### Steps to reproduce

in /etc/nixos/configuration.nix I have the directive:
```
 environment.systemPackages = with pkgs; [
    #kikit
    #kicad
    (kicad.override {
      addons = [kicadAddons.kikit kicadAddons.kikit-library ];
    })
    ......
];
```
### Expected behaviour

build succeeds

### Screenshots

_No response_

### Relevant log output
```console
Successfully built kikit-0+unknown-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for kikit-0+unknown-py3-none-any.whl
Finished executing pythonRuntimeDepsCheck
Running phase: installPhase
Executing pypaInstallPhase
Successfully installed kikit-0+unknown-py3-none-any.whl
Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/ij81m7s30zpf0zc6iqcfph5s2d8kpfb9-kikit-1.8.0
checking for references to /build/ in /nix/store/ij81m7s30zpf0zc6iqcfph5s2d8kpfb9-kikit-1.8.0...
patching script interpreter paths in /nix/store/ij81m7s30zpf0zc6iqcfph5s2d8kpfb9-kikit-1.8.0
stripping (with command strip and flags -S -p) in  /nix/store/ij81m7s30zpf0zc6iqcfph5s2d8kpfb9-kikit-1.8.0/lib /nix/store/ij81m7s30zpf0zc6iqcfph5s2d8kpfb9-kikit-1.8.0/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/6jl4h1rs59xx9pvl97shrlhwq1dabp8g-kikit-1.8.0-dist
checking for references to /build/ in /nix/store/6jl4h1rs59xx9pvl97shrlhwq1dabp8g-kikit-1.8.0-dist...
patching script interpreter paths in /nix/store/6jl4h1rs59xx9pvl97shrlhwq1dabp8g-kikit-1.8.0-dist
Rewriting #!/nix/store/rgnappqqc5vbq60gza5fflyk84sylwl6-python3-3.14.6/bin/python3.14 to #!/nix/store/rgnappqqc5vbq60gza5fflyk84sylwl6-python3-3.14.6
wrapping `/nix/store/ij81m7s30zpf0zc6iqcfph5s2d8kpfb9-kikit-1.8.0/bin/kikit'...
Rewriting #!/nix/store/rgnappqqc5vbq60gza5fflyk84sylwl6-python3-3.14.6/bin/python3.14 to #!/nix/store/rgnappqqc5vbq60gza5fflyk84sylwl6-python3-3.14.6
wrapping `/nix/store/ij81m7s30zpf0zc6iqcfph5s2d8kpfb9-kikit-1.8.0/bin/kikit-info'...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
Executing versionCheckPhase
Successfully managed to find version 1.8.0 in the output of the command /nix/store/ij81m7s30zpf0zc6iqcfph5s2d8kpfb9-kikit-1.8.0/bin/kikit --version
kikit, version 1.8.0
Finished versionCheckPhase
setting known thread variables to default: 1
 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 BLIS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 NUMBA_NUM_THREADS=1 NUMEXPR_NUM_THREADS=1
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: kikit
Running phase: pythonMetadataCheckPhase
Executing pythonMetadataCheckPhase
The 'kikit' derivation has version '1.8.0' but .dist-info/METADATA specifies version '0+unknown'.
This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}.
Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation's version.
error: Cannot build '/nix/store/n15r7nf8k0ch50h2s8ry4vhfhrw7wdvk-kikit-1.8.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/6jl4h1rs59xx9pvl97shrlhwq1dabp8g-kikit-1.8.0-dist
         /nix/store/ij81m7s30zpf0zc6iqcfph5s2d8kpfb9-kikit-1.8.0
error: Cannot build '/nix/store/lnfc47ac75p4wcc5i0v0sfbcxbv0iva8-kicadaddon-kikit-1.8.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/g6zrvqb3vikwgim8arjlma8xn15jphis-kicadaddon-kikit-1.8.0
error: Cannot build '/nix/store/60ad0v45lz3ax0c1zqi7l97l7ik5awi6-kicad-10.0.4.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/6lx8q3faxy8mhhmihjyqc43m2098rgdb-kicad-10.0.4
error: Cannot build '/nix/store/psb32ksxazwhy21084dc89qksw8x43a7-system-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/hbp9x7m02mzdan59hxx5wa1d70ajhdsj-system-path
error: Cannot build '/nix/store/h91gbjvif4ajc06rxbx7x4nkf32gna3l-nixos-system-nixos-26.11pre1040357.e2587caef70c.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/gmrai4xybxk8za6jbjiz4qrk7b757p8i-nixos-system-nixos-26.11pre1040357.e2587caef70c
Command 'nix-build '<nixpkgs/nixos>' --attr config.system.build.toplevel --no-out-link' returned non-zero exit status 100.
```
### Additional context

_No response_

### System metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.4, NixOS, 26.11 (Zokor), 26.11pre1040357.e2587caef70c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/18k3q0fkiraiipk0fyx3kmz18ag7frji-nixos/nixos`
```
### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/545160
