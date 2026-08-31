From: "nitinbhat972" <nitinbhat972@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cwal: 0.9.0 -> 0.10.0
Date: Mon, 31 Aug 2026 11:00:19 +0000
Message-ID: <558351.patch.c4d0fc08a479@nixpkgs.nixlore.dev>
In-Reply-To: <558351@nixpkgs.nixlore.dev>
References: <558351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558351/commits/c4d0fc08a479907e56e38c2b8ba00487d3d9495e
X-GitHub-Login: nitinbhat972
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- migrate build from cmake to nob (CMakeLists removed upstream)
- remove cmake from nativeBuildInputs, use cc nob.c -o nob && ./nob build
- patch INSTALL_DIR to $out and use nob install
---
 pkgs/by-name/cw/cwal/package.nix | 29 +++++++++++++++++++++++------
 1 file changed, 23 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/cw/cwal/package.nix b/pkgs/by-name/cw/cwal/package.nix
index 0bf13b9a0e1c..75e7bb72d197 100644
--- a/pkgs/by-name/cw/cwal/package.nix
+++ b/pkgs/by-name/cw/cwal/package.nix
@@ -2,8 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  cmake,
-  pkg-config,
+  pkgconf,
   imagemagick,
   libimagequant,
   luajit,
@@ -12,20 +11,19 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cwal";
-  version = "0.9.0";
+  version = "0.10.0";
 
   src = fetchFromGitHub {
     owner = "nitinbhat972";
     repo = "cwal";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-RDtYBgqTG3Ycn1D6QtaHGZVXKxw8UqhzssxXA4temYo=";
+    hash = "sha256-hQ2N/lSUp1FduYG0tPOVP68QeOQyi7luEkys3A697LU=";
   };
 
   strictDeps = true;
 
   nativeBuildInputs = [
-    cmake
-    pkg-config
+    pkgconf
     makeBinaryWrapper
   ];
 
@@ -35,6 +33,25 @@ stdenv.mkDerivation (finalAttrs: {
     luajit
   ];
 
+  postPatch = ''
+    substituteInPlace config.h \
+      --replace-fail '#define INSTALL_DIR "/usr"' \
+      "#define INSTALL_DIR \"$out\""
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+    cc nob.c -o nob
+    ./nob build
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    ./nob install
+    runHook postInstall
+  '';
+
   postFixup = ''
     wrapProgram $out/bin/cwal \
       --prefix XDG_DATA_DIRS : $out/share
