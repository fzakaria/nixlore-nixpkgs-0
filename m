From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.mirage-flow:_4.0.2_=E2=86=92_5.0.0?=
Date: Thu, 04 Dec 2025 19:01:21 +0000
Message-ID: <467897.patch.a4ee51b1a7b5@nixpkgs.nixlore.dev>
In-Reply-To: <467897@nixpkgs.nixlore.dev>
References: <467897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467897/commits/a4ee51b1a7b55563cf09845f9ec52800444fc0a4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 029091fc68f9552054665f96d69311affcf3ee83)
---
 .../ocaml-modules/mirage-flow/combinators.nix        |  6 ++----
 .../ocaml-modules/mirage-flow/default.nix            | 12 +++++-------
 pkgs/development/ocaml-modules/mirage-flow/unix.nix  | 11 ++---------
 3 files changed, 9 insertions(+), 20 deletions(-)

diff --git a/pkgs/development/ocaml-modules/mirage-flow/combinators.nix b/pkgs/development/ocaml-modules/mirage-flow/combinators.nix
index 9370117bcc10..f541c53ea100 100644
--- a/pkgs/development/ocaml-modules/mirage-flow/combinators.nix
+++ b/pkgs/development/ocaml-modules/mirage-flow/combinators.nix
@@ -4,7 +4,7 @@
   lwt,
   logs,
   cstruct,
-  mirage-clock,
+  mirage-mtime,
 }:
 
 buildDunePackage {
@@ -12,13 +12,11 @@ buildDunePackage {
 
   inherit (mirage-flow) version src;
 
-  duneVersion = "3";
-
   propagatedBuildInputs = [
     lwt
     logs
     cstruct
-    mirage-clock
+    mirage-mtime
     mirage-flow
   ];
 
diff --git a/pkgs/development/ocaml-modules/mirage-flow/default.nix b/pkgs/development/ocaml-modules/mirage-flow/default.nix
index c1239ce00f25..6957aa3f0014 100644
--- a/pkgs/development/ocaml-modules/mirage-flow/default.nix
+++ b/pkgs/development/ocaml-modules/mirage-flow/default.nix
@@ -7,15 +7,13 @@
   lwt,
 }:
 
-buildDunePackage rec {
+buildDunePackage (finalAttrs: {
   pname = "mirage-flow";
-  version = "4.0.2";
-
-  minimalOCamlVersion = "4.05";
+  version = "5.0.0";
 
   src = fetchurl {
-    url = "https://github.com/mirage/mirage-flow/releases/download/v${version}/mirage-flow-${version}.tbz";
-    hash = "sha256-SGXj3S4b53O9JENUFuMl3I+QoiZ0QSrYu7zTet7q+1o=";
+    url = "https://github.com/mirage/mirage-flow/releases/download/v${finalAttrs.version}/mirage-flow-${finalAttrs.version}.tbz";
+    hash = "sha256-N8p5yuDtmycLh3Eu3LOXpd7Eqzk1eygQfgDapshVMyM=";
   };
 
   propagatedBuildInputs = [
@@ -30,4 +28,4 @@ buildDunePackage rec {
     license = lib.licenses.isc;
     maintainers = [ lib.maintainers.vbgl ];
   };
-}
+})
diff --git a/pkgs/development/ocaml-modules/mirage-flow/unix.nix b/pkgs/development/ocaml-modules/mirage-flow/unix.nix
index 3571676f395d..3bacb8f16123 100644
--- a/pkgs/development/ocaml-modules/mirage-flow/unix.nix
+++ b/pkgs/development/ocaml-modules/mirage-flow/unix.nix
@@ -3,7 +3,7 @@
   fmt,
   logs,
   mirage-flow,
-  ocaml_lwt,
+  lwt,
   cstruct,
   alcotest,
   mirage-flow-combinators,
@@ -14,18 +14,11 @@ buildDunePackage {
 
   inherit (mirage-flow) version src;
 
-  duneVersion = "3";
-
-  # Make tests compatible with alcotest 1.4.0
-  postPatch = ''
-    substituteInPlace test/test.ml --replace 'Fmt.kstrf Alcotest.fail' 'Fmt.kstrf (fun s -> Alcotest.fail s)'
-  '';
-
   propagatedBuildInputs = [
     fmt
     logs
     mirage-flow
-    ocaml_lwt
+    lwt
     cstruct
   ];
 
