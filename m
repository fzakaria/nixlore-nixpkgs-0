From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] calf: 0.90.6 -> 0.90.9
Date: Sat, 21 Nov 2026 04:28:51 +0000
Message-ID: <591147.patch.ff7d49c58a7a@nixpkgs.nixlore.dev>
In-Reply-To: <591147@nixpkgs.nixlore.dev>
References: <591147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591147/commits/ff7d49c58a7a2ca72cee8c668603a3a17289e5d2
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/calf-studio-gear/calf/compare/0.90.6...0.90.9

Changelog: https://github.com/calf-studio-gear/calf/blob/0.90.9/ChangeLog
---
 pkgs/by-name/ca/calf/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ca/calf/package.nix b/pkgs/by-name/ca/calf/package.nix
index 63f5a6de9b7e..d9d1134bf2db 100644
--- a/pkgs/by-name/ca/calf/package.nix
+++ b/pkgs/by-name/ca/calf/package.nix
@@ -13,15 +13,20 @@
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
 
+  postPatch = ''
+    substituteInPlace CMakeLists.txt src/CMakeLists.txt \
+      --replace-fail '"''${CMAKE_INSTALL_PREFIX}/''${CMAKE_INSTALL_LIBDIR}' '"''${CMAKE_INSTALL_FULL_LIBDIR}'
+  '';
+
   outputs = [
     "out"
     "doc"
@@ -47,6 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     homepage = "https://calf-studio-gear.org";
+    changelog = "https://github.com/calf-studio-gear/calf/blob/${finalAttrs.src.tag}/ChangeLog";
     description = "Set of high quality open source audio plugins for musicians";
     license = lib.licenses.lgpl2;
     maintainers = [ ];
