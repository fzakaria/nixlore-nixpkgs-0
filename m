From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opencpn: 5.10.2 -> 5.12.4
Date: Thu, 09 Oct 2025 12:51:34 +0000
Message-ID: <450273.patch.aa3e9b433005@nixpkgs.nixlore.dev>
In-Reply-To: <450273@nixpkgs.nixlore.dev>
References: <450273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450273/commits/aa3e9b433005abe063399457f5ad4bab54b10065
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: https://github.com/NixOS/nixpkgs/issues/450245
Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 pkgs/applications/misc/opencpn/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/opencpn/default.nix b/pkgs/applications/misc/opencpn/default.nix
index 954c34040d5b..984747585476 100644
--- a/pkgs/applications/misc/opencpn/default.nix
+++ b/pkgs/applications/misc/opencpn/default.nix
@@ -38,6 +38,7 @@
   pkg-config,
   portaudio,
   rapidjson,
+  shapelib,
   sqlite,
   tinyxml,
   util-linux,
@@ -48,13 +49,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "opencpn";
-  version = "5.10.2";
+  version = "5.12.4";
 
   src = fetchFromGitHub {
     owner = "OpenCPN";
     repo = "OpenCPN";
     rev = "Release_${finalAttrs.version}";
-    hash = "sha256-VuMClQ5k1mTMF5yWstTi9YTF4tEN68acH5OPhjdzIwM=";
+    hash = "sha256-1JCb2aYyjaiUvtYkBFtEdlClmiMABN3a/Hts9V1sbgc=";
   };
 
   postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
@@ -81,6 +82,7 @@ stdenv.mkDerivation (finalAttrs: {
     dbus
     flac
     gitMinimal
+    shapelib
   ]
   ++ [
     glew
