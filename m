From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.xtmpl:_0.19.0_=E2=86=92_1.1.0?=
Date: Fri, 19 Sep 2025 04:26:08 +0000
Message-ID: <444213.patch.66ab321a00c8@nixpkgs.nixlore.dev>
In-Reply-To: <444213@nixpkgs.nixlore.dev>
References: <444213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444213/commits/66ab321a00c88c6b631abf84cb095531599e5250
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ocamlPackages.stog: 1.0.0 → 1.1.0
---
 pkgs/applications/misc/stog/default.nix          | 9 ++++-----
 pkgs/development/ocaml-modules/xtmpl/default.nix | 9 +++++----
 pkgs/development/ocaml-modules/xtmpl/ppx.nix     | 2 --
 3 files changed, 9 insertions(+), 11 deletions(-)

diff --git a/pkgs/applications/misc/stog/default.nix b/pkgs/applications/misc/stog/default.nix
index e00289353842..2b750ff6cae1 100644
--- a/pkgs/applications/misc/stog/default.nix
+++ b/pkgs/applications/misc/stog/default.nix
@@ -22,19 +22,18 @@
 
 buildDunePackage rec {
   pname = "stog";
-  version = "1.0.0";
+  version = "1.1.0";
   minimalOCamlVersion = "4.13";
   src = fetchFromGitLab {
     domain = "framagit.org";
     owner = "zoggy";
     repo = "stog";
-    rev = version;
-    hash = "sha256-hMb6D6VSq2o2NjycwxZt3mZKy1FR+3afEwbOmTc991g=";
+    tag = version;
+    hash = "sha256-seaVco5AoOxjEuw8zYsrA25vcyo1Un3eUJUU9FT57WU=";
   };
 
   nativeBuildInputs = [ menhir ];
   buildInputs = [
-    fmt
     lwt_ppx
     ocf_ppx
     ppx_blob
@@ -43,11 +42,11 @@ buildDunePackage rec {
   propagatedBuildInputs = [
     dune-build-info
     dune-site
+    fmt
     higlo
     logs
     lwt
     ocf
-    ppx_blob
     ptime
     uri
     uutf
diff --git a/pkgs/development/ocaml-modules/xtmpl/default.nix b/pkgs/development/ocaml-modules/xtmpl/default.nix
index 7350e31df8c6..b6ba79499a6b 100644
--- a/pkgs/development/ocaml-modules/xtmpl/default.nix
+++ b/pkgs/development/ocaml-modules/xtmpl/default.nix
@@ -3,6 +3,7 @@
   buildDunePackage,
   fetchFromGitLab,
   iri,
+  logs,
   re,
   sedlex,
   uutf,
@@ -10,18 +11,18 @@
 
 buildDunePackage rec {
   pname = "xtmpl";
-  version = "0.19.0";
-  duneVersion = "3";
+  version = "1.1.0";
   src = fetchFromGitLab {
     domain = "framagit.org";
     owner = "zoggy";
     repo = "xtmpl";
-    rev = version;
-    sha256 = "sha256:0vwj0aayg60wm98d91fg3hmj90730liljy4cn8771dpxvz8m07bw";
+    tag = version;
+    hash = "sha256-CgVbSjHuRp+5IZdfkxGzaBP8p7pQdXu6S/MMgiPMw3E=";
   };
 
   propagatedBuildInputs = [
     iri
+    logs
     re
     sedlex
     uutf
diff --git a/pkgs/development/ocaml-modules/xtmpl/ppx.nix b/pkgs/development/ocaml-modules/xtmpl/ppx.nix
index 39200face2cd..3206c31bac17 100644
--- a/pkgs/development/ocaml-modules/xtmpl/ppx.nix
+++ b/pkgs/development/ocaml-modules/xtmpl/ppx.nix
@@ -6,8 +6,6 @@
 
 buildDunePackage {
   pname = "xtmpl_ppx";
-  minimalOCamlVersion = "4.11";
-  duneVersion = "3";
 
   inherit (xtmpl) src version;
 
