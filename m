From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/89] freefilesync: pin wxwidgets to 3.3.1
Date: Wed, 04 Mar 2026 22:28:54 +0000
Message-ID: <496714.patch.18f770385773@nixpkgs.nixlore.dev>
In-Reply-To: <496714@nixpkgs.nixlore.dev>
References: <496714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496714/commits/18f77038577361a6f949690ce9b5587cd5cc251e
X-GitHub-Login: maxcabrajac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freefilesync/package.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fr/freefilesync/package.nix b/pkgs/by-name/fr/freefilesync/package.nix
index 3d3b480e49d3..2465edb9a541 100644
--- a/pkgs/by-name/fr/freefilesync/package.nix
+++ b/pkgs/by-name/fr/freefilesync/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   replaceVars,
+  fetchFromGitHub,
   fetchDebianPatch,
   copyDesktopItems,
   pkg-config,
@@ -19,8 +20,16 @@
 }:
 
 let
-  wxwidgets_3_3' = wxwidgets_3_3.overrideAttrs (
+  wxwidgets_3_3_1 = wxwidgets_3_3.overrideAttrs (
     finalAttrs: previousAttrs: {
+      version = "3.3.1";
+      src = fetchFromGitHub {
+        owner = "wxWidgets";
+        repo = "wxWidgets";
+        tag = "v${finalAttrs.version}";
+        fetchSubmodules = true;
+        hash = "sha256-eYmZrh9lvDnJ3VAS+TllT21emtKBPAOhqIULw1dTPhk=";
+      };
       patches = [
         ./wxcolorhook.patch
       ];
@@ -78,7 +87,7 @@ stdenv.mkDerivation (finalAttrs: {
     libidn2
     libssh2
     openssl
-    wxwidgets_3_3'
+    wxwidgets_3_3_1
   ];
 
   env.NIX_CFLAGS_COMPILE = toString [
