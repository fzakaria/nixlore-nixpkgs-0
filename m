From: "Alex James" <git@alextjam.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libvpx: fix cross compilation to Darwin platforms
Date: Sun, 22 Nov 2026 05:32:25 +0000
Message-ID: <591598.patch.da45dbde4e96@nixpkgs.nixlore.dev>
In-Reply-To: <591598@nixpkgs.nixlore.dev>
References: <591598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591598/commits/da45dbde4e960fa5d96a83b1516ff9f8d69af658
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`osxMinVersion` was removed a while ago (probably in [1]?) but is still
used by libvpx, which breaks cross compilation to Darwin platforms.
Replace it with `darwinMinVersion`. Also update the version map to
include recent versions of Darwin.

[1]: https://github.com/NixOS/nixpkgs/commit/121e7d9335187fa742abba7994e03b495b8f2a6c#diff-5d57cd6f5a61d5d421dd33c0f0e68c2f7a7f55297f2ae53ecae1ea68a111352cL29-L31
---
 pkgs/by-name/li/libvpx/package.nix | 25 +++++++++++--------------
 1 file changed, 11 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/li/libvpx/package.nix b/pkgs/by-name/li/libvpx/package.nix
index 684c5244da60..73b6b02ea395 100644
--- a/pkgs/by-name/li/libvpx/package.nix
+++ b/pkgs/by-name/li/libvpx/package.nix
@@ -60,22 +60,19 @@ let
 
   # libvpx darwin targets include darwin version (ie. ARCH-darwinXX-gcc, XX being the darwin version)
   # See all_platforms: https://github.com/webmproject/libvpx/blob/master/configure
-  # Darwin versions: 10.4=8, 10.5=9, 10.6=10, 10.7=11, 10.8=12, 10.9=13, 10.10=14
   darwinVersion =
-    if stdenv.hostPlatform.osxMinVersion == "10.10" then
-      "14"
-    else if stdenv.hostPlatform.osxMinVersion == "10.9" then
-      "13"
-    else if stdenv.hostPlatform.osxMinVersion == "10.8" then
-      "12"
-    else if stdenv.hostPlatform.osxMinVersion == "10.7" then
-      "11"
-    else if stdenv.hostPlatform.osxMinVersion == "10.6" then
-      "10"
-    else if stdenv.hostPlatform.osxMinVersion == "10.5" then
-      "9"
+    if lib.strings.versionAtLeast stdenv.hostPlatform.darwinMinVersion "26" then
+      "25"
+    else if lib.strings.versionAtLeast stdenv.hostPlatform.darwinMinVersion "15" then
+      "24"
+    else if lib.strings.versionAtLeast stdenv.hostPlatform.darwinMinVersion "14" then
+      "23"
+    else if lib.strings.versionAtLeast stdenv.hostPlatform.darwinMinVersion "13" then
+      "22"
+    else if lib.strings.versionAtLeast stdenv.hostPlatform.darwinMinVersion "12" then
+      "21"
     else
-      "8";
+      "20";
 
   cpu =
     if stdenv.hostPlatform.isArmv7 then
