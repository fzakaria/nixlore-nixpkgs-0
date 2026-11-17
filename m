From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] openttd: use in-tree opensfx
Date: Tue, 17 Nov 2026 08:36:31 +0000
Message-ID: <589395.patch.9ae03f313208@nixpkgs.nixlore.dev>
In-Reply-To: <589395@nixpkgs.nixlore.dev>
References: <589395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589395/commits/9ae03f313208821b66bb1bdb2cfb0e9d48d0d09c
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openttd/package.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/op/openttd/package.nix b/pkgs/by-name/op/openttd/package.nix
index b83a53d7646f..c29dc40c5ade 100644
--- a/pkgs/by-name/op/openttd/package.nix
+++ b/pkgs/by-name/op/openttd/package.nix
@@ -19,6 +19,7 @@
   pcre2,
   openttd-opengfx,
   withOpenGFX ? true,
+  openttd-opensfx,
   withOpenSFX ? true,
   withOpenMSX ? true,
   withFluidSynth ? true,
@@ -40,11 +41,6 @@
 }:
 
 let
-  opensfx = fetchzip {
-    url = "https://cdn.openttd.org/opensfx-releases/1.0.3/opensfx-1.0.3-all.zip";
-    hash = "sha256-QmfXizrRTu/fUcVOY7tCndv4t4BVW+fb0yUi8LgSYzM=";
-  };
-
   openmsx = fetchzip {
     url = "https://cdn.openttd.org/openmsx-releases/0.4.2/openmsx-0.4.2-all.zip";
     hash = "sha256-ysNFIvo7iaLN8XoaeZuZQFLpBZlYUDLDg7rH6TabaHY=";
@@ -124,7 +120,7 @@ stdenv.mkDerivation (finalAttrs: {
       cp -r ${openttd-opengfx}/* $out/share/games/openttd/baseset
     ''
     + lib.optionalString withOpenSFX ''
-      cp ${opensfx}/*.tar $out/share/games/openttd/baseset
+      cp ${openttd-opensfx}/*.tar $out/share/games/openttd/baseset
     ''
     + lib.optionalString withOpenMSX ''
       tar -xf ${openmsx}/*.tar -C $out/share/games/openttd/baseset
