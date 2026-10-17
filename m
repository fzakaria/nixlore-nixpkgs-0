From: "Jakub" <kubamik222@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] meshtasticd: 2.7.23.b246bcd -> 2.8.1.8e6a88d
Date: Sat, 17 Oct 2026 14:18:09 +0000
Message-ID: <575281.patch.a4d1676d1f9c@nixpkgs.nixlore.dev>
In-Reply-To: <575281@nixpkgs.nixlore.dev>
References: <575281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575281/commits/a4d1676d1f9cf36265985567d31f8e1ad41e503c
X-GitHub-Login: kubamik2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/meshtasticd/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/me/meshtasticd/package.nix b/pkgs/by-name/me/meshtasticd/package.nix
index 40706185c021..12989bbd41e7 100644
--- a/pkgs/by-name/me/meshtasticd/package.nix
+++ b/pkgs/by-name/me/meshtasticd/package.nix
@@ -18,6 +18,7 @@
   libxkbcommon,
   ulfius,
   yaml-cpp,
+  jsoncpp,
   udevCheckHook,
   versionCheckHook,
   makeBinaryWrapper,
@@ -30,11 +31,11 @@
 assert builtins.isBool enableDefaultConfig;
 
 let
-  version = "2.7.23.b246bcd";
+  version = "2.8.1.8e6a88d";
 
   platformio-deps-native = fetchzip {
     url = "https://github.com/meshtastic/firmware/releases/download/v${version}/platformio-deps-native-tft-${version}.zip";
-    hash = "sha256-Jr8/KnzNedGvMfMEjrqBv5HwKZS0jZpHFfp/saQEnng=";
+    hash = "sha256-9VFnbSgWLO7dqZjZDU/SL/WrwrCMf4REI/dc/LNAQQ8=";
   };
 in
 stdenv.mkDerivation (finalAttrs: {
@@ -44,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "meshtastic";
     repo = "firmware";
-    hash = "sha256-oNV6ZP5aSAFBcn9Y+yEzVTtMKg40eXcvDw5LlyZAft4=";
+    hash = "sha256-lhm4Dwg0Wk7Z0otQWa20eFRoZVWQ7cLJloWNreiMV68=";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
   };
@@ -77,6 +78,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxkbcommon
     ulfius
     yaml-cpp
+    jsoncpp
   ];
 
   preConfigure = ''
