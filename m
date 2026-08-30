From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] junkie: build with guile 3
Date: Sun, 30 Aug 2026 00:55:11 +0000
Message-ID: <557866.patch.7fcde896aaf8@nixpkgs.nixlore.dev>
In-Reply-To: <557866@nixpkgs.nixlore.dev>
References: <557866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557866/commits/7fcde896aaf832465516a6bbeaf4195db2ceb27f
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ju/junkie/package.nix | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ju/junkie/package.nix b/pkgs/by-name/ju/junkie/package.nix
index dc9b8003aedd..d7ba28b02afd 100644
--- a/pkgs/by-name/ju/junkie/package.nix
+++ b/pkgs/by-name/ju/junkie/package.nix
@@ -6,7 +6,7 @@
   autoreconfHook,
   pkg-config,
   libpcap,
-  guile_2_2,
+  guile,
   openssl,
 }:
 
@@ -30,14 +30,18 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
+  postPatch = ''
+    substituteInPlace configure.ac \
+      --replace-fail "guile-2.2" "guile-3.0"
+  ''
   # IP_DONTFRAG is defined on macOS from Big Sur
-  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
     sed -i '10i#undef IP_DONTFRAG' include/junkie/proto/ip.h
   '';
 
   buildInputs = [
     libpcap
-    guile_2_2
+    guile
     openssl
   ];
   nativeBuildInputs = [
@@ -45,8 +49,13 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
   ];
   configureFlags = [
-    "GUILELIBDIR=\${out}/${guile_2_2.siteDir}"
-    "GUILECACHEDIR=\${out}/${guile_2_2.siteCcacheDir}"
+    "GUILELIBDIR=\${out}/${guile.siteDir}"
+    "GUILECACHEDIR=\${out}/${guile.siteCcacheDir}"
+  ];
+
+  env.NIX_CFLAGS_COMPILE = toString [
+    "-Wno-error=implicit-function-declaration"
+    "-Wno-error=int-conversion"
   ];
 
   meta = {
