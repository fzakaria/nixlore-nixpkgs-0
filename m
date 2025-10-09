From: "cyclopentane" <cyclopentane@aidoskyneen.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] limesuite: backport cmake < 3.5 fix
Date: Thu, 09 Oct 2025 14:20:08 +0000
Message-ID: <450310.patch.aae541dc17b1@nixpkgs.nixlore.dev>
In-Reply-To: <450310@nixpkgs.nixlore.dev>
References: <450310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450310/commits/aae541dc17b19d145fd3261bc4470e1fa0e75dc9
X-GitHub-Login: cyclic-pentane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backports the limesuite commit that raises the minimum cmake version to
3.10, so the newest version of cmake doesn't complain about having
  removed cmake < 3.5 compatibility anymore.
---
 pkgs/applications/radio/limesuite/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/applications/radio/limesuite/default.nix b/pkgs/applications/radio/limesuite/default.nix
index e54c5974c192..4e28a6197c62 100644
--- a/pkgs/applications/radio/limesuite/default.nix
+++ b/pkgs/applications/radio/limesuite/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   cmake,
   sqlite,
   wxGTK32,
@@ -25,6 +26,14 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-f1cXrkVCIc1MqTvlCUBFqzHLhIVueybVxipNZRlF2gE=";
   };
 
+  patches = [
+    # CMake < 3.5 fix. Remove upon next version bump
+    (fetchpatch {
+      url = "https://github.com/myriadrf/LimeSuite/commit/4e5ad459d50c922267a008e5cecb3efdbff31f09.patch";
+      hash = "sha256-OASki3bISJvV7wjMz0pBT3kO5RvJ5BnymiF6ruHkCJ8=";
+    })
+  ];
+
   nativeBuildInputs = [ cmake ];
 
   cmakeFlags = [
