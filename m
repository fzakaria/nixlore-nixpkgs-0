From: "moni-dz" <lythe1107@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] contour: 0.6.1.7494 -> 0.6.2.8008
Date: Sat, 17 Jan 2026 01:51:20 +0000
Message-ID: <480877.patch.7dc81fe633ae@nixpkgs.nixlore.dev>
In-Reply-To: <480877@nixpkgs.nixlore.dev>
References: <480877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480877/commits/7dc81fe633ae6f1e322c265430556a4276c098c8
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/contour-terminal/contour/releases/tag/v0.6.2.8008
---
 pkgs/by-name/co/contour/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/co/contour/package.nix b/pkgs/by-name/co/contour/package.nix
index df7d41f4883b..7bcc9283814b 100644
--- a/pkgs/by-name/co/contour/package.nix
+++ b/pkgs/by-name/co/contour/package.nix
@@ -5,6 +5,7 @@
   cmake,
   pkg-config,
   boxed-cpp,
+  cairo,
   freetype,
   fontconfig,
   libunicode,
@@ -28,13 +29,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "contour";
-  version = "0.6.1.7494";
+  version = "0.6.2.8008";
 
   src = fetchFromGitHub {
     owner = "contour-terminal";
     repo = "contour";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-jgasZhdcJ+UF3VIl8HLcxBayvbA/dkaOG8UtANRgeP4=";
+    hash = "sha256-xbJxV1q7+ddhnH0jDYzqVHwARCD0EyVh3POFRkl4d1Q=";
   };
 
   patches = lib.optionals stdenv.hostPlatform.isDarwin [
@@ -59,6 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     boxed-cpp
+    cairo
     fontconfig
     freetype
     libunicode
@@ -79,8 +81,6 @@ stdenv.mkDerivation (finalAttrs: {
     darwin.libutil
   ];
 
-  cmakeFlags = [ "-DCONTOUR_QT_VERSION=6" ];
-
   postInstall = ''
     mkdir -p $out/nix-support $terminfo/share
   ''
