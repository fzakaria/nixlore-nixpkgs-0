From: "nwf" <nwf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fetchurl: possible infinite recursion through cacert
Date: Tue, 31 Mar 2026 04:26:12 +0000
Message-ID: <505179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505179
X-GitHub-Login: nwf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

I am attempting to add a patch to `pkgs/by-name/ne/newlib/package.nix` and do not yet know its hash (well, let's pretend).  So I go add the `fetchurl` invocation to the list of patches and set `hash = lib.fakeHash`.  So far, so good.  I am also doing this in a (thus far unsuccessful, but that's beside the point) attempt to get a cross-compilation shell environment for `arm-embedded`.  Unfortunately, the combination of the patched `nixpkgs`, the `nix-2.31.3` interpreter, and an attempt to evaluate `pkgs.pkgsCross.arm-embedded.newlib-nano` results in the world going pear shaped:
```
       error: infinite recursion encountered
       at /dozer/nwf/src/nixos/nixpkgs/pkgs/build-support/fetchurl/default.nix:318:12:
          317|         then
          318|           "${cacert}/etc/ssl/certs/ca-bundle.crt"
             |            ^
          319|         else
```

### Steps to reproduce

Patch `master` thus:
```diff
diff --git a/pkgs/by-name/ne/newlib/package.nix b/pkgs/by-name/ne/newlib/package.nix
index c7b3ccbe8a85..06bf24329751 100644
--- a/pkgs/by-name/ne/newlib/package.nix
+++ b/pkgs/by-name/ne/newlib/package.nix
@@ -31,6 +31,11 @@ stdenvNoLibc.mkDerivation (finalAttrs: {
       url = "https://sourceware.org/git/?p=newlib-cygwin.git;a=patch;h=351842d55ee50fab672818b72f2c6bf3be1772bd;hp=4a1144dc540423b422dbec27eb433bc7dc725ae8";
       hash = "sha256-GMx9nQKJEnXbA5HFczp3xjrrU94j1oXq4lIjEf0um9Y=";
     })
+    (fetchpatch {
+      name = "0003-newlib-fix-porting-texi.patch";
+      url = "https://sourceware.org/git/?p=newlib-cygwin.git;a=patch;h=f43cd384d0f124e51de86374bd97ce08d6fdc82e";
+      hash = lib.fakeHash;
+    })
   ]
   ++ lib.optionals nanoizeNewlib [
     # https://bugs.gentoo.org/723756
```
And then attempt to evaluate...
| → with ↓                  | `pkgs.newlib-nano` | `pkgs.pkgsCross.arm-embedded.newlib-nano` |
| ------------------------- | ------------------ | ----------------------------------------- |
| `lix-2.96.0-pre-20260317` | OK                 | OK                                        |
| `nix-2.31.3`              | OK                 | infinite recursion                        |

### Expected behaviour

Successful evaluation?  Lack of divergence on `nix`-the-language semantics between cppnix and lix?

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

To work around this issue, it suffices to supply basically any other hash (correct or not!) in the patch above, because https://github.com/NixOS/nixpkgs/blob/eb22156503b59b106d3792a7bd7d006c85b005ac/pkgs/build-support/fetchurl/default.nix#L308-L320 is looking specifically for some particular fake ones.  In particular, supplying the correct hash, thus, will result in derivations completing successfully.
```
diff --git a/pkgs/by-name/ne/newlib/package.nix b/pkgs/by-name/ne/newlib/package.nix
index c7b3ccbe8a85..f722d6678296 100644
--- a/pkgs/by-name/ne/newlib/package.nix
+++ b/pkgs/by-name/ne/newlib/package.nix
@@ -31,6 +31,11 @@ stdenvNoLibc.mkDerivation (finalAttrs: {
       url = "https://sourceware.org/git/?p=newlib-cygwin.git;a=patch;h=351842d55ee50fab672818b72f2c6bf3be1772bd;hp=4a1144dc540423b422dbec27eb433bc7dc725ae8";
       hash = "sha256-GMx9nQKJEnXbA5HFczp3xjrrU94j1oXq4lIjEf0um9Y=";
     })
+    (fetchpatch {
+      name = "0003-newlib-fix-porting-texi.patch";
+      url = "https://sourceware.org/git/?p=newlib-cygwin.git;a=patch;h=f43cd384d0f124e51de86374bd97ce08d6fdc82e";
+      hash = "sha256-02VooJZLm38eSG7rDoMsRe/gll+5lyh03Hs3VKuGhSo=";
+    })
   ]
   ++ lib.optionals nanoizeNewlib [
     # https://bugs.gentoo.org/723756
```

-----

This issue is sort of related to #428266, in that overriding the `cacert` parameter to `fetchurl` thusly will result in `nix-2.31.3` also evaluating `pkgs.pkgsCross.arm-embedded.newlib-nano` successfully:
```
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2b9c723ffd38..6c652ec68cc9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -590,7 +590,7 @@ with pkgs;
     else
       makeOverridable (import ../build-support/fetchurl) {
         inherit lib stdenvNoCC buildPackages;
-        inherit cacert;
+        inherit (buildPackages) cacert;
         inherit (config) hashedMirrors rewriteURL;
         curl = buildPackages.curlMinimal.override (old: rec {
           # break dependency cycles
```

I sort of think that `lix` is right, here, in that the above patch is modifying the `else` branch of https://github.com/NixOS/nixpkgs/blob/eb22156503b59b106d3792a7bd7d006c85b005ac/pkgs/top-level/all-packages.nix#L586-L594, in which `stdenv.buildPlatform == stdenv.hostPlatform`, and so I expect the `inherit` to operate in a world where `buildPackages` _is_ `hostPackages` and _is_ the package set currently being defined, but perhaps I am missing something about how all this splicing works.

### System metadata

 - system: `"powerpc64le-linux"`
 - host os: `Linux 6.12.17-powerpc64le-64k, NixOS, 26.05 (Yarara), 26.05pre-git`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/dozer/nwf/src/nixos/nixpkgs`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/505179
