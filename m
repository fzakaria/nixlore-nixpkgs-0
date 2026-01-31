From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] opaline: remove top-level inherit, modernize
Date: Sat, 31 Jan 2026 18:58:18 +0000
Message-ID: <485689.patch.10d6e11f782b@nixpkgs.nixlore.dev>
In-Reply-To: <485689@nixpkgs.nixlore.dev>
References: <485689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485689/commits/10d6e11f782b64a200f8c054ebec6675dd857cfd
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opaline/package.nix | 18 +++++++++++++-----
 pkgs/top-level/all-packages.nix     |  2 --
 2 files changed, 13 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/op/opaline/package.nix b/pkgs/by-name/op/opaline/package.nix
index 2b57a5dd9fc5..858862355df1 100644
--- a/pkgs/by-name/op/opaline/package.nix
+++ b/pkgs/by-name/op/opaline/package.nix
@@ -1,10 +1,13 @@
 {
   lib,
   stdenv,
+  buildPackages,
   fetchFromGitHub,
-  ocamlPackages,
 }:
-
+let
+  # needed for pkgsStatic
+  inherit (buildPackages.buildPackages) ocamlPackages;
+in
 stdenv.mkDerivation (finalAttrs: {
   version = "0.3.3";
   pname = "opaline";
@@ -12,10 +15,15 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "jaapb";
     repo = "opaline";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-6htaiFIcRMUYWn0U7zTNfCyDaTgDEvPch2q57qzvND4=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-6htaiFIcRMUYWn0U7zTNfCyDaTgDEvPch2q57qzvND4=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  depsBuildBuild = [ buildPackages.stdenv.cc ];
+
   nativeBuildInputs = with ocamlPackages; [
     ocaml
     findlib
@@ -32,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "opaline";
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.vbgl ];
-    inherit (finalAttrs.src.meta) homepage;
+    homepage = "https://github.com/jaapb/opaline";
     inherit (ocamlPackages.ocaml.meta) platforms;
   };
 })
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b9ecbc592cf0..56710e0eb31d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1899,8 +1899,6 @@ with pkgs;
 
   online-judge-tools = with python3.pkgs; toPythonApplication online-judge-tools;
 
-  opaline = callPackage ../by-name/op/opaline/package.nix { inherit ocamlPackages; };
-
   inherit (ocamlPackages) patdiff;
 
   patool = with python3Packages; toPythonApplication patool;
