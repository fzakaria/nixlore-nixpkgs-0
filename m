From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fwupd: drop valgrind build dep
Date: Tue, 11 Aug 2026 10:36:34 +0000
Message-ID: <551435.patch.855daad60b94@nixpkgs.nixlore.dev>
In-Reply-To: <551435@nixpkgs.nixlore.dev>
References: <551435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551435/commits/855daad60b94315e4320e01507d73c9e0f0ce3c2
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not actually used anymore upstream, we can drop
the option completely once upstream removes it.
---
 pkgs/by-name/fw/fwupd/package.nix | 9 +--------
 1 file changed, 1 insertion(+), 8 deletions(-)

diff --git a/pkgs/by-name/fw/fwupd/package.nix b/pkgs/by-name/fw/fwupd/package.nix
index 0e1e0f0bd8e0..e1e818279f73 100644
--- a/pkgs/by-name/fw/fwupd/package.nix
+++ b/pkgs/by-name/fw/fwupd/package.nix
@@ -52,7 +52,6 @@
   readline,
   sqlite,
   tpm2-tss,
-  valgrind,
   xz, # for liblzma
 
   # mesonFlags
@@ -75,7 +74,6 @@
   nix-update-script,
 
   enablePassim ? false,
-  enableValgrind ? lib.meta.availableOn stdenv.hostPlatform valgrind,
 }:
 
 let
@@ -224,9 +222,6 @@ stdenv.mkDerivation (finalAttrs: {
     sqlite
     tpm2-tss
     xz # for liblzma
-  ]
-  ++ lib.optionals enableValgrind [
-    valgrind
   ];
 
   mesonFlags = [
@@ -248,14 +243,12 @@ stdenv.mkDerivation (finalAttrs: {
     # TODO: what should this be?
     (lib.mesonOption "vendor_ids_dir" "${hwdata}/share/hwdata")
     (lib.mesonEnable "umockdev_tests" false)
+    (lib.mesonEnable "valgrind" false)
     # We do not want to place the daemon into lib (cyclic reference)
     "--libexecdir=${placeholder "out"}/libexec"
   ]
   ++ lib.optionals (!enablePassim) [
     (lib.mesonEnable "passim" false)
-  ]
-  ++ lib.optionals (!enableValgrind) [
-    (lib.mesonEnable "valgrind" false)
   ];
 
   # TODO: wrapGAppsHook3 wraps efi capsule even though it is not ELF
