From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] gnumake: set passthru.updateScript
Date: Sun, 28 Dec 2025 15:08:33 +0000
Message-ID: <474817.patch.89fedefe6aad@nixpkgs.nixlore.dev>
In-Reply-To: <474817@nixpkgs.nixlore.dev>
References: <474817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474817/commits/89fedefe6aadc202a3286bb8d535346f4c8f2f40
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1c96fc458662d498158909e27ccbaadaa662fb41)
---
 .../tools/build-managers/gnumake/default.nix        | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/build-managers/gnumake/default.nix b/pkgs/development/tools/build-managers/gnumake/default.nix
index 15bd19b21e6a..f7c581b90b31 100644
--- a/pkgs/development/tools/build-managers/gnumake/default.nix
+++ b/pkgs/development/tools/build-managers/gnumake/default.nix
@@ -9,6 +9,7 @@
   inBootstrap ? false,
   pkg-config,
   gnumake,
+  directoryListingUpdater,
 }:
 
 let
@@ -52,9 +53,15 @@ stdenv.mkDerivation rec {
   ];
   separateDebugInfo = true;
 
-  passthru.tests = {
-    # make sure that the override doesn't break bootstrapping
-    gnumakeWithGuile = gnumake.override { guileSupport = true; };
+  passthru = {
+    tests = {
+      # make sure that the override doesn't break bootstrapping
+      gnumakeWithGuile = gnumake.override { guileSupport = true; };
+    };
+    updateScript = directoryListingUpdater {
+      inherit pname version;
+      url = "https://ftp.gnu.org/gnu/make/";
+    };
   };
 
   meta = {
