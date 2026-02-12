From: "Leonard-Orlando Jonathan Menzel" <leonard-orlando.jonathan.menzel@stud.th-luebeck.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libglycin: fix patchVendorHook to support cross
Date: Thu, 12 Feb 2026 09:45:25 +0000
Message-ID: <489743.patch.10e0d8baa43a@nixpkgs.nixlore.dev>
In-Reply-To: <489743@nixpkgs.nixlore.dev>
References: <489743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489743/commits/10e0d8baa43a5635851c0f468d9c06d0447d6dc2
X-GitHub-Login: lomenzel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libglycin/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/libglycin/package.nix b/pkgs/by-name/li/libglycin/package.nix
index 15ea7bb02d7b..d2884a6a402e 100644
--- a/pkgs/by-name/li/libglycin/package.nix
+++ b/pkgs/by-name/li/libglycin/package.nix
@@ -22,8 +22,6 @@
   gnome,
   replaceVars,
   bubblewrap,
-  jq,
-  moreutils,
   common-updater-scripts,
   _experimental-update-script-combinators,
   buildPackages,
@@ -140,8 +138,8 @@ stdenv.mkDerivation (finalAttrs: {
         (
           replaceVars ./patch-vendor-hook.sh {
             bwrap = "${bubblewrap}/bin/bwrap";
-            jq = "${jq}/bin/jq";
-            sponge = "${moreutils}/bin/sponge";
+            jq = "${buildPackages.jq}/bin/jq";
+            sponge = "${buildPackages.moreutils}/bin/sponge";
           }
         );
 
