From: "Sebastian August Snoer" <ssnoer@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fcitx5-sitelen-pona: 1.1.0 -> 1.2.0
Date: Wed, 01 Jul 2026 18:13:24 +0000
Message-ID: <537522.patch.bd0d14edb4b2@nixpkgs.nixlore.dev>
In-Reply-To: <537522@nixpkgs.nixlore.dev>
References: <537522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537522/commits/bd0d14edb4b2e5a63cedbee90c347bbad3370d26
X-GitHub-Login: ssnoer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fc/fcitx5-sitelen-pona/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fc/fcitx5-sitelen-pona/package.nix b/pkgs/by-name/fc/fcitx5-sitelen-pona/package.nix
index 71bd5243e679..37eeac3c53c7 100644
--- a/pkgs/by-name/fc/fcitx5-sitelen-pona/package.nix
+++ b/pkgs/by-name/fc/fcitx5-sitelen-pona/package.nix
@@ -5,17 +5,18 @@
   libime,
   fcitx5,
   qt6Packages,
+  nix-update-script,
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "fcitx5-sitelen-pona";
-  version = "1.1.0";
+  version = "1.2.0";
 
   src = fetchFromGitHub {
     owner = "Toastberries";
     repo = "fcitx5-sitelen-pona";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ZLp/p5umewp1seXFPtMevVBXfoNwHXAojYl5jWHHsTU=";
+    hash = "sha256-/pauEuE+hNdWhAz4CnSqySnF0h1toNGngHKOO9ntDnY=";
   };
 
   strictDeps = true;
@@ -54,6 +55,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   __structuredAttrs = true;
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     inherit (fcitx5.meta) platforms;
     description = "IME using Fcitx5 for writing toki pona's sitelen pona glyphs";
