From: "octvs" <octvs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] papis: fix isbn importer by upstream patch
Date: Mon, 03 Aug 2026 12:10:31 +0000
Message-ID: <548778.c5166131134@nixpkgs.nixlore.dev>
In-Reply-To: <548778@nixpkgs.nixlore.dev>
References: <548778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548778#issuecomment-5166131134
X-GitHub-Login: octvs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @teto, sorry to ping again but the previous PR needs a follow up.

I bumped into this issue when I sat to use `papis` at work today, and noticed the missing relevant commit from upstream, hence I submitted this PR.

Although at this point, instead of adding another upstream commit as patch, the cleaner approach would be to target the build to the `44c6463` upstream, including all the patches. That would (hopefully) ensure any other edge cases that might have missed with my cherry-pick. Here is the diff for that approach
```diff
diff --git a/pkgs/development/python-modules/papis/default.nix b/pkgs/development/python-modules/papis/default.nix
index 4eb60b37b24d..2f86886d9563 100644
--- a/pkgs/development/python-modules/papis/default.nix
+++ b/pkgs/development/python-modules/papis/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch2,

   # build-system
   hatchling,
@@ -48,14 +47,14 @@

 buildPythonPackage (finalAttrs: {
   pname = "papis";
-  version = "0.15.0";
+  version = "0.15.0-unstable-2026-03-01";
   pyproject = true;

   src = fetchFromGitHub {
     owner = "papis";
     repo = "papis";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-G+ryUMBUEbGxUG+u2YwZbT04IAzOmajtIPXP12MaXsY=";
+    rev = "44c6463f79cbc3a09adb541ae7df4e00a194b86b";
+    hash = "sha256-GSVBdF61mVXhbi1W0ggjfQD2S2caHk9wqD65NmLdfuQ=";
   };

   build-system = [ hatchling ];
@@ -122,30 +121,12 @@ buildPythonPackage (finalAttrs: {
     "test_csl_style_download"
   ];

-  # Until a release >0.15.0 (that would already contain these commits)
-  patches = [
-    # Commit 44c6463: chore: move isbnlib to optional dependencies
-    (fetchpatch2 {
-      url = "https://github.com/papis/papis/commit/44c6463f79cbc3a09adb541ae7df4e00a194b86b.patch?full_index=1";
-      hash = "sha256-3E18cyzkiZsNvgH/X8dZu+3tGGpbBsaQ3nIoDuIYFqw=";
-    })
-    # Commit 7518e53: chore: remove isbn dependency
-    (fetchpatch2 {
-      url = "https://github.com/papis/papis/commit/7518e53e5d485e3cec1e202af6cb4921b9976b5b.patch?full_index=1";
-      hash = "sha256-iBqlvHfH+6fyhi2C7lpwI1O59DKrKp7p45x29kzPRR0=";
-    })
-    # Commit 15cae59: test: skip tests if missing isbnlib
-    (fetchpatch2 {
-      url = "https://github.com/papis/papis/commit/15cae5986ae9dec75c7d103757adbd73c39feb89.patch?full_index=1";
-      hash = "sha256-kuVZdOd+H99TinM7yAs7NJrfw7rOPyxDlSaT0P2NeC4=";
-    })
-  ];
-
   meta = {
     description = "Powerful command-line document and bibliography manager";
     mainProgram = "papis";
     homepage = "https://papis.readthedocs.io/";
-    changelog = "https://github.com/papis/papis/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    # Uncomment on next release (>v0.15.0) when src.tag is defined again
+    # changelog = "https://github.com/papis/papis/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [
       nico202
```
Relevant nixpkgs-review run:

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`
Commit: `c88cf5d246d29d30b862fe47969cc2d071593b01`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- papis (python314Packages.papis)
- python313Packages.papis

---

Both alternatives (the diff above, or the diff from PR) covers case for the error I faced, and building w/ them let's the importer run normally.

What do you think the best way to move forward?
