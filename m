From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.torchvision: 0.28.0 -> 0.29.1
Date: Thu, 03 Sep 2026 13:08:08 +0000
Message-ID: <559522.patch.64c3bdc00ff7@nixpkgs.nixlore.dev>
In-Reply-To: <559522@nixpkgs.nixlore.dev>
References: <559522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559522/commits/64c3bdc00ff718bd4a3e45f720b8c878a0689314
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pytorch/vision/compare/v0.28.0...v0.29.1

Changelog:
- https://github.com/pytorch/vision/releases/tag/v0.29.0
- https://github.com/pytorch/vision/releases/tag/v0.29.1
---
 pkgs/development/python-modules/torchvision/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/torchvision/default.nix b/pkgs/development/python-modules/torchvision/default.nix
index e1164bece82e..d65021f327e0 100644
--- a/pkgs/development/python-modules/torchvision/default.nix
+++ b/pkgs/development/python-modules/torchvision/default.nix
@@ -28,7 +28,7 @@ let
 in
 buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
   pname = "torchvision";
-  version = "0.28.0";
+  version = "0.29.1";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -36,7 +36,7 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
     owner = "pytorch";
     repo = "vision";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-rku0QAW7RTkCjD4RorY7DeYfr6PDvqdm+6Yw9wBjGHU=";
+    hash = "sha256-iy9IWqC72BMhWmuz1vKHOpZIMitZkIFcdIy6lLjVCFs=";
   };
 
   nativeBuildInputs = [
@@ -69,6 +69,9 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
   ];
 
   env = {
+    # Otherwise, the version is read from `version.txt` (`0.29.1a0`)
+    BUILD_VERSION = finalAttrs.version;
+
     TORCHVISION_INCLUDE = "${libjpeg_turbo.dev}/include/";
     TORCHVISION_LIBRARY = "${libjpeg_turbo}/lib/";
   }
