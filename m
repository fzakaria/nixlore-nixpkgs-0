From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opentyrian: add license
Date: Fri, 11 Sep 2026 03:00:30 +0000
Message-ID: <562100.patch.0b3bc660e294@nixpkgs.nixlore.dev>
In-Reply-To: <562100@nixpkgs.nixlore.dev>
References: <562100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562100/commits/0b3bc660e294157cea31f636545ec301a492c946
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opentyrian/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/opentyrian/package.nix b/pkgs/by-name/op/opentyrian/package.nix
index c59e92180b0a..8e9578c0a7e6 100644
--- a/pkgs/by-name/op/opentyrian/package.nix
+++ b/pkgs/by-name/op/opentyrian/package.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   stdenv,
   fetchFromGitHub,
   fetchzip,
@@ -42,7 +43,11 @@ stdenv.mkDerivation (finalAttrs: {
     description = ''Open source port of the game "Tyrian"'';
     mainProgram = "opentyrian";
     homepage = "https://github.com/opentyrian/opentyrian";
-    # This does not account of Tyrian data.
-    # license = lib.licenses.gpl2;
+    license =
+      with lib.licenses;
+      AND [
+        gpl2Plus # opentyrian
+        unfree # First-party assets we bundle
+      ];
   };
 })
