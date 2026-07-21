From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] adl: various
Date: Tue, 21 Jul 2026 19:51:18 +0000
Message-ID: <544322.patch.29441cdcc401@nixpkgs.nixlore.dev>
In-Reply-To: <544322@nixpkgs.nixlore.dev>
References: <544322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544322/commits/29441cdcc401546afd9a61da7947ee776bc1fa6f
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- switch ueberzug->ueberzugpp
- add `runHooks` {pre,post}Install
- move old `buildInputs` to `makeWrapper` call
- add `pkgs.coreutils`, `pkgs.getopt`, and `pkgs.gnused` to
  `makeWrapper` PATH prefix
- add `pkgs.bashNonInteractive` as buildInput (for `patchShebangs`)
- enable `installCheck`
- add `versionCheckHook` to `nativeInstallCheckInputs`
---
 pkgs/by-name/ad/adl/package.nix | 37 +++++++++++++++++++++++++--------
 1 file changed, 28 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ad/adl/package.nix b/pkgs/by-name/ad/adl/package.nix
index 8d9afd647c21..47fd45615e25 100644
--- a/pkgs/by-name/ad/adl/package.nix
+++ b/pkgs/by-name/ad/adl/package.nix
@@ -3,13 +3,18 @@
   stdenvNoCC,
   fetchFromGitHub,
   makeWrapper,
+  versionCheckHook,
   animdl,
+  bashNonInteractive,
+  coreutils,
   frece,
   fzf,
+  getopt,
+  gnused,
   mpv,
   perl,
   trackma,
-  ueberzug,
+  ueberzugpp,
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "adl";
@@ -26,24 +31,38 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   # https://github.com/RaitaroH/adl#requirements
   buildInputs = [
-    animdl
-    frece
-    fzf
-    mpv
-    perl
-    trackma
-    ueberzug
+    bashNonInteractive
   ];
 
   dontBuild = true;
 
   installPhase = ''
+    runHook postInstall
+
     mkdir -p $out/bin
     cp $src/adl $out/bin
     wrapProgram $out/bin/adl \
-      --prefix PATH : ${lib.makeBinPath finalAttrs.buildInputs}
+      --prefix PATH : ${
+        lib.makeBinPath [
+          coreutils
+          animdl
+          frece
+          fzf
+          getopt
+          gnused
+          mpv
+          perl
+          trackma
+          ueberzugpp
+        ]
+      }
+
+    runHook preInstall
   '';
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
   meta = {
     homepage = "https://github.com/RaitaroH/adl";
     description = "Popcorn anime scraper/downloader + trackma wrapper";
