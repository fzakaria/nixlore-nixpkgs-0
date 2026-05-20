From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ggz_base_libs: fix build with gcc 15
Date: Wed, 20 May 2026 15:16:07 +0000
Message-ID: <522271.patch.dc021bba670c@nixpkgs.nixlore.dev>
In-Reply-To: <522271@nixpkgs.nixlore.dev>
References: <522271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522271/commits/dc021bba670c4be2143cb22c6f50709e3a856668
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gg/ggz_base_libs/package.nix | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/gg/ggz_base_libs/package.nix b/pkgs/by-name/gg/ggz_base_libs/package.nix
index c786301280d5..3defb98d7796 100644
--- a/pkgs/by-name/gg/ggz_base_libs/package.nix
+++ b/pkgs/by-name/gg/ggz_base_libs/package.nix
@@ -14,9 +14,15 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "https://mirrors.ibiblio.org/pub/mirrors/ggzgamingzone/ggz/snapshots/ggz-base-libs-snapshot-${finalAttrs.version}.tar.gz";
-    sha256 = "1cw1vg0fbj36zyggnzidx9cbjwfc1yr4zqmsipxnvns7xa2awbdk";
+    hash = "sha256-sy2uhOpH2237jbriT7IPzHG5WOotfvue/2bI5cDbgbM=";
   };
 
+  postPatch = ''
+    substituteInPlace configure \
+      --replace-fail "/usr/local/ssl/include" "${openssl.dev}/include" \
+      --replace-fail "/usr/local/ssl/lib" "${lib.getLib openssl}/lib"
+  '';
+
   nativeBuildInputs = [ intltool ];
   buildInputs = [
     openssl
@@ -24,11 +30,11 @@ stdenv.mkDerivation (finalAttrs: {
     libgcrypt
   ];
 
-  patchPhase = ''
-    substituteInPlace configure \
-      --replace "/usr/local/ssl/include" "${openssl.dev}/include" \
-      --replace "/usr/local/ssl/lib" "${lib.getLib openssl}/lib"
-  '';
+  # gcc 15 errors on incompatible-pointer-types (ggz_tls_openssl.c OPENSSL_sk_* casts) and implicit-function-declaration (configure C99 VLA probe).
+  env.NIX_CFLAGS_COMPILE = toString [
+    "-Wno-error=incompatible-pointer-types"
+    "-Wno-error=implicit-function-declaration"
+  ];
 
   configureFlags = [
     "--with-tls"
