From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.tyxml:_4.6.0_=E2=86=92_5.0.0?=
Date: Fri, 04 Sep 2026 14:41:14 +0000
Message-ID: <559914.patch.5a192a3788b3@nixpkgs.nixlore.dev>
In-Reply-To: <559914@nixpkgs.nixlore.dev>
References: <559914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559914/commits/5a192a3788b30cd1184d3e51dfbef44ccd22e4fc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ocamlPackages.eliom: fix for tyxml 5.0.0
ocamlPackages.tyxml-lwd: make compatible with tyxml 5
---
 pkgs/development/ocaml-modules/eliom/default.nix |  9 +++++++++
 pkgs/development/ocaml-modules/lwd/tyxml-lwd.nix | 14 ++++++++++++++
 pkgs/development/ocaml-modules/tyxml/default.nix | 10 +++++-----
 3 files changed, 28 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/ocaml-modules/eliom/default.nix b/pkgs/development/ocaml-modules/eliom/default.nix
index ff0264561aef..f663b17e7d69 100644
--- a/pkgs/development/ocaml-modules/eliom/default.nix
+++ b/pkgs/development/ocaml-modules/eliom/default.nix
@@ -2,6 +2,7 @@
   buildDunePackage,
   lib,
   fetchFromGitHub,
+  fetchpatch,
   which,
   ocsigen_server,
   lwt_react,
@@ -27,6 +28,14 @@ buildDunePackage (finalAttrs: {
     hash = "sha256-VJHt64XheW+JPZ3pynlOvpTgXf5nE9HCB4K1bWUXmAs=";
   };
 
+  patches = [
+    # Compatibility with tyxml 5.0.0
+    (fetchpatch {
+      url = "https://github.com/ocsigen/eliom/commit/14352fd0280943023306a9870f8a3b49af137325.patch";
+      hash = "sha256-ThvsIBZNCycmR9PDyGZk5TOe0jg7lubIaivCp8pZWqw=";
+    })
+  ];
+
   nativeBuildInputs = [
     which
   ];
diff --git a/pkgs/development/ocaml-modules/lwd/tyxml-lwd.nix b/pkgs/development/ocaml-modules/lwd/tyxml-lwd.nix
index fdf37ae92fe3..c3d186f8157a 100644
--- a/pkgs/development/ocaml-modules/lwd/tyxml-lwd.nix
+++ b/pkgs/development/ocaml-modules/lwd/tyxml-lwd.nix
@@ -1,6 +1,7 @@
 {
   lib,
   buildDunePackage,
+  fetchpatch,
   js_of_ocaml,
   js_of_ocaml-ppx,
   lwd,
@@ -12,6 +13,19 @@ buildDunePackage {
 
   inherit (lwd) version src;
 
+  patches = [
+    # Compatibility with tyxml ≥ 5.0
+    (fetchpatch {
+      url = "https://github.com/let-def/lwd/commit/e226c443d590fdf6086bca397156f74c6a6d93e9.patch";
+      includes = [ "lib/*" ];
+      hash = "sha256-RQAX1wrdSYivkYjPNeBIevk8xbV9JJeMQIIa31TGTo8=";
+    })
+    (fetchpatch {
+      url = "https://github.com/let-def/lwd/commit/29490b8dfd2df85e61e4b68a940ac7db613d1c44.patch";
+      hash = "sha256-Khf8SXqdb+Zo+LoVe+POXmc77jd/chT9XgTJ73oAbdg=";
+    })
+  ];
+
   buildInputs = [ js_of_ocaml-ppx ];
   propagatedBuildInputs = [
     js_of_ocaml
diff --git a/pkgs/development/ocaml-modules/tyxml/default.nix b/pkgs/development/ocaml-modules/tyxml/default.nix
index 13b9351ca824..202b1d03dcd4 100644
--- a/pkgs/development/ocaml-modules/tyxml/default.nix
+++ b/pkgs/development/ocaml-modules/tyxml/default.nix
@@ -6,13 +6,13 @@
   uutf,
 }:
 
-buildDunePackage rec {
+buildDunePackage (finalAttrs: {
   pname = "tyxml";
-  version = "4.6.0";
+  version = "5.0.0";
 
   src = fetchurl {
-    url = "https://github.com/ocsigen/tyxml/releases/download/${version}/tyxml-${version}.tbz";
-    hash = "sha256-v+tnPGtOEgpOykxIRIrdR9w/jQLCtA9j/9zMTpHJAt0=";
+    url = "https://github.com/ocsigen/tyxml/releases/download/${finalAttrs.version}/tyxml-${finalAttrs.version}.tbz";
+    hash = "sha256-xyW7iRj/G2AeeSa3trR5n49Ktw9fup8JcNplfLgsB/I=";
   };
 
   propagatedBuildInputs = [
@@ -30,4 +30,4 @@ buildDunePackage rec {
     ];
   };
 
-}
+})
