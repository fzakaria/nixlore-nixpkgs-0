From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libguestfs: build without fuse
Date: Mon, 26 Oct 2026 15:42:41 +0000
Message-ID: <579283.patch.f590271d50da@nixpkgs.nixlore.dev>
In-Reply-To: <579283@nixpkgs.nixlore.dev>
References: <579283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579283/commits/f590271d50da090ef5fa08393ef4ea68f0ef8d8d
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build without optional fuse until fuse3 is supported by libguestfs.
---
 pkgs/by-name/li/libguestfs/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/li/libguestfs/package.nix b/pkgs/by-name/li/libguestfs/package.nix
index 721e29d4fc2c..01c0607c2b61 100644
--- a/pkgs/by-name/li/libguestfs/package.nix
+++ b/pkgs/by-name/li/libguestfs/package.nix
@@ -20,7 +20,6 @@
   libcap_ng,
   libconfig,
   systemdLibs,
-  fuse,
   yajl,
   libvirt,
   hivex,
@@ -89,7 +88,6 @@ stdenv.mkDerivation (finalAttrs: {
     libcap_ng
     libconfig
     systemdLibs
-    fuse
     yajl
     libvirt
     gmp
@@ -182,7 +180,6 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   meta = {
-    broken = true; # stuck on fuse2
     description = "Tools for accessing and modifying virtual machine disk images";
     license = with lib.licenses; [
       gpl2Plus
