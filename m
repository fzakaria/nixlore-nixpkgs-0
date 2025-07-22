From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fwupd: 2.0.12 -> 2.0.13
Date: Tue, 22 Jul 2025 08:49:52 +0000
Message-ID: <427391.patch.c5daa57822ac@nixpkgs.nixlore.dev>
In-Reply-To: <427391@nixpkgs.nixlore.dev>
References: <427391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427391/commits/c5daa57822ac06785d4495633c00b4ad26e12fa8
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/fwupd/fwupd/compare/refs/tags/2.0.12...refs/tags/2.0.13

Changelog: https://github.com/fwupd/fwupd/releases/tag/2.0.13
---
 pkgs/by-name/fw/fwupd/package.nix | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/fw/fwupd/package.nix b/pkgs/by-name/fw/fwupd/package.nix
index 4707f56cca7b..901505481c22 100644
--- a/pkgs/by-name/fw/fwupd/package.nix
+++ b/pkgs/by-name/fw/fwupd/package.nix
@@ -76,8 +76,6 @@
   efibootmgr,
   tpm2-tools,
 
-  fetchpatch2,
-
   # passthru
   nixosTests,
   nix-update-script,
@@ -135,7 +133,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "fwupd";
-  version = "2.0.12";
+  version = "2.0.13";
 
   # libfwupd goes to lib
   # daemon, plug-ins and libfwupdplugin go to out
@@ -153,7 +151,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "fwupd";
     repo = "fwupd";
     tag = finalAttrs.version;
-    hash = "sha256-AYPrQzk28CS4Yhj2+KARt3b1SC02YifEftsSF+fKJ+Y=";
+    hash = "sha256-iarQfen2MCgQUDST5c81+KBd8gxBqM9EO6f0fN4fZbI=";
   };
 
   patches = [
@@ -174,11 +172,6 @@ stdenv.mkDerivation (finalAttrs: {
 
     # EFI capsule is located in fwupd-efi now.
     ./efi-app-path.patch
-
-    (fetchpatch2 {
-      url = "https://github.com/fwupd/fwupd/pull/8959.diff?full_index=1";
-      hash = "sha256-w4uf1CXSyy1pqqM4lzMZoOFhDxadcU3Tdnz0dJgLW7w=";
-    })
   ];
 
   postPatch =
