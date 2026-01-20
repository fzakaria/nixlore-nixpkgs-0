From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unreproducible Package: python3Packages.contourpy
Date: Tue, 20 Jan 2026 23:03:07 +0000
Message-ID: <482107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/482107
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs Revision

e4bae1bd10c9

### Introduction

Building **python3Packages.contourpy** multiple times does not yield bit-by-bit identical
results, complicating the detection of Continuous Integration (CI) breaches. For
more information on this issue, visit [reproducible-builds.org](https://reproducible-builds.org/).

Fixing bit-by-bit reproducibility also has additional advantages, such as
avoiding hard-to-reproduce bugs, making content-addressed storage more effective
and reducing rebuilds in such systems.

### Steps to reproduce

### 1. Build the package

This step will build the package. Specific arguments are passed to the command
to keep the build artifacts so we can compare them in case of differences.

Execute the following command:
```
nix-build '<nixpkgs>' -A python3Packages.contourpy && nix-build '<nixpkgs>' -A python3Packages.contourpy --check --keep-failed
```
Or using the new command line style:
```
nix build nixpkgs#python3Packages.contourpy && nix build nixpkgs#python3Packages.contourpy --rebuild --keep-failed
```
### 2. Compare the build artifacts

If the previous command completes successfully, no differences were found and
there's nothing to do, builds are reproducible.
If it terminates with the error message `error: derivation '<X>' may not be
deterministic: output '<Y>' differs from '<Z>'`, use `diffoscope` to investigate
the discrepancies between the two build outputs. You may need to add the
`--exclude-directory-metadata recursive` option to ignore files and directories
metadata (*e.g. timestamp*) differences.
```
nix run nixpkgs#diffoscopeMinimal -- --exclude-directory-metadata recursive <Y> <Z>
```
### 3. Examine the build log

To examine the build log, use:
```
nix-store --read-log $(nix-instantiate '<nixpkgs>' -A python3Packages.contourpy)
```
Or with the new command line style:
```
nix log $(nix path-info --derivation nixpkgs#python3Packages.contourpy)
```
### Diffoscope log
```console
--- /nix/store/clygvrpbxjy70bninq77kdwmbc01f4zm-python3.13-contourpy-1.3.3
+++ /nix/store/clygvrpbxjy70bninq77kdwmbc01f4zm-python3.13-contourpy-1.3.3.check/
│   --- /nix/store/clygvrpbxjy70bninq77kdwmbc01f4zm-python3.13-contourpy-1.3.3/lib
├── +++ /nix/store/clygvrpbxjy70bninq77kdwmbc01f4zm-python3.13-contourpy-1.3.3.check/lib
│ │   --- /nix/store/clygvrpbxjy70bninq77kdwmbc01f4zm-python3.13-contourpy-1.3.3/lib/python3.13
│ ├── +++ /nix/store/clygvrpbxjy70bninq77kdwmbc01f4zm-python3.13-contourpy-1.3.3.check/lib/python3.13
│ │ │   --- /nix/store/clygvrpbxjy70bninq77kdwmbc01f4zm-python3.13-contourpy-1.3.3/lib/python3.13/site-packages
│ │ ├── +++ /nix/store/clygvrpbxjy70bninq77kdwmbc01f4zm-python3.13-contourpy-1.3.3.check/lib/python3.13/site-packages
│ │ │ │   --- /nix/store/clygvrpbxjy70bninq77kdwmbc01f4zm-python3.13-contourpy-1.3.3/lib/python3.13/site-packages/contourpy
│ │ │ ├── +++ /nix/store/clygvrpbxjy70bninq77kdwmbc01f4zm-python3.13-contourpy-1.3.3.check/lib/python3.13/site-packages/contourpy
│ │ │ │ │   --- /nix/store/clygvrpbxjy70bninq77kdwmbc01f4zm-python3.13-contourpy-1.3.3/lib/python3.13/site-packages/contourpy/util
│ │ │ │ ├── +++ /nix/store/clygvrpbxjy70bninq77kdwmbc01f4zm-python3.13-contourpy-1.3.3.check/lib/python3.13/site-packages/contourpy/util
│ │ │ │ │ │   --- /nix/store/clygvrpbxjy70bninq77kdwmbc01f4zm-python3.13-contourpy-1.3.3/lib/python3.13/site-packages/contourpy/util/__pycache__
│ │ │ │ │ ├── +++ /nix/store/clygvrpbxjy70bninq77kdwmbc01f4zm-python3.13-contourpy-1.3.3.check/lib/python3.13/site-packages/contourpy/util/__pycache__
│ │ │ │ │ │ │   --- /nix/store/clygvrpbxjy70bninq77kdwmbc01f4zm-python3.13-contourpy-1.3.3/lib/python3.13/site-packages/contourpy/util/__pycache__/_build_config.cpython-313.opt-1.pyc
│ │ │ │ │ │ ├── +++ /nix/store/clygvrpbxjy70bninq77kdwmbc01f4zm-python3.13-contourpy-1.3.3.check/lib/python3.13/site-packages/contourpy/util/__pycache__/_build_config.cpython-313.opt-1.pyc
│ │ │ │ │ │ │ ├── Python bytecode
│ │ │ │ │ │ │ │ @@ -1,4 +1,4 @@
│ │ │ │ │ │ │ │  magic:    0xf30d0d0a
│ │ │ │ │ │ │ │ -moddate:  0x867a6eaa (Tue Aug 10 12:37:26 2060 UTC)
│ │ │ │ │ │ │ │ -files sz: 283821094
│ │ │ │ │ │ │ │ +moddate:  0xf84623b5 (Tue Apr 20 11:20:24 2066 UTC)
│ │ │ │ │ │ │ │ +files sz: 1074698452
│ │ │ │ │ │ │ │  code:     starts at offset 16 (size: 2076 bytes)
│ │ │ │ │ │ │   --- /nix/store/clygvrpbxjy70bninq77kdwmbc01f4zm-python3.13-contourpy-1.3.3/lib/python3.13/site-packages/contourpy/util/__pycache__/_build_config.cpython-313.pyc
│ │ │ │ │ │ ├── +++ /nix/store/clygvrpbxjy70bninq77kdwmbc01f4zm-python3.13-contourpy-1.3.3.check/lib/python3.13/site-packages/contourpy/util/__pycache__/_build_config.cpython-313.pyc
│ │ │ │ │ │ │ ├── Python bytecode
│ │ │ │ │ │ │ │ @@ -1,4 +1,4 @@
│ │ │ │ │ │ │ │  magic:    0xf30d0d0a
│ │ │ │ │ │ │ │ -moddate:  0x867a6eaa (Tue Aug 10 12:37:26 2060 UTC)
│ │ │ │ │ │ │ │ -files sz: 283821094
│ │ │ │ │ │ │ │ +moddate:  0xf84623b5 (Tue Apr 20 11:20:24 2066 UTC)
│ │ │ │ │ │ │ │ +files sz: 1074698452
│ │ │ │ │ │ │ │  code:     starts at offset 16 (size: 2076 bytes)
│ │ │ │ │ │   --- /nix/store/clygvrpbxjy70bninq77kdwmbc01f4zm-python3.13-contourpy-1.3.3/lib/python3.13/site-packages/contourpy/util/_build_config.py
│ │ │ │ │ ├── +++ /nix/store/clygvrpbxjy70bninq77kdwmbc01f4zm-python3.13-contourpy-1.3.3.check/lib/python3.13/site-packages/contourpy/util/_build_config.py
│ │ │ │ │ │ @@ -22,20 +22,20 @@
│ │ │ │ │ │          contourpy_version="1.3.3",
│ │ │ │ │ │          meson_version="1.9.1",
│ │ │ │ │ │          mesonpy_version="0.18.0",
│ │ │ │ │ │          pybind11_version="3.0.1",
│ │ │ │ │ │  
│ │ │ │ │ │          # Misc meson settings
│ │ │ │ │ │          meson_backend="ninja",
│ │ │ │ │ │ +        build_dir=r"/build/source/.mesonpy-bi10mnp0/lib/contourpy/util",
│ │ │ │ │ │ -        build_dir=r"/build/source/.mesonpy-65ga2mk9/lib/contourpy/util",
│ │ │ │ │ │          source_dir=r"/build/source/lib/contourpy/util",
│ │ │ │ │ │          cross_build="False",
│ │ │ │ │ │  
│ │ │ │ │ │          # Build options
│ │ │ │ │ │ +        build_options=r"-Dbuildtype=release -Db_ndebug=if-release -Db_vscrt=md -Dvsenv=True --native-file=/build/source/.mesonpy-bi10mnp0/meson-python-native-file.ini",
│ │ │ │ │ │ -        build_options=r"-Dbuildtype=release -Db_ndebug=if-release -Db_vscrt=md -Dvsenv=True --native-file=/build/source/.mesonpy-65ga2mk9/meson-python-native-file.ini",
│ │ │ │ │ │          buildtype="release",
│ │ │ │ │ │          cpp_std="c++17",
│ │ │ │ │ │          debug="False",
│ │ │ │ │ │          optimization="3",
│ │ │ │ │ │          vsenv="True",
│ │ │ │ │ │          b_ndebug="if-release",
│ │ │ │ │ │          b_vscrt="from_buildtype",
│ │ │ │   --- /nix/store/clygvrpbxjy70bninq77kdwmbc01f4zm-python3.13-contourpy-1.3.3/lib/python3.13/site-packages/contourpy-1.3.3.dist-info
│ │ │ ├── +++ /nix/store/clygvrpbxjy70bninq77kdwmbc01f4zm-python3.13-contourpy-1.3.3.check/lib/python3.13/site-packages/contourpy-1.3.3.dist-info
│ │ │ │ │   --- /nix/store/clygvrpbxjy70bninq77kdwmbc01f4zm-python3.13-contourpy-1.3.3/lib/python3.13/site-packages/contourpy-1.3.3.dist-info/RECORD
│ │ │ │ ├── +++ /nix/store/clygvrpbxjy70bninq77kdwmbc01f4zm-python3.13-contourpy-1.3.3.check/lib/python3.13/site-packages/contourpy-1.3.3.dist-info/RECORD
│ │ │ │ │ @@ -16,9 +16,9 @@
│ │ │ │ │  contourpy/util/__init__.py,sha256=eVhJ_crOHL7nkG4Kb0dOo7NL4WHMy_Px665aAN_3d-8,118
│ │ │ │ │  contourpy/util/bokeh_renderer.py,sha256=vSQcq_3zIQWj1E8qoM2j3sI7XlBFJcam9axuhfZle4I,13836
│ │ │ │ │  contourpy/util/bokeh_util.py,sha256=wc-S3ewBUYWyIkEv9jkhFySIergjLQl4Z0UEVnE0HhA,2804
│ │ │ │ │  contourpy/util/data.py,sha256=-7SSGMLX_gN-1H2JzpNSEB_EcEF_uMtYdOo_ePRIcg8,2586
│ │ │ │ │  contourpy/util/mpl_renderer.py,sha256=dhPhSMKwVuFneNGZuBIgXCp9YjffqHpUyPG5C-T-5tU,20092
│ │ │ │ │  contourpy/util/mpl_util.py,sha256=0Jz5f-aA9XMWlpO2pDnHbkVgxIiw4SY_ysxf_gACWEo,3452
│ │ │ │ │  contourpy/util/renderer.py,sha256=8CBHzPmVsFPfqsWxqrxGBhqFpJhVeFHFeDzVXAgT8Fc,5118
│ │ │ │ │ -contourpy/util/_build_config.py,sha256=i43ZvkXot4pMYgpeWZFJZ0wwMFF3zRomdLGkBMWTjXA,1902
│ │ │ │ │ +contourpy/util/_build_config.py,sha256=qItPW8DvudWU8vFatR5FusX-MAtyqARTyITr5RkJKaE,1902
│ │ │ │ │  contourpy-1.3.3.dist-info/RECORD,,
```
### Notify maintainers

This package is sadly unmaintained. Perhaps the maintainers of matplotlib, which depends on this package, could help: @lovek323 @veprbl

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%226.topic%3A+reproducible+builds%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/482107
