From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] calf: 0.90.6 -> 0.90.9
Date: Sun, 08 Nov 2026 10:19:24 +0000
Message-ID: <584890.patch.6f5004f800c1@nixpkgs.nixlore.dev>
In-Reply-To: <584890@nixpkgs.nixlore.dev>
References: <584890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584890/commits/6f5004f800c1f47bdd6041b6f2187362b58c9e0f
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code
---
 pkgs/by-name/ca/calf/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/calf/package.nix b/pkgs/by-name/ca/calf/package.nix
index 63f5a6de9b7e..1ab61e9efed6 100644
--- a/pkgs/by-name/ca/calf/package.nix
+++ b/pkgs/by-name/ca/calf/package.nix
@@ -13,13 +13,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "calf";
-  version = "0.90.6";
+  version = "0.90.9";
 
   src = fetchFromGitHub {
     owner = "calf-studio-gear";
     repo = "calf";
     tag = finalAttrs.version;
-    hash = "sha256-rcMuQFig6BrnyGFyvYaAHmOvabEHGl+1lMNfffLHn1w=";
+    hash = "sha256-ypSoKUeJC8EUc0a5xIYQ/7/mSQKjWLqM4h/UrDRzujs=";
   };
 
   outputs = [
@@ -29,7 +29,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
-  cmakeFlags = [ (lib.cmakeBool "WANT_GUI" false) ];
+  cmakeFlags = [
+    (lib.cmakeBool "WANT_GUI" false)
+    # upstream appends CMAKE_INSTALL_LIBDIR to CMAKE_INSTALL_PREFIX, so it must be relative
+    (lib.cmakeFeature "CMAKE_INSTALL_LIBDIR" "lib")
+  ];
 
   nativeBuildInputs = [
     cmake
