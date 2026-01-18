From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/23] libglycin: Use our setup hook for patching vendor directory
Date: Sun, 18 Jan 2026 17:57:15 +0000
Message-ID: <481377.patch.7ea919b7bee2@nixpkgs.nixlore.dev>
In-Reply-To: <481377@nixpkgs.nixlore.dev>
References: <481377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481377/commits/7ea919b7bee21eae8f64271297f91d43f4d845a0
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prepare for the imminent removal of the patch.
---
 pkgs/by-name/li/libglycin/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libglycin/package.nix b/pkgs/by-name/li/libglycin/package.nix
index ca0310b0a27f..fb58547f0b5c 100644
--- a/pkgs/by-name/li/libglycin/package.nix
+++ b/pkgs/by-name/li/libglycin/package.nix
@@ -56,6 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
     cargo
     python3
     rustPlatform.cargoSetupHook
+    finalAttrs.passthru.patchVendorHook
   ]
   ++ lib.optionals withIntrospection [
     vala
@@ -89,8 +90,6 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   postPatch = ''
-    patch -p2 < ${finalAttrs.passthru.glycin3PathsPatch}
-
     patchShebangs \
       build-aux/crates-version.py
   '';
