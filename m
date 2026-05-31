From: "isabel" <isabel@isabelroses.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ifuse: 1.1.4+date=2022-04-04 -> 1.2.1
Date: Sun, 31 May 2026 09:27:22 +0000
Message-ID: <526268.patch.2149c4333dfe@nixpkgs.nixlore.dev>
In-Reply-To: <526268@nixpkgs.nixlore.dev>
References: <526268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526268/commits/2149c4333dfeda24050ca9a575e8e227424b04bb
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/libimobiledevice/ifuse/compare/6f5b8e410f9615b3369ca5eb5367745e13d83b92...6f5b8e410f9615b3369ca5eb5367745e13d83b92
---
 pkgs/by-name/if/ifuse/package.nix | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/if/ifuse/package.nix b/pkgs/by-name/if/ifuse/package.nix
index 677f72cfa172..9fff0c411f0e 100644
--- a/pkgs/by-name/if/ifuse/package.nix
+++ b/pkgs/by-name/if/ifuse/package.nix
@@ -4,20 +4,24 @@
   fetchFromGitHub,
   autoreconfHook,
   pkg-config,
-  fuse,
+  fuse3,
   usbmuxd,
   libimobiledevice,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "ifuse";
-  version = "1.1.4+date=2022-04-04";
+  version = "1.2.1";
 
   src = fetchFromGitHub {
     owner = "libimobiledevice";
     repo = "ifuse";
-    rev = "6f5b8e410f9615b3369ca5eb5367745e13d83b92";
-    hash = "sha256-KbuJLS2BWua9DnhLv2KtsQObin0PQwXQwEdgi3lSAPk=";
+    tag = finalAttrs.version;
+    hash = "sha256-STMELfxbWf2W6NKKqBxgbQLZpYXv9N0cDLgHho5PRYM=";
+  };
+
+  env = {
+    VER = finalAttrs.version;
   };
 
   nativeBuildInputs = [
@@ -26,7 +30,7 @@ stdenv.mkDerivation {
   ];
 
   buildInputs = [
-    fuse
+    fuse3
     usbmuxd
     libimobiledevice
   ];
@@ -45,4 +49,4 @@ stdenv.mkDerivation {
     maintainers = [ ];
     mainProgram = "ifuse";
   };
-}
+})
