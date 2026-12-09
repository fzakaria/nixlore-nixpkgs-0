From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] parted: use hash, add pkgConfigModules/testMetaPkgConfig
Date: Wed, 09 Dec 2026 21:08:27 +0000
Message-ID: <600023.patch.74f3eada7671@nixpkgs.nixlore.dev>
In-Reply-To: <600023@nixpkgs.nixlore.dev>
References: <600023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600023/commits/74f3eada7671b7de8caf6bc39221cde862939dda
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/parted/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pa/parted/package.nix b/pkgs/by-name/pa/parted/package.nix
index 48a129ac418f..dca0a1aa041e 100644
--- a/pkgs/by-name/pa/parted/package.nix
+++ b/pkgs/by-name/pa/parted/package.nix
@@ -13,6 +13,7 @@
   python3,
   util-linux,
   check,
+  testers,
   enableStatic ? stdenv.hostPlatform.isStatic,
 }:
 
@@ -22,7 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://gnu/parted/parted-${finalAttrs.version}.tar.xz";
-    sha256 = "sha256-oreBH0ew3bH3sdCqRW98EnDacHCM4jHC/gVMcZnq+mM=";
+    hash = "sha256-oreBH0ew3bH3sdCqRW98EnDacHCM4jHC/gVMcZnq+mM=";
   };
 
   outputs = [
@@ -60,6 +61,8 @@ stdenv.mkDerivation (finalAttrs: {
     util-linux
   ];
 
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
   meta = {
     description = "Create, destroy, resize, check, and copy partitions";
 
@@ -79,6 +82,10 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       kybe236
     ];
+    pkgConfigModules = [
+      "libparted"
+      "libparted-fs-resize"
+    ];
 
     # GNU Parted requires libuuid, which is part of util-linux-ng.
     platforms = lib.platforms.linux;
