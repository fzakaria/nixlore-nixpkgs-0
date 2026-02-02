From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opaline: remove top-level inherit, modernize
Date: Mon, 02 Feb 2026 13:21:16 +0000
Message-ID: <486283.patch.d91b0acfc0d0@nixpkgs.nixlore.dev>
In-Reply-To: <486283@nixpkgs.nixlore.dev>
References: <486283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486283/commits/d91b0acfc0d051111918492ae0edddd67d84457a
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opaline/package.nix | 22 +++++++++++++++-------
 pkgs/top-level/all-packages.nix     |  2 --
 2 files changed, 15 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/op/opaline/package.nix b/pkgs/by-name/op/opaline/package.nix
index f65c5cd3634d..cc67e81eec42 100644
--- a/pkgs/by-name/op/opaline/package.nix
+++ b/pkgs/by-name/op/opaline/package.nix
@@ -1,21 +1,29 @@
 {
   lib,
   stdenv,
+  buildPackages,
   fetchFromGitHub,
-  ocamlPackages,
 }:
-
-stdenv.mkDerivation rec {
+let
+  inherit (buildPackages) ocamlPackages;
+in
+stdenv.mkDerivation (finalAttrs: {
   version = "0.3.3";
   pname = "opaline";
 
   src = fetchFromGitHub {
     owner = "jaapb";
     repo = "opaline";
-    rev = "v${version}";
-    sha256 = "sha256-6htaiFIcRMUYWn0U7zTNfCyDaTgDEvPch2q57qzvND4=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-6htaiFIcRMUYWn0U7zTNfCyDaTgDEvPch2q57qzvND4=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  # needed for pkgsStatic.opaline
+  depsBuildBuild = [ buildPackages.stdenv.cc ];
+
   nativeBuildInputs = with ocamlPackages; [
     ocaml
     findlib
@@ -32,7 +40,7 @@ stdenv.mkDerivation rec {
     mainProgram = "opaline";
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.vbgl ];
-    inherit (src.meta) homepage;
+    homepage = "https://github.com/jaapb/opaline";
     inherit (ocamlPackages.ocaml.meta) platforms;
   };
-}
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 66b9024e7295..582265237226 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1911,8 +1911,6 @@ with pkgs;
 
   online-judge-tools = with python3.pkgs; toPythonApplication online-judge-tools;
 
-  opaline = callPackage ../by-name/op/opaline/package.nix { inherit ocamlPackages; };
-
   inherit (ocamlPackages) patdiff;
 
   patool = with python3Packages; toPythonApplication patool;
