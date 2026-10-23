From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.js=5Fof=5Focaml:_6.4.1_=E2=86=92_6.5.?= =?utf-8?q?0?=
Date: Fri, 23 Oct 2026 15:54:14 +0000
Message-ID: <577926.patch.b83b69a5437a@nixpkgs.nixlore.dev>
In-Reply-To: <577926@nixpkgs.nixlore.dev>
References: <577926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577926/commits/b83b69a5437a4a9edbd15644c7a895ee0d3eb7e9
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/ocaml/js_of_ocaml/compiler.nix | 3 ++-
 pkgs/development/tools/ocaml/js_of_ocaml/toplevel.nix | 6 +++++-
 2 files changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/ocaml/js_of_ocaml/compiler.nix b/pkgs/development/tools/ocaml/js_of_ocaml/compiler.nix
index 49db27365957..b3c2ec45e6ee 100644
--- a/pkgs/development/tools/ocaml/js_of_ocaml/compiler.nix
+++ b/pkgs/development/tools/ocaml/js_of_ocaml/compiler.nix
@@ -12,7 +12,7 @@
   sedlex,
   version ?
     if lib.versionAtLeast ocaml.version "4.13" then
-      "6.4.1"
+      "6.5.0"
     else if lib.versionAtLeast ocaml.version "4.11" then
       "6.0.1"
     else
@@ -27,6 +27,7 @@ buildDunePackage {
     url = "https://github.com/ocsigen/js_of_ocaml/releases/download/${version}/js_of_ocaml-${version}.tbz";
     hash =
       {
+        "6.5.0" = "sha256-qZHOJRdaWhMkDIv2Q1S4814KjXIjuQvvAboyvG+SnPQ=";
         "6.4.1" = "sha256-5Zu//K76ujGRYgVWUUt/U7sySeP4gaBw1yckI03/2Bk=";
         "6.3.2" = "sha256-qTr8llTsNGRwH7zg3M86i+uVCKyxLGBFd2vyzxBsq8A=";
         "6.2.0" = "sha256-fMZBd40bFyo1KogzPuDoxiE2WgrPzZuH44v9243Spdo=";
diff --git a/pkgs/development/tools/ocaml/js_of_ocaml/toplevel.nix b/pkgs/development/tools/ocaml/js_of_ocaml/toplevel.nix
index 4dd25479cedd..cd9f3aabe5bc 100644
--- a/pkgs/development/tools/ocaml/js_of_ocaml/toplevel.nix
+++ b/pkgs/development/tools/ocaml/js_of_ocaml/toplevel.nix
@@ -1,13 +1,17 @@
 {
   buildDunePackage,
   js_of_ocaml-compiler,
+  js_of_ocaml,
   ppxlib,
 }:
 
 buildDunePackage {
   pname = "js_of_ocaml-toplevel";
   inherit (js_of_ocaml-compiler) src version;
-  buildInputs = [ ppxlib ];
+  buildInputs = [
+    ppxlib
+    js_of_ocaml
+  ];
   propagatedBuildInputs = [ js_of_ocaml-compiler ];
   meta = js_of_ocaml-compiler.meta // {
     mainProgram = "jsoo_mktop";
