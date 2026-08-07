From: "rina" <k@rina.fyi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.odoc: remove `cmdliner_1` override for 3.2 and newer
Date: Fri, 07 Aug 2026 06:34:57 +0000
Message-ID: <550099.patch.81cc39b691e0@nixpkgs.nixlore.dev>
In-Reply-To: <550099@nixpkgs.nixlore.dev>
References: <550099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550099/commits/81cc39b691e058f1aca7d102a337b75ee220d851
X-GitHub-Login: katrinafyi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's no longer needed after the test fixes in 3.2:

https://github.com/ocaml/odoc/commit/4fa086b11d14962f41d9717f03a9d8413a8c20dd

This moves the override into the `default.nix` so we can conditionally
apply the override for versions below 3.2.0.

Tested:

    nix-build -A ocamlPackages.odoc
---
 pkgs/development/ocaml-modules/odoc/default.nix | 8 ++++----
 pkgs/top-level/ocaml-packages.nix               | 4 +---
 2 files changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/ocaml-modules/odoc/default.nix b/pkgs/development/ocaml-modules/odoc/default.nix
index ab2f8557e0d6..3c5cbc624a0b 100644
--- a/pkgs/development/ocaml-modules/odoc/default.nix
+++ b/pkgs/development/ocaml-modules/odoc/default.nix
@@ -4,9 +4,9 @@
   ocaml-crunch,
   astring,
   cmdliner,
+  cmdliner_1,
   cppo,
   fpath,
-  result,
   tyxml,
   markup,
   yojson,
@@ -18,7 +18,7 @@
   fmt,
 }:
 
-buildDunePackage {
+buildDunePackage (self: {
   pname = "odoc";
   inherit (odoc-parser) version src;
 
@@ -28,7 +28,7 @@ buildDunePackage {
   ];
   buildInputs = [
     astring
-    cmdliner
+    (if lib.versionAtLeast self.version "3.2.0" then cmdliner else cmdliner_1)
     fpath
     tyxml
     odoc-parser
@@ -63,4 +63,4 @@ buildDunePackage {
     homepage = "https://github.com/ocaml/odoc";
     changelog = "https://github.com/ocaml/odoc/blob/${odoc-parser.version}/CHANGES.md";
   };
-}
+})
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 171e217a2bc7..d9e14780fdd3 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1649,9 +1649,7 @@ let
 
         odig = callPackage ../development/ocaml-modules/odig { };
 
-        odoc = callPackage ../development/ocaml-modules/odoc {
-          cmdliner = cmdliner_1;
-        };
+        odoc = callPackage ../development/ocaml-modules/odoc { };
 
         odoc-parser = callPackage ../development/ocaml-modules/odoc-parser { };
 
