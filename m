From: "Tom Fitzhenry" <tom@tom-fitzhenry.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] grub2: fix grubTarget and restrict platforms for coreboot builds
Date: Sat, 17 Jan 2026 18:31:01 +0000
Message-ID: <481112.patch.eac3b505ee1f@nixpkgs.nixlore.dev>
In-Reply-To: <481112@nixpkgs.nixlore.dev>
References: <481112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481112/commits/eac3b505ee1fe1eb3301bb2bab5a0be62a49488c
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grub2/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gr/grub2/package.nix b/pkgs/by-name/gr/grub2/package.nix
index 9ff99c2e6385..d3b898d77e03 100644
--- a/pkgs/by-name/gr/grub2/package.nix
+++ b/pkgs/by-name/gr/grub2/package.nix
@@ -45,6 +45,11 @@ let
     x86_64-linux.target = "i386";
   };
 
+  corebootSystemsBuild = {
+    i686-linux.target = "i386";
+    x86_64-linux.target = "i386";
+  };
+
   efiSystemsBuild = {
     i686-linux.target = "i386";
     x86_64-linux.target = "x86_64";
@@ -295,6 +300,7 @@ stdenv.mkDerivation rec {
   ]
   ++ lib.optionals corebootSupport [
     "--with-platform=coreboot"
+    "--target=${corebootSystemsBuild.${stdenv.hostPlatform.system}.target}"
     "--enable-boot-time" # Log boot times. Might be useful for debugging loading issues.
   ];
 
@@ -305,7 +311,7 @@ stdenv.mkDerivation rec {
     else if ieee1275Support then
       "${ieee1275SystemsBuild.${stdenv.hostPlatform.system}.target}-ieee1275"
     else if corebootSupport then
-      "i386"
+      "${corebootSystemsBuild.${stdenv.hostPlatform.system}.target}-coreboot"
     else
       lib.optionalString inPCSystems "${pcSystems.${stdenv.hostPlatform.system}.target}-pc";
 
@@ -354,6 +360,8 @@ stdenv.mkDerivation rec {
         lib.attrNames xenSystemsBuild
       else if xenPvhSupport then
         lib.attrNames xenPvhSystemsBuild
+      else if corebootSupport then
+        lib.attrNames corebootSystemsBuild
       else
         lib.platforms.gnu ++ lib.platforms.linux;
 
