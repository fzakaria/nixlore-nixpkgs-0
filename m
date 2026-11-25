From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] numkong: fix build on aarch64-linux
Date: Wed, 25 Nov 2026 15:40:59 +0000
Message-ID: <593137.patch.aeefe7a22d4f@nixpkgs.nixlore.dev>
In-Reply-To: <593137@nixpkgs.nixlore.dev>
References: <593137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593137/commits/aeefe7a22d4f66667f090cb9f3f9c87014806efe
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Opus 4.7
(cherry picked from commit 114d16b7f3a162bf2d5cb3355f66c4fd10741ddb)
---
 pkgs/by-name/nu/numkong/package.nix | 44 +++++++++++++++++++++++++----
 1 file changed, 39 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/nu/numkong/package.nix b/pkgs/by-name/nu/numkong/package.nix
index d5e723feed37..0d4bcd56a652 100644
--- a/pkgs/by-name/nu/numkong/package.nix
+++ b/pkgs/by-name/nu/numkong/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  applyPatches,
   cmake,
   fetchFromGitHub,
   stdenv,
@@ -17,12 +18,45 @@ stdenv.mkDerivation (finalAttrs: {
 
   __structuredAttrs = true;
   strictDeps = true;
+  # Patched via applyPatches so that usearch and python3Packages.numkong also easily get the fixes
+  src = applyPatches {
+    src = fetchFromGitHub {
+      owner = "ashvardanian";
+      repo = "NumKong";
+      tag = "v${finalAttrs.version}";
+      hash = "sha256-mOVb/p3TIRnrIgUJ2qh/r/T4WoiL4feb1khraR3cqBA=";
+    };
 
-  src = fetchFromGitHub {
-    owner = "ashvardanian";
-    repo = "NumKong";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-mOVb/p3TIRnrIgUJ2qh/r/T4WoiL4feb1khraR3cqBA=";
+    # Upstream wraps the SME headers with `#pragma GCC target("+sme…")`,
+    # but the function bodies also use plain SVE intrinsics like `svwhilelt_b16_u64` and `svld1_f32`.
+    # Clang treats `target("sme")` as implying streaming-SVE and accepts them; GCC doesn't,
+    # and refuses to compile with "requires ISA extension 'sve'".
+    postPatch = ''
+      for f in \
+        include/numkong/attention/sme.h \
+        include/numkong/dots/sme.h \
+        include/numkong/maxsim/sme.h \
+        include/numkong/spatials/sme.h ; do
+        substituteInPlace "$f" \
+          --replace-fail '#pragma GCC target("+sme")' \
+                         '#pragma GCC target("+sme+sve2+bf16+fp16")'
+      done
+      for f in \
+        include/numkong/dots/smebi32.h \
+        include/numkong/sets/smebi32.h ; do
+        substituteInPlace "$f" \
+          --replace-fail '#pragma GCC target("+sme2")' \
+                         '#pragma GCC target("+sme2+sve2+bf16+fp16")'
+      done
+      for f in \
+        include/numkong/curved/smef64.h \
+        include/numkong/dots/smef64.h \
+        include/numkong/spatials/smef64.h ; do
+        substituteInPlace "$f" \
+          --replace-fail '#pragma GCC target("+sme+sme-f64f64")' \
+                         '#pragma GCC target("+sme+sme-f64f64+sve2+bf16+fp16")'
+      done
+    '';
   };
 
   nativeBuildInputs = [ cmake ];
