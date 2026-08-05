From: "hlad" <hladma@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mame: 0.287 -> 0.289
Date: Wed, 05 Aug 2026 19:19:05 +0000
Message-ID: <549637.patch.02e1c5461ff5@nixpkgs.nixlore.dev>
In-Reply-To: <549637@nixpkgs.nixlore.dev>
References: <549637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549637/commits/02e1c5461ff52140619953f21f63ded35e3cf05e
X-GitHub-Login: hlad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mame/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ma/mame/package.nix b/pkgs/by-name/ma/mame/package.nix
index 18f3de878d65..0c35539dbaf4 100644
--- a/pkgs/by-name/ma/mame/package.nix
+++ b/pkgs/by-name/ma/mame/package.nix
@@ -24,7 +24,7 @@
   portmidi,
   pugixml,
   python3,
-  libsForQt5,
+  qt6,
   rapidjson,
   sqlite,
   utf8proc,
@@ -36,14 +36,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mame";
-  version = "0.287";
+  version = "0.289";
   srcVersion = builtins.replaceStrings [ "." ] [ "" ] finalAttrs.version;
 
   src = fetchFromGitHub {
     owner = "mamedev";
     repo = "mame";
     rev = "mame${finalAttrs.srcVersion}";
-    hash = "sha256-d1Y3KrJwL8iDjQDqG6FRN82WzVAqTcY1YJaayUQO8sk=";
+    hash = "sha256-tbveDIOPZjEoTmo5rV2fR9An1I6X4P8Ec7HYHWL6H6U=";
   };
 
   outputs = [
@@ -87,7 +87,7 @@ stdenv.mkDerivation (finalAttrs: {
     SDL2
     SDL2_ttf
     sqlite
-    libsForQt5.qtbase
+    qt6.qtbase
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     alsa-lib
@@ -107,7 +107,7 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
     python3
     which
-    libsForQt5.wrapQtAppsHook
+    qt6.wrapQtAppsHook
   ];
 
   patches = [
