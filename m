From: "Sylvain Fankhauser" <sephi@nibelheim.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.wagtail: build from source
Date: Tue, 30 Dec 2025 16:34:56 +0000
Message-ID: <475354.patch.4351bb444abc@nixpkgs.nixlore.dev>
In-Reply-To: <475354@nixpkgs.nixlore.dev>
References: <475354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475354/commits/4351bb444abc16f11d2bcc33fe221712a3eba24d
X-GitHub-Login: sephii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/wagtail/default.nix        | 47 +++++++++++++++----
 1 file changed, 37 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/wagtail/default.nix b/pkgs/development/python-modules/wagtail/default.nix
index 4c63bb18b3fc..d43002da0487 100644
--- a/pkgs/development/python-modules/wagtail/default.nix
+++ b/pkgs/development/python-modules/wagtail/default.nix
@@ -1,7 +1,8 @@
 {
   lib,
+  buildNpmPackage,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
 
   # build-system
   setuptools,
@@ -29,20 +30,42 @@
   # tests
   callPackage,
 }:
-
-buildPythonPackage rec {
+let
   pname = "wagtail";
+
   version = "7.2.1";
-  pyproject = true;
 
-  # The GitHub source requires some assets to be compiled, which in turn
-  # requires fixing the upstream package lock. We need to use the PyPI release
-  # until https://github.com/wagtail/wagtail/pull/13136 gets merged.
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-OIu0LEgYwIGk3fNub0Upv7xU7SYqkbZbDl+VFHbyz3Q=";
+  src = fetchFromGitHub {
+    owner = "wagtail";
+    repo = pname;
+    tag = "v${version}";
+    hash = "sha256-TnUEydc1D14ICoCcpq9roE5ZREDm/z3nmaazaQcKlJU=";
   };
 
+  assets = buildNpmPackage {
+    pname = "${pname}-assets";
+    inherit version src;
+    npmDepsHash = "sha256-Uc16K1RZUCnr4qRe2u4yB44F+zYFBxMpEQCz5992RMA=";
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir $out
+
+      for static_dir in wagtail/*/static; do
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
   build-system = [
     setuptools
   ];
@@ -71,6 +94,10 @@ buildPythonPackage rec {
   ]
   ++ willow.optional-dependencies.heif;
 
+  preBuild = ''
+    cp -r ${assets}/wagtail .
+  '';
+
   # Tests are in separate derivation because they require a package that depends
   # on wagtail (wagtail-factories)
   doCheck = false;
