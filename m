From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3Packages.sphinx
Date: Sat, 12 Jul 2025 18:50:35 +0000
Message-ID: <424657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/424657
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce
```
nix build github:NixOS/nixpkgs/nixos-unstable#legacyPackages.aarch64-linux.python3Packages.sphinx --rebuild
```
### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output
```console
FAILED tests/test_extensions/test_ext_intersphinx_cache.py::test_load_mappings_cache_revert_update - OSError: [Errno 98] Address already in use
=========== 1 failed, 2278 passed, 32 skipped, 11 warnings in 26.82s ===========
error: builder for '/nix/store/x7ci55cdszrlkfgf36fzhkzzk1d56ww6-python3.13-sphinx-8.2.3.drv' failed with exit code 1;
       last 25 log lines:
       > SKIPPED [1] tests/test_directives/test_directives_no_typesetting.py:153: rst:directive does not support :no-index-entry: option
       > SKIPPED [1] tests/test_builders/test_build_latex.py:2041: not running latex, the required styles do not seem to be installed
       > SKIPPED [1] tests/test_builders/test_build_texinfo.py:39: <Skipped instance>
       > SKIPPED [1] tests/test_directives/test_directives_no_typesetting.py:153: cmdoption does not support :no-index-entry: option
       > SKIPPED [1] tests/test_directives/test_directives_no_typesetting.py:130: c:function does not support :no-index: option
       > SKIPPED [1] tests/test_directives/test_directives_no_typesetting.py:130: cpp:function does not support :no-index: option
       > SKIPPED [1] tests/test_directives/test_directives_no_typesetting.py:153: envvar does not support :no-index-entry: option
       > SKIPPED [1] tests/test_directives/test_directives_no_typesetting.py:114: c:function does not support :no-index: option
       > SKIPPED [1] tests/test_directives/test_directives_no_typesetting.py:114: cpp:function does not support :no-index: option
       > SKIPPED [1] tests/test_extensions/test_ext_math.py:31: Requires dvipng" binary
       > SKIPPED [1] tests/test_extensions/test_ext_math.py:58: Requires dvisvgm" binary
       > SKIPPED [1] tests/test_extensions/test_ext_math.py:85: Requires dvisvgm" binary
       > SKIPPED [1] tests/test_extensions/test_ext_graphviz.py:17: graphviz "dot" is not available
       > SKIPPED [1] tests/test_extensions/test_ext_graphviz.py:57: graphviz "dot" is not available
       > SKIPPED [1] tests/test_extensions/test_ext_imgconverter.py:32: image_converter "convert" is not available
       > SKIPPED [1] tests/test_extensions/test_ext_graphviz.py:128: graphviz "dot" is not available
       > SKIPPED [1] tests/test_extensions/test_ext_inheritance_diagram.py:286: graphviz "dot" is not available
       > SKIPPED [1] tests/test_extensions/test_ext_inheritance_diagram.py:271: graphviz "dot" is not available
       > SKIPPED [1] tests/test_extensions/test_ext_inheritance_diagram.py:24: graphviz "dot" is not available
       > SKIPPED [1] tests/test_extensions/test_ext_graphviz.py:156: graphviz "dot" is not available
       > SKIPPED [1] tests/test_extensions/test_ext_inheritance_diagram.py:162: graphviz "dot" is not available
       > SKIPPED [1] tests/test_extensions/test_ext_inheritance_diagram.py:212: graphviz "dot" is not available
       > SKIPPED [1] tests/test_util/test_util_i18n.py:112: Local time zone is GMT
       > FAILED tests/test_extensions/test_ext_intersphinx_cache.py::test_load_mappings_cache_revert_update - OSError: [Errno 98] Address already in use
       > =========== 1 failed, 2278 passed, 32 skipped, 11 warnings in 26.82s ===========
       For full logs, run:
         nix log /nix/store/x7ci55cdszrlkfgf36fzhkzzk1d56ww6-python3.13-sphinx-8.2.3.drv
```
### Additional context

Hydra already has this build cached. But the build failure reproduces for me 100% of the time

### System metadata
```
[arian@nixos:~/Projects/nixpkgs]$ nix-info 
system: "aarch64-linux", multi-user?: yes, version: nix-env (Nix) 2.28.3, nixpkgs: /nix/store/yhc8a0a2mvbp8fp53l57i3d5cnz735fc-source
```
### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/424657
