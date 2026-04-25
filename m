From: "Myzel394" <myzel394.xyllian@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keka: add myself to maintainers
Date: Sat, 25 Apr 2026 11:09:17 +0000
Message-ID: <513340.patch.9e29e7dbad08@nixpkgs.nixlore.dev>
In-Reply-To: <513340@nixpkgs.nixlore.dev>
References: <513340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513340/commits/9e29e7dbad087c0d01b3c98228fc461524e89085
X-GitHub-Login: Myzel394
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/keka/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ke/keka/package.nix b/pkgs/by-name/ke/keka/package.nix
index 2dbdb9d454bc..a0a3c4ff38cc 100644
--- a/pkgs/by-name/ke/keka/package.nix
+++ b/pkgs/by-name/ke/keka/package.nix
@@ -3,6 +3,7 @@
   stdenvNoCC,
   fetchzip,
   makeWrapper,
+  nix-update-script,
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "keka";
@@ -26,6 +27,11 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "macOS file archiver";
     homepage = "https://www.keka.io";
@@ -34,6 +40,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       emilytrau
       kinnrai
+      myzel394
     ];
     platforms = lib.platforms.darwin;
   };
