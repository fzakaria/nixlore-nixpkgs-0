From: "Olli Helenius" <liff@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] supercollider: replace `rec` with `finalAttrs`
Date: Sun, 17 Aug 2025 10:36:06 +0000
Message-ID: <434444.patch.f4a2ca1c1c32@nixpkgs.nixlore.dev>
In-Reply-To: <434444@nixpkgs.nixlore.dev>
References: <434444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434444/commits/f4a2ca1c1c32c18ea8b49f3e03e29feb6c725c0c
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/supercollider/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/interpreters/supercollider/default.nix b/pkgs/development/interpreters/supercollider/default.nix
index 45e00a910d6d..7720898e2434 100644
--- a/pkgs/development/interpreters/supercollider/default.nix
+++ b/pkgs/development/interpreters/supercollider/default.nix
@@ -1,7 +1,6 @@
 {
   lib,
   stdenv,
-  mkDerivation,
   fetchurl,
   cmake,
   runtimeShell,
@@ -28,12 +27,12 @@
   runCommand,
 }:
 
-mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "supercollider";
   version = "3.13.1";
 
   src = fetchurl {
-    url = "https://github.com/supercollider/supercollider/releases/download/Version-${version}/SuperCollider-${version}-Source.tar.bz2";
+    url = "https://github.com/supercollider/supercollider/releases/download/Version-${finalAttrs.version}/SuperCollider-${finalAttrs.version}-Source.tar.bz2";
     sha256 = "sha256-aXnAFdqs/bVZMovoDV1P4mv2PtdFD2QuXHjnsnEyMSs=";
   };
 
@@ -110,9 +109,9 @@ mkDerivation rec {
   meta = with lib; {
     description = "Programming language for real time audio synthesis";
     homepage = "https://supercollider.github.io";
-    changelog = "https://github.com/supercollider/supercollider/blob/Version-${version}/CHANGELOG.md";
+    changelog = "https://github.com/supercollider/supercollider/blob/Version-${finalAttrs.version}/CHANGELOG.md";
     maintainers = [ ];
     license = licenses.gpl3Plus;
     platforms = platforms.linux;
   };
-}
+})
