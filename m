From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shaka-packager: fix GCC15 build
Date: Wed, 14 Jan 2026 01:11:08 +0000
Message-ID: <479894.patch.0cd91c6640f5@nixpkgs.nixlore.dev>
In-Reply-To: <479894@nixpkgs.nixlore.dev>
References: <479894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479894/commits/0cd91c6640f5119eccd5db73c2b8ac470308915e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Requires adding cstdlib includes wherever plain uintN_t types are used

(cherry picked from commit d7c2557a41723df3646df08b71b19a1d76aa03f6)
---
 pkgs/by-name/sh/shaka-packager/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/sh/shaka-packager/package.nix b/pkgs/by-name/sh/shaka-packager/package.nix
index da252b4bf5f8..d574b87c96ee 100644
--- a/pkgs/by-name/sh/shaka-packager/package.nix
+++ b/pkgs/by-name/sh/shaka-packager/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  fetchpatch,
   fetchFromGitHub,
   testers,
   cmake,
@@ -46,6 +47,15 @@ stdenv.mkDerivation (finalAttrs: {
     # The last step is necessary to keep the patch size to a minimum, otherwise we'd have
     # to add the namespace identifiers everywhere a dependency is used.
     ./0002-Unvendor-dependencies.patch
+    # GCC15 build fixes
+    # Taken from https://github.com/shaka-project/shaka-packager/pull/1506,
+    # but excludes the changes to the shell script as we do not use it.
+    (fetchpatch {
+      name = "GCC15-cstdint-includes";
+      url = "https://github.com/shaka-project/shaka-packager/commit/b1c79e50521b8725117dfe0a45fe44c2f2dbd4fb.patch";
+      excludes = [ "packager/testing/test_dockers.sh" ];
+      hash = "sha256-8dBQ+eENZKFB9ONjmPBlxy8P/iinyeUS8zhlxz6rnQ4=";
+    })
   ];
 
   nativeBuildInputs = [
