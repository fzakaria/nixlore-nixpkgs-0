From: "Thomas Butter" <tbutter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mystmd: 1.9.0 -> 1.9.1
Date: Mon, 25 May 2026 10:27:20 +0000
Message-ID: <523946.patch.3eb2a1b52a0c@nixpkgs.nixlore.dev>
In-Reply-To: <523946@nixpkgs.nixlore.dev>
References: <523946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523946/commits/3eb2a1b52a0c415ae4c0c933670fe32ae416e9b4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 609f02dc3752e5db55c214026d94f8f691045497)
---
 pkgs/by-name/my/mystmd/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/my/mystmd/package.nix b/pkgs/by-name/my/mystmd/package.nix
index 7cb2d9c3565e..99e17b03767c 100644
--- a/pkgs/by-name/my/mystmd/package.nix
+++ b/pkgs/by-name/my/mystmd/package.nix
@@ -7,11 +7,12 @@
   stdenv,
   testers,
   nix-update-script,
+  makeWrapper,
   writableTmpDirAsHomeHook,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "mystmd";
-  version = "1.9.0";
+  version = "1.9.1";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -20,7 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "jupyter-book";
     repo = "mystmd";
     tag = "mystmd@${finalAttrs.version}";
-    hash = "sha256-gAUfL2sTdTmslPuOnkeTwv/GmarM5nWpxjg3KPL+1fs=";
+    hash = "sha256-SopL2yIFWWCMm7afjkMrG4Z7Ohxxb5gfCrKNRX5tyo8=";
   };
 
   node_modules = stdenv.mkDerivation {
@@ -31,6 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
       bun
       nodejs
       writableTmpDirAsHomeHook
+      makeWrapper
     ];
 
     dontConfigure = true;
@@ -69,6 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     bun
     nodejs
+    makeWrapper
   ];
 
   buildInputs = [
@@ -92,7 +95,7 @@ stdenv.mkDerivation (finalAttrs: {
     cp -r node_modules $out/lib/
     cp -r packages $out/lib/
     install -D packages/mystmd/dist/myst.cjs $out/bin/myst
-
+    wrapProgram $out/bin/myst --prefix PATH : ${lib.makeBinPath [ nodejs ]}
     runHook postInstall
   '';
 
