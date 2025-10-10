From: "June Stepp" <git@junestepp.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ankiAddons: fix update scripts
Date: Fri, 10 Oct 2025 00:01:05 +0000
Message-ID: <450498.patch.444c2e8bbf49@nixpkgs.nixlore.dev>
In-Reply-To: <450498@nixpkgs.nixlore.dev>
References: <450498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450498/commits/444c2e8bbf494e8022d01123eb4db8dde3698ea9
X-GitHub-Login: JuneStepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-update previously identified `anki-utils.nix` as every add-on's
source file.
---
 pkgs/by-name/an/anki/addons/anki-connect/default.nix      | 6 +++---
 pkgs/by-name/an/anki/addons/anki-utils.nix                | 8 --------
 .../an/anki/addons/reviewer-refocus-card/default.nix      | 2 +-
 3 files changed, 4 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/an/anki/addons/anki-connect/default.nix b/pkgs/by-name/an/anki/addons/anki-connect/default.nix
index 41c41262ae70..9f401e93ce60 100644
--- a/pkgs/by-name/an/anki/addons/anki-connect/default.nix
+++ b/pkgs/by-name/an/anki/addons/anki-connect/default.nix
@@ -2,7 +2,7 @@
   lib,
   anki-utils,
   fetchFromSourcehut,
-  nix-update-script,
+  gitUpdater,
 }:
 anki-utils.buildAnkiAddon (finalAttrs: {
   pname = "anki-connect";
@@ -10,11 +10,11 @@ anki-utils.buildAnkiAddon (finalAttrs: {
   src = fetchFromSourcehut {
     owner = "~foosoft";
     repo = "anki-connect";
-    rev = finalAttrs.version;
+    tag = finalAttrs.version;
     hash = "sha256-ZPjGqyxTyLg5DtOUPJWCBC/IMfDVxtWt86VeFrsE41k=";
   };
   sourceRoot = "${finalAttrs.src.name}/plugin";
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = gitUpdater { };
   meta = {
     description = ''
       Enable external applications such as Yomichan to communicate
diff --git a/pkgs/by-name/an/anki/addons/anki-utils.nix b/pkgs/by-name/an/anki/addons/anki-utils.nix
index f27d4f511c57..49bb331a0774 100644
--- a/pkgs/by-name/an/anki/addons/anki-utils.nix
+++ b/pkgs/by-name/an/anki/addons/anki-utils.nix
@@ -13,9 +13,6 @@
       finalAttrs:
       {
         pname,
-        version,
-        src,
-        sourceRoot ? "",
         configurePhase ? ''
           runHook preConfigure
           runHook postConfigure
@@ -26,7 +23,6 @@
         '',
         dontPatchELF ? true,
         dontStrip ? true,
-        nativeBuildInputs ? [ ],
         passthru ? { },
         meta ? { },
         # Script run after "user_files" folder is populated.
@@ -37,14 +33,10 @@
       }:
       {
         inherit
-          version
-          src
-          sourceRoot
           configurePhase
           buildPhase
           dontPatchELF
           dontStrip
-          nativeBuildInputs
           ;
 
         pname = "anki-addon-${pname}";
diff --git a/pkgs/by-name/an/anki/addons/reviewer-refocus-card/default.nix b/pkgs/by-name/an/anki/addons/reviewer-refocus-card/default.nix
index 6fde24afd22e..75946b0eb7ec 100644
--- a/pkgs/by-name/an/anki/addons/reviewer-refocus-card/default.nix
+++ b/pkgs/by-name/an/anki/addons/reviewer-refocus-card/default.nix
@@ -6,7 +6,7 @@
 }:
 anki-utils.buildAnkiAddon (finalAttrs: {
   pname = "reviewer-refocus-card";
-  version = "0-unstable-2022-12-24";
+  version = "0.3.0-unstable-2022-12-24";
   src = fetchFromGitHub {
     owner = "glutanimate";
     repo = "anki-addons-misc";
