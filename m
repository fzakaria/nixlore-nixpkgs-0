From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] yquake2: 8.60 -> 8.70
Date: Thu, 19 Nov 2026 16:26:02 +0000
Message-ID: <590514.patch.c3bccb1f6ba2@nixpkgs.nixlore.dev>
In-Reply-To: <590514@nixpkgs.nixlore.dev>
References: <590514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590514/commits/c3bccb1f6ba2207bbf6bbf9b367dbcaa9ec019c0
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/yq/yquake2/package.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/yq/yquake2/package.nix b/pkgs/by-name/yq/yquake2/package.nix
index 35a967728d5c..2d78031efaac 100644
--- a/pkgs/by-name/yq/yquake2/package.nix
+++ b/pkgs/by-name/yq/yquake2/package.nix
@@ -4,7 +4,8 @@
   fetchFromGitHub,
   copyDesktopItems,
   makeDesktopItem,
-  SDL2,
+  pkg-config,
+  sdl3,
   libGL,
   curl,
   openalSupport ? true,
@@ -13,13 +14,13 @@
 
 stdenv.mkDerivation rec {
   pname = "yquake2";
-  version = "8.60";
+  version = "8.70";
 
   src = fetchFromGitHub {
     owner = "yquake2";
     repo = "yquake2";
     rev = "QUAKE2_${builtins.replaceStrings [ "." ] [ "_" ] version}";
-    sha256 = "sha256-XD0Fnx3TZwZUvjLOpzM5oWoIQFykDuBOddQXudkiyB0=";
+    sha256 = "sha256-JsLkgQs0xM394B9x8UaddlQFIAD2dKHVnCyqv4UZQ+A=";
   };
 
   postPatch = ''
@@ -32,7 +33,7 @@ stdenv.mkDerivation rec {
   '';
 
   buildInputs = [
-    SDL2
+    sdl3
     libGL
     curl
   ]
@@ -44,7 +45,10 @@ stdenv.mkDerivation rec {
     "WITH_SYSTEMDIR=\${out}/share/games/quake2"
   ];
 
-  nativeBuildInputs = [ copyDesktopItems ];
+  nativeBuildInputs = [
+    copyDesktopItems
+    pkg-config
+  ];
 
   enableParallelBuilding = true;
 
