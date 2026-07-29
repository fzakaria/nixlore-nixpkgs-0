From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] trunk-recorder: 5.1.1 -> 5.2.1
Date: Wed, 29 Jul 2026 15:22:18 +0000
Message-ID: <547121.patch.377a22ec0ef8@nixpkgs.nixlore.dev>
In-Reply-To: <547121@nixpkgs.nixlore.dev>
References: <547121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547121/commits/377a22ec0ef8f8b1abccb845b596c68c7821002a
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/robotastic/trunk-recorder/compare/v5.1.1...v5.2.1

Changelog: https://github.com/robotastic/trunk-recorder/releases/tag/v5.2.1
---
 pkgs/by-name/tr/trunk-recorder/package.nix | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tr/trunk-recorder/package.nix b/pkgs/by-name/tr/trunk-recorder/package.nix
index 6365c7e3fba0..873bfdc9edd0 100644
--- a/pkgs/by-name/tr/trunk-recorder/package.nix
+++ b/pkgs/by-name/tr/trunk-recorder/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   cmake,
   git,
   makeWrapper,
@@ -23,15 +24,25 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "trunk-recorder";
-  version = "5.1.1";
+  version = "5.2.1";
 
   src = fetchFromGitHub {
     owner = "robotastic";
     repo = "trunk-recorder";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-2qy6krI5NglkC+bUFfJaEuHIcBoYJrxBRnFs8O0NcZA=";
+    hash = "sha256-cLreyYLPIMPLYBcsj8QUukbeRnIMIEF3VSTTg9AOumM=";
   };
 
+  patches = [
+    # Fixes build with boost 1.89, reported here:
+    # https://github.com/TrunkRecorder/trunk-recorder/issues/1140 and fixed in
+    # https://github.com/TrunkRecorder/trunk-recorder/commit/a7810f36fd3c1e0fb61877f5b8e02a1376f01635
+    (fetchpatch {
+      url = "https://github.com/TrunkRecorder/trunk-recorder/commit/a7810f36fd3c1e0fb61877f5b8e02a1376f01635.patch";
+      hash = "sha256-AB0EPHnJJwwHrz59mNlOcyAFOgzisYI0cJOnHjeu3V4=";
+    })
+  ];
+
   cmakeFlags = [ "-DCMAKE_SKIP_BUILD_RPATH=ON" ];
 
   nativeBuildInputs = [
