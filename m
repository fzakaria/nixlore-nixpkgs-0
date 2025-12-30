From: "Sylvain Fankhauser" <sephi@nibelheim.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.wagtail-localize: add missing assets
Date: Tue, 30 Dec 2025 16:43:59 +0000
Message-ID: <475355.patch.0e04a3c31d0a@nixpkgs.nixlore.dev>
In-Reply-To: <475355@nixpkgs.nixlore.dev>
References: <475355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475355/commits/0e04a3c31d0a708f4d24a33aa7bb9079c0e2ebfb
X-GitHub-Login: sephii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../wagtail-localize/default.nix              | 37 +++++++++++++++++--
 1 file changed, 34 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/wagtail-localize/default.nix b/pkgs/development/python-modules/wagtail-localize/default.nix
index aedbc54f4bc1..b91643784af6 100644
--- a/pkgs/development/python-modules/wagtail-localize/default.nix
+++ b/pkgs/development/python-modules/wagtail-localize/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   buildPythonPackage,
+  buildNpmPackage,
 
   # build-system
   flit-core,
@@ -22,11 +23,10 @@
   freezegun,
   python,
 }:
-
-buildPythonPackage rec {
+let
   pname = "wagtail-localize";
+
   version = "1.13.1";
-  pyproject = true;
 
   src = fetchFromGitHub {
     repo = "wagtail-localize";
@@ -35,6 +35,33 @@ buildPythonPackage rec {
     hash = "sha256-iJwX/N8/aaAjinU1htVasp88fuuZCOomVPgJ1Ymxre4=";
   };
 
+  assets = buildNpmPackage {
+    pname = "${pname}-assets";
+    npmDepsHash = "sha256-mLZaa3BBvbbgaSgZhsdUVPRXR6X5xy/sWRiOXnzV2cQ=";
+
+    NODE_OPTIONS = "--openssl-legacy-provider";
+
+    inherit version src;
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir $out
+
+      for static_dir in wagtail_localize/static; do
+        cp --parents -r $static_dir $out
+      done
+
+      runHook postInstall
+    '';
+  };
+in
+
+buildPythonPackage rec {
+  inherit pname version src;
+
+  pyproject = true;
+
   build-system = [ flit-core ];
 
   dependencies = [
@@ -56,6 +83,10 @@ buildPythonPackage rec {
     google-cloud-translate
   ];
 
+  preBuild = ''
+    cp -r ${assets}/wagtail_localize .
+  '';
+
   # See https://github.com/wagtail/wagtail-localize/issues/922
   patches = [ ./failing-test.patch ];
 
