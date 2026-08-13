From: "schrobingus" <brent.monning.jr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openloco: support darwin
Date: Thu, 13 Aug 2026 05:32:28 +0000
Message-ID: <552125.patch.a1727451f92b@nixpkgs.nixlore.dev>
In-Reply-To: <552125@nixpkgs.nixlore.dev>
References: <552125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552125/commits/a1727451f92b5971e9ac7b80f82a1be01d6bddb0
X-GitHub-Login: schrobingus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openloco/package.nix | 19 ++++++++++++++++++-
 1 file changed, 18 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/openloco/package.nix b/pkgs/by-name/op/openloco/package.nix
index 88776fb9ece5..baea8690b00d 100644
--- a/pkgs/by-name/op/openloco/package.nix
+++ b/pkgs/by-name/op/openloco/package.nix
@@ -9,6 +9,7 @@
   libzip,
   openal,
   pkg-config,
+  makeBinaryWrapper,
   yaml-cpp,
   fmt_11,
   libx11,
@@ -54,6 +55,13 @@ stdenv.mkDerivation rec {
 
     # prefetch openloco-objects
     sed -i 's#URL \+${openloco-objects.url}#URL ${openloco-objects}#' CMakeLists.txt
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    # experimental libraries result in compilation issues using Clang for Darwin.
+    # hence, disable the experimental libraries option.
+    substituteInPlace src/OpenLoco/CMakeLists.txt \
+        --replace-fail '-fexperimental-library' \
+                       '-D_LIBCPP_ENABLE_EXPERIMENTAL -D_LIBCPP_PSTL_BACKEND_SERIAL'
   '';
 
   env.NIX_CFLAGS_COMPILE = "-Wno-error=null-dereference";
@@ -65,6 +73,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     cmake
     pkg-config
+    makeBinaryWrapper
   ];
 
   buildInputs = [
@@ -74,14 +83,22 @@ stdenv.mkDerivation rec {
     openal
     yaml-cpp
     fmt_11
+  ]
+  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
     libx11
   ];
 
+  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    mkdir -p $out/Applications $out/bin
+    cp -R OpenLoco.app $out/Applications/
+    makeBinaryWrapper $out/Applications/OpenLoco.app/Contents/MacOS/OpenLoco $out/bin/OpenLoco
+  '';
+
   meta = {
     description = "Open source re-implementation of Chris Sawyer's Locomotion";
     homepage = "https://github.com/OpenLoco/OpenLoco";
     license = lib.licenses.mit;
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
     maintainers = with lib.maintainers; [ icewind1991 ];
     mainProgram = "OpenLoco";
   };
