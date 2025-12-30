From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Revert "gnumake: set passthru.updateScript"
Date: Tue, 30 Dec 2025 13:44:22 +0000
Message-ID: <475316.patch.ab68df498040@nixpkgs.nixlore.dev>
In-Reply-To: <475316@nixpkgs.nixlore.dev>
References: <475316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475316/commits/ab68df4980407d3ccec8c4f7b3c054784c62d2e0
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 1c96fc458662d498158909e27ccbaadaa662fb41.

Seems to take too long.
---
 .../tools/build-managers/gnumake/default.nix        | 13 +++----------
 1 file changed, 3 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/tools/build-managers/gnumake/default.nix b/pkgs/development/tools/build-managers/gnumake/default.nix
index 277f9be89d16..8929ff08c0a9 100644
--- a/pkgs/development/tools/build-managers/gnumake/default.nix
+++ b/pkgs/development/tools/build-managers/gnumake/default.nix
@@ -9,7 +9,6 @@
   inBootstrap ? false,
   pkg-config,
   gnumake,
-  directoryListingUpdater,
 }:
 
 let
@@ -53,15 +52,9 @@ stdenv.mkDerivation (finalAttrs: {
   ];
   separateDebugInfo = true;
 
-  passthru = {
-    tests = {
-      # make sure that the override doesn't break bootstrapping
-      gnumakeWithGuile = gnumake.override { guileSupport = true; };
-    };
-    updateScript = directoryListingUpdater {
-      inherit (finalAttrs) pname version;
-      url = "https://ftp.gnu.org/gnu/make/";
-    };
+  passthru.tests = {
+    # make sure that the override doesn't break bootstrapping
+    gnumakeWithGuile = gnumake.override { guileSupport = true; };
   };
 
   meta = {
