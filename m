From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.camlpdf:_2.8_=E2=86=92_2.8.1?=
Date: Tue, 13 Jan 2026 15:32:58 +0000
Message-ID: <479722.patch.b6227e142dd5@nixpkgs.nixlore.dev>
In-Reply-To: <479722@nixpkgs.nixlore.dev>
References: <479722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479722/commits/b6227e142dd5cc0fae757844c5409f4cc443929f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ocamlPackages.cpdf: 2.8 → 2.8.1

(cherry picked from commit 914aa19bdfdf18a7b5826100e298eeed8da90a01)
---
 pkgs/development/ocaml-modules/camlpdf/default.nix | 10 +++++-----
 pkgs/development/ocaml-modules/cpdf/default.nix    | 10 +++++-----
 2 files changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/ocaml-modules/camlpdf/default.nix b/pkgs/development/ocaml-modules/camlpdf/default.nix
index 9cf902601189..a98d7a5e085c 100644
--- a/pkgs/development/ocaml-modules/camlpdf/default.nix
+++ b/pkgs/development/ocaml-modules/camlpdf/default.nix
@@ -6,15 +6,15 @@
   findlib,
 }:
 
-stdenv.mkDerivation rec {
-  version = "2.8";
+stdenv.mkDerivation (finalAttrs: {
+  version = "2.8.1";
   pname = "ocaml${ocaml.version}-camlpdf";
 
   src = fetchFromGitHub {
     owner = "johnwhitington";
     repo = "camlpdf";
-    rev = "v${version}";
-    hash = "sha256-+SFuFqlrP0nwm199y0QFWYvlwD+Cbh0PHA5bmXIWdNk=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ZExQtcFBPiS7c6v+WEjZYQ6zXtqRTNLV0hYzYSB/eLE=";
   };
 
   nativeBuildInputs = [
@@ -35,4 +35,4 @@ stdenv.mkDerivation rec {
     maintainers = with lib.maintainers; [ vbgl ];
     broken = lib.versionOlder ocaml.version "4.10";
   };
-}
+})
diff --git a/pkgs/development/ocaml-modules/cpdf/default.nix b/pkgs/development/ocaml-modules/cpdf/default.nix
index 4c24852c093f..7b4141113d60 100644
--- a/pkgs/development/ocaml-modules/cpdf/default.nix
+++ b/pkgs/development/ocaml-modules/cpdf/default.nix
@@ -7,15 +7,15 @@
   camlpdf,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "ocaml${ocaml.version}-cpdf";
-  version = "2.8";
+  version = "2.8.1";
 
   src = fetchFromGitHub {
     owner = "johnwhitington";
     repo = "cpdf-source";
-    rev = "v${version}";
-    hash = "sha256-DvTY5EQcvnL76RlQTcVqBiycqbCdGQCXzarSMH2P/pg=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-MK48ajZmpXibbaJ4x2vaHhh2N+OBRqj7zT8eaVenxDY=";
   };
 
   nativeBuildInputs = [
@@ -44,4 +44,4 @@ stdenv.mkDerivation rec {
     inherit (ocaml.meta) platforms;
     broken = lib.versionOlder ocaml.version "4.10";
   };
-}
+})
