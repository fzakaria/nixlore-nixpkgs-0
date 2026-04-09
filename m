From: "stefanboca" <stefanboca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cuda_compat: incorrectly marked as unavailable on cuda 13.1 and 13.2
Date: Thu, 09 Apr 2026 04:59:58 +0000
Message-ID: <508182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508182
X-GitHub-Login: stefanboca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

`cudaPackages_13_{1,2}.cuda_compat.meta.available` is false, despite the manifests containing entries for `linux-x86_64` and `linux-sbsa`.

### Steps to reproduce

`nix eval --impure --expr '(import ./. {config.allowUnfree=true; system="x86_64-linux";}).cudaPackages_13_1.cuda_compat.meta.available'`

### Expected behaviour

cuda_compat is available with cuda 13.1 and 13.2

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

 The manifest specifies `cuda_variant` in a `major.minor` format, whereas nixpkgs [expects](https://github.com/NixOS/nixpkgs/blob/48d43384e7186873b459380388f983319194709a/pkgs/development/cuda-modules/_cuda/lib/cuda.nix#L103) `cuda_variant` to contain only the major version component.

For now I've managed to work around the issue with this janky patch, but I'm sure there's a better way of handling this.
```diff
--- a/pkgs/development/cuda-modules/buildRedist/default.nix
+++ b/pkgs/development/cuda-modules/buildRedist/default.nix
@@ -68,9 +68,6 @@
     "output" + toUpper (substring 0 1 output) + substring 1 (stringLength output - 1) output;
 
   getSupportedReleases =
-    let
-      desiredCudaVariant = _mkCudaVariant cudaMajorVersion;
-    in
     release:
     # Always show preference to the "source", then "linux-all" redistSystem if they are available, as they are
     # the most general.
@@ -85,6 +82,11 @@
     else
       let
         hasCudaVariants = release ? cuda_variant;
+        desiredCudaVariant =
+          if hasCudaVariants && (lib.hasInfix "." (lib.head release.cuda_variant)) then
+            "cuda${lib.versions.majorMinor cudaMajorMinorVersion}"
+          else
+            _mkCudaVariant cudaMajorVersion;
       in
       foldlAttrs (
         acc: name: value:
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.11, NixOS, 26.05 (Yarara), 26.05.20260405.68d8aa3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.4`
 - nixpkgs: `/nix/store/vw0ckvq56dxkyb8bgfkpigsbj957kami-source`

### Notify maintainers

@ConnorBaker @GaetanLepage @SomeoneSerge @YorikSar @samuela @prusnak

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/508182
