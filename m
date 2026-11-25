From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cadabra2: 2.5.14-p1 -> 2.6.1
Date: Wed, 25 Nov 2026 07:20:54 +0000
Message-ID: <592870.patch.40f525040df8@nixpkgs.nixlore.dev>
In-Reply-To: <592870@nixpkgs.nixlore.dev>
References: <592870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592870/commits/40f525040df8b943bb05ef9ec3eddd2d6b74ef85
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/kpeeters/cadabra2/releases/tag/2.6.1
---
 pkgs/by-name/ca/cadabra2/package.nix | 32 ++++++++--------------------
 1 file changed, 9 insertions(+), 23 deletions(-)

diff --git a/pkgs/by-name/ca/cadabra2/package.nix b/pkgs/by-name/ca/cadabra2/package.nix
index f8a2af5bb9ea..3720c7593a29 100644
--- a/pkgs/by-name/ca/cadabra2/package.nix
+++ b/pkgs/by-name/ca/cadabra2/package.nix
@@ -2,18 +2,17 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch2,
 
   cmake,
   pkg-config,
   makeBinaryWrapper,
-  wrapGAppsHook3,
+  wrapGAppsHook4,
   nix-update-script,
 
   boost,
-  glibmm_2_4,
+  glibmm_2_68,
   gmpxx,
-  gtkmm3,
+  gtkmm4,
   jsoncpp,
   onetbb,
   openssl,
@@ -42,28 +41,16 @@ assert lib.assertMsg (
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cadabra2";
-  version = "2.5.14-p1";
+  version = "2.6.1";
 
   src = fetchFromGitHub {
     owner = "kpeeters";
     repo = "cadabra2";
     tag = finalAttrs.version;
     fetchSubmodules = true;
-    hash = "sha256-Pbk9SmJ64CZ+yxMj53JpxULBQye2ETDi8xNKw38cC9k=";
+    hash = "sha256-TzvZDBoqmgT6HyQSsECrviKTfF8/bHgf1PlmYBSdYIg=";
   };
 
-  patches = [
-    # Backport a MicroTeX fix for fontconfig >= 2.18.
-    # Remove once cadabra2 updates its MicroTeX submodule to 7944eb4 or later.
-    (fetchpatch2 {
-      name = "microtex-fix-recent-fontconfig-build.patch";
-      url = "https://github.com/kpeeters/MicroTeX/commit/7944eb496dec1b7ff8af4c13e0cfee279eea30b8.patch?full_index=1";
-      extraPrefix = "submodules/microtex/";
-      stripLen = 1;
-      hash = "sha256-mobQF8uZGF1bdddYoyAxrZ4XhbMwUuK8kLwjmVrZZh0=";
-    })
-  ];
-
   postPatch = ''
     substituteInPlace CMakeLists.txt \
       --replace-fail 'MESSAGE(FATAL_ERROR "Building with -DPACKAGING_MODE=ON also requires -DCMAKE_INSTALL_PREFIX=/usr")' ""
@@ -90,11 +77,11 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
     python3
   ]
-  ++ lib.optional enableFrontend wrapGAppsHook3;
+  ++ lib.optional enableFrontend wrapGAppsHook4;
 
   buildInputs = [
     boost
-    glibmm_2_4
+    glibmm_2_68
     gmpxx
     jsoncpp
     onetbb
@@ -102,7 +89,7 @@ stdenv.mkDerivation (finalAttrs: {
     python3.pkgs.pybind11
     sqlite
   ]
-  ++ lib.optional enableFrontend gtkmm3;
+  ++ lib.optional enableFrontend gtkmm4;
 
   propagatedBuildInputs = with python3.pkgs; [
     matplotlib
@@ -131,8 +118,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   versionCheckProgramArg = "--version";
-  #doInstallCheck = !enableBuildAsCppLibrary;
-  doInstallCheck = false; # FIXME: remove this line and uncomment the above after next release
+  doInstallCheck = !enableBuildAsCppLibrary;
 
   passthru.updateScript = nix-update-script { };
 
