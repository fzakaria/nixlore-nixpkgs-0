From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] openrct2: clean up build inputs
Date: Thu, 05 Nov 2026 19:45:17 +0000
Message-ID: <583759.patch.cf77a1ede3a0@nixpkgs.nixlore.dev>
In-Reply-To: <583759@nixpkgs.nixlore.dev>
References: <583759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583759/commits/cf77a1ede3a0bbb025baad4e6eb7a7c2dd3b821c
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openrct2/package.nix | 22 ++++++----------------
 1 file changed, 6 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/op/openrct2/package.nix b/pkgs/by-name/op/openrct2/package.nix
index e1d0b54da836..999c420c78ab 100644
--- a/pkgs/by-name/op/openrct2/package.nix
+++ b/pkgs/by-name/op/openrct2/package.nix
@@ -9,28 +9,21 @@
   cmake,
   curl,
   discord-rpc,
-  duktape,
-  expat,
   flac,
   fontconfig,
   freetype,
-  gbenchmark,
   icu,
   innoextract,
-  jansson,
-  libGLU,
+  libGL,
   libiconv,
   libogg,
   libpng,
-  libpthread-stubs,
   libvorbis,
   libzip,
-  makeWrapper,
   makeBinaryWrapper,
   nlohmann_json,
   openssl,
   pkg-config,
-  speexdsp,
   versionCheckHook,
   zlib,
   zstd,
@@ -85,30 +78,23 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
     unzip
     makeBinaryWrapper
-    versionCheckHook
   ];
 
   buildInputs = [
     SDL2
     curl
-    duktape
-    expat
     flac
     fontconfig
     freetype
-    gbenchmark
     icu
-    jansson
-    libGLU
+    libGL
     libiconv
     libogg
     libpng
-    libpthread-stubs
     libvorbis
     libzip
     nlohmann_json
     openssl
-    speexdsp
     zlib
     zstd
   ]
@@ -193,6 +179,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   doInstallCheck = true;
 
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+
   postInstall =
     if stdenv.hostPlatform.isDarwin then
       ''
