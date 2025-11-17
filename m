From: "Zhong Jianxin" <azuwis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minimal-grub-theme: 0.3.0 -> 0.4.0
Date: Mon, 17 Nov 2025 01:55:41 +0000
Message-ID: <462438.patch.c008476173dd@nixpkgs.nixlore.dev>
In-Reply-To: <462438@nixpkgs.nixlore.dev>
References: <462438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462438/commits/c008476173dd8b34c88bf6d5a470d932366fad77
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also install terminus fonts required by new version
---
 pkgs/by-name/mi/minimal-grub-theme/package.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/mi/minimal-grub-theme/package.nix b/pkgs/by-name/mi/minimal-grub-theme/package.nix
index 127ada00f058..e0acaec30c5e 100644
--- a/pkgs/by-name/mi/minimal-grub-theme/package.nix
+++ b/pkgs/by-name/mi/minimal-grub-theme/package.nix
@@ -7,13 +7,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "minimal-grub-theme";
-  version = "0.3.0";
+  version = "0.4.0";
 
   src = fetchFromGitHub {
     owner = "tomdewildt";
     repo = "minimal-grub-theme";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-CegLznlW+UJZbVe+WG/S8tREFdw0aq3flGvJeDrLWK0=";
+    hash = "sha256-otGWChSgoxRKfJZkw9usY1sxAc/RsXmkNVMxbSqtc04=";
   };
 
   dontBuild = true;
@@ -21,9 +21,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/
-
-    cp -r minimal/icons minimal/theme.txt minimal/*.png $out/
+    cp -r minimal/ $out/
 
     runHook postInstall
   '';
