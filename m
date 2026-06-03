From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] {libsForQt5,qt6Packages}.qzxing: Fix passthru.updateScript
Date: Wed, 03 Jun 2026 18:42:11 +0000
Message-ID: <527687.patch.c8d2c2cc134a@nixpkgs.nixlore.dev>
In-Reply-To: <527687@nixpkgs.nixlore.dev>
References: <527687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527687/commits/c8d2c2cc134ac499013f598f05dd23ad2c8676ab
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise it tries to bump back to a tag from 2016.
---
 pkgs/development/libraries/qzxing/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/qzxing/default.nix b/pkgs/development/libraries/qzxing/default.nix
index 1159a6c9819c..980047a5a6dd 100644
--- a/pkgs/development/libraries/qzxing/default.nix
+++ b/pkgs/development/libraries/qzxing/default.nix
@@ -2,7 +2,7 @@
   stdenv,
   lib,
   fetchFromGitHub,
-  nix-update-script,
+  gitUpdater,
   testers,
   qmake,
   qtmultimedia,
@@ -52,7 +52,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
-    updateScript = nix-update-script { };
+    updateScript = gitUpdater {
+      rev-prefix = "v";
+    };
   };
 
   meta = {
