From: "mrbenjadmin" <ben.strachan1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xpar: 0.7 -> 1.0
Date: Mon, 20 Apr 2026 21:04:49 +0000
Message-ID: <511876.patch.ceb4235c57d7@nixpkgs.nixlore.dev>
In-Reply-To: <511876@nixpkgs.nixlore.dev>
References: <511876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511876/commits/ceb4235c57d7d1577437090a97cf8f8a0bf9ce52
X-GitHub-Login: mrbenjadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xp/xpar/package.nix | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/xp/xpar/package.nix b/pkgs/by-name/xp/xpar/package.nix
index 938c60d45278..ad9b8a5a4e91 100644
--- a/pkgs/by-name/xp/xpar/package.nix
+++ b/pkgs/by-name/xp/xpar/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xpar";
-  version = "0.7";
+  version = "1.0";
 
   src = fetchFromGitHub {
-    owner = "kspalaiologos";
+    owner = "iczelia";
     repo = "xpar";
     rev = finalAttrs.version;
-    hash = "sha256-uZfOrhXEDBvALd+rCluzcMPDW/no9t8PqGBuoZm6MtA=";
+    hash = "sha256-FCYZl8tllGvgoIE/u9lpQJANOfB7phyOegXk82EOzzM=";
   };
 
   nativeBuildInputs = [
@@ -22,6 +22,13 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals stdenv.hostPlatform.isx86_64 [ nasm ];
 
+  preConfigure = lib.optionalString stdenv.hostPlatform.isLinux ''
+    # for LTO
+    export AR="${stdenv.cc.targetPrefix}gcc-ar"
+    export NM="${stdenv.cc.targetPrefix}gcc-nm"
+    export RANLIB="${stdenv.cc.targetPrefix}gcc-ranlib"
+  '';
+
   configureFlags = [
     "--disable-arch-native"
     "--enable-lto"
@@ -31,8 +38,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Error/erasure code system guarding data integrity";
-    homepage = "https://github.com/kspalaiologos/xpar";
-    changelog = "https://github.com/kspalaiologos/xpar/blob/${finalAttrs.version}/NEWS";
+    homepage = "https://github.com/iczelia/xpar";
+    changelog = "https://github.com/iczelia/xpar/blob/${finalAttrs.version}/NEWS";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ mrbenjadmin ];
     platforms = lib.platforms.all;
