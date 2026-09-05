From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3Packages.torch
Date: Sat, 05 Sep 2026 13:49:43 +0000
Message-ID: <560210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/560210
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

`nixpkgs.config.rocmSupport = true;` and build torch.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/344311684

### Relevant log output
```console
-- Generating CK kernel instances...
bash: /build/pytorch/aten/src/ATen/native/transformers/hip/flash_attn/ck/add_make_kernel_pt.sh: /bin/bash: bad interpreter: No such file or directory
CMake Error at aten/src/ATen/native/transformers/hip/flash_attn/ck/CMakeLists.txt:85 (message):
  CK Tile FMHA FAILED to change make_kernel to make_kernel_pt for the fwd
  pass
```
### Additional context

Patching the shebang fixes the obvious issue. It's unclear why that particular file is now broken as file and make invocation to call it are ~year old. Something in the build? configuration shifted from 2.12 -> 2.13 to invoke it.

Result of https://github.com/NixOS/nixpkgs/pull/533426
```diff
diff --git a/pkgs/development/python-modules/torch/source/default.nix b/pkgs/development/python-modules/torch/source/default.nix
index 13a39f523951..ba66325c0006 100644
--- a/pkgs/development/python-modules/torch/source/default.nix
+++ b/pkgs/development/python-modules/torch/source/default.nix
@@ -413,6 +413,9 @@ buildPythonPackage.override { inherit stdenv; } (finalAttrs: {
       --replace-fail \
         "#include <omp.h>" \
         '#include "${lib.getInclude llvmPackages.openmp}/include/omp.h"'
+  ''
+  + ''
+    patchShebangs aten/src/ATen/native/transformers/hip/flash_attn/ck/add_make_kernel_pt.sh
   '';

   # NOTE(@connorbaker): Though we do not disable Gloo or MPI when building with CUDA support, caution should be taken

```
### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.45, NixOS, 26.11 (Zokor), 26.11pre1067334.801bef6abd86`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"home-manager, nixos, nixos-hardware"`
 - nixpkgs: `/nix/store/6xj2vv19x702f7fvmyjizckwlw6i1fdd-nixos/nixos`

### Notify maintainers

cc @GaetanLepage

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
GitHub: https://github.com/NixOS/nixpkgs/issues/560210
