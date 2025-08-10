From: "ZachDavies" <zdmalta@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] LycheeSlicer: fixed extraPkgs and added wayland libraries
Date: Sun, 10 Aug 2025 10:12:28 +0000
Message-ID: <432482.patch.a28ae98486b0@nixpkgs.nixlore.dev>
In-Reply-To: <432482@nixpkgs.nixlore.dev>
References: <432482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432482/commits/a28ae98486b0faba06d079bf846876bce4423077
X-GitHub-Login: ZachDavies
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LycheeSlicer: trailing space fixed for linter
---
 pkgs/by-name/ly/LycheeSlicer/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ly/LycheeSlicer/package.nix b/pkgs/by-name/ly/LycheeSlicer/package.nix
index 0893bf8d8760..1c859fd9767c 100644
--- a/pkgs/by-name/ly/LycheeSlicer/package.nix
+++ b/pkgs/by-name/ly/LycheeSlicer/package.nix
@@ -4,6 +4,8 @@
   makeDesktopItem,
   lib,
   xorg,
+  wayland,
+  wayland-protocols,
 }:
 let
   pname = "LycheeSlicer";
@@ -41,13 +43,15 @@ appimageTools.wrapType2 {
 
   extraPkgs = _: [
     xorg.libxshmfence
+    wayland
+    wayland-protocols
   ];
 
   meta = {
     description = "All-in-one 3D slicer for resin and FDM printers";
     homepage = "https://lychee.mango3d.io/";
     license = lib.licenses.unfree;
-    maintainers = with lib.maintainers; [ 
+    maintainers = with lib.maintainers; [
       tarinaky
       ZachDavies
     ];
