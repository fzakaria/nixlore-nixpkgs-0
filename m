From: "flurie" <alex@flurie.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aeron-cpp: fix build on darwin
Date: Sat, 08 Nov 2025 21:19:53 +0000
Message-ID: <459871.patch.2a5661fe789b@nixpkgs.nixlore.dev>
In-Reply-To: <459871@nixpkgs.nixlore.dev>
References: <459871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459871/commits/2a5661fe789ba584a17a22b3fe3c85670a0b136a
X-GitHub-Login: flurie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ae/aeron-cpp/package.nix | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ae/aeron-cpp/package.nix b/pkgs/by-name/ae/aeron-cpp/package.nix
index 015ff45435e7..5b084c51c9a6 100644
--- a/pkgs/by-name/ae/aeron-cpp/package.nix
+++ b/pkgs/by-name/ae/aeron-cpp/package.nix
@@ -4,6 +4,7 @@
   cmake,
   fetchFromGitHub,
   fetchMavenArtifact,
+  fixDarwinDylibNames,
   jdk11,
   lib,
   libbsd,
@@ -54,11 +55,16 @@ stdenv.mkDerivation {
   ];
 
   nativeBuildInputs = [
-    autoPatchelfHook
     cmake
     jdk11
     makeWrapper
     patchelf
+  ]
+  ++ lib.optionals stdenv.isLinux [
+    autoPatchelfHook
+  ]
+  ++ lib.optionals stdenv.isDarwin [
+    fixDarwinDylibNames
   ];
 
   configurePhase = ''
@@ -113,6 +119,12 @@ stdenv.mkDerivation {
     runHook postInstall
   '';
 
+  postFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    for lib in $out/lib/*.dylib; do
+      install_name_tool -change "@rpath/$(basename $lib)" "$lib" "$out/bin/aeronmd"
+    done
+  '';
+
   meta = with lib; {
     description = "Aeron Messaging C++ Library";
     homepage = "https://aeron.io/";
