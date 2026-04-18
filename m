From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] odamex: 12.1.0 -> 12.2.0
Date: Sat, 18 Apr 2026 08:33:29 +0000
Message-ID: <511105.patch.e54dbca00ae6@nixpkgs.nixlore.dev>
In-Reply-To: <511105@nixpkgs.nixlore.dev>
References: <511105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511105/commits/e54dbca00ae6bd24857c7fa623cc7ce14b130b3f
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/odamex/odamex/releases/tag/12.2.0
---
 pkgs/by-name/od/odamex/package.nix | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/od/odamex/package.nix b/pkgs/by-name/od/odamex/package.nix
index e0e69caf7afd..b98c575dda8f 100644
--- a/pkgs/by-name/od/odamex/package.nix
+++ b/pkgs/by-name/od/odamex/package.nix
@@ -5,7 +5,7 @@
 
   cmake,
   copyDesktopItems,
-  deutex,
+  python3,
   makeDesktopItem,
   makeWrapper,
   pkg-config,
@@ -18,7 +18,7 @@
   cpptrace,
   curl,
   expat,
-  fltk,
+  fltk_1_4,
   libdwarf,
   libselinux,
   libsepol,
@@ -43,20 +43,20 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "odamex";
-  version = "12.1.0";
+  version = "12.2.0";
 
   src = fetchFromGitHub {
     owner = "odamex";
     repo = "odamex";
     tag = finalAttrs.version;
-    hash = "sha256-kLI1gdGH5NXJ8YI1tR0N5W6yvGZ+7302z0QLl2j+b0k=";
+    hash = "sha256-cRQtY4C0gjzheE4cG8aPjzAoPf/Hm05a6tidsbce7uM=";
     fetchSubmodules = true;
   };
 
   nativeBuildInputs = [
     cmake
     copyDesktopItems
-    deutex
+    python3
     makeWrapper
     pkg-config
   ]
@@ -71,7 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
     cpptrace
     curl
     expat
-    fltk
+    fltk_1_4
     libdwarf
     libsysprof-capture
     pcre2
@@ -191,7 +191,6 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/odamex/odamex/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.gpl2Only;
     platforms = lib.platforms.unix;
-    broken = stdenv.hostPlatform.isDarwin;
     maintainers = with lib.maintainers; [ eljamm ];
     mainProgram = "odalaunch";
   };
