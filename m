From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linode-cli: modernize derivation
Date: Tue, 10 Feb 2026 01:55:57 +0000
Message-ID: <488924.patch.ecafaddfbe66@nixpkgs.nixlore.dev>
In-Reply-To: <488924@nixpkgs.nixlore.dev>
References: <488924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488924/commits/ecafaddfbe6623fcf59948c9c6049d585224651a
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/linode-cli/package.nix | 21 ++++++++++++---------
 1 file changed, 12 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/li/linode-cli/package.nix b/pkgs/by-name/li/linode-cli/package.nix
index 6f1a01b9bb3f..532f4c9cb1d8 100644
--- a/pkgs/by-name/li/linode-cli/package.nix
+++ b/pkgs/by-name/li/linode-cli/package.nix
@@ -19,39 +19,42 @@ let
 
 in
 
-python3Packages.buildPythonApplication rec {
+python3Packages.buildPythonApplication (finalAttrs: {
   pname = "linode-cli";
   version = "5.56.2";
   pyproject = true;
 
   src = fetchPypi {
     pname = "linode_cli";
-    inherit version;
+    inherit (finalAttrs) version;
     hash = hash;
   };
 
+  build-system = [
+    python3Packages.setuptools
+  ];
+
   patches = [ ./remove-update-check.patch ];
 
   # remove need for git history
   prePatch = ''
     substituteInPlace setup.py \
-      --replace "version = get_version()" "version='${version}',"
+      --replace "version = get_version()" "version='${finalAttrs.version}',"
   '';
 
   postConfigure = ''
     python3 -m linodecli bake ${spec} --skip-config
     cp data-3 linodecli/
-    echo "${version}" > baked_version
+    echo "${finalAttrs.version}" > baked_version
   '';
 
   nativeBuildInputs = [ installShellFiles ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     python3Packages.colorclass
     python3Packages.linode-metadata
     python3Packages.pyyaml
     python3Packages.requests
-    python3Packages.setuptools
     python3Packages.terminaltables
     python3Packages.rich
     python3Packages.openapi3
@@ -60,7 +63,7 @@ python3Packages.buildPythonApplication rec {
 
   doInstallCheck = true;
   installCheckPhase = ''
-    $out/bin/linode-cli --skip-config --version | grep ${version} > /dev/null
+    $out/bin/linode-cli --skip-config --version | grep ${finalAttrs.version} > /dev/null
   '';
 
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
@@ -74,7 +77,7 @@ python3Packages.buildPythonApplication rec {
 
   meta = {
     description = "Linode Command Line Interface";
-    changelog = "https://github.com/linode/linode-cli/releases/tag/v${version}";
+    changelog = "https://github.com/linode/linode-cli/releases/tag/v${finalAttrs.version}";
     downloadPage = "https://pypi.org/project/linode-cli";
     homepage = "https://github.com/linode/linode-cli";
     license = lib.licenses.bsd3;
@@ -84,4 +87,4 @@ python3Packages.buildPythonApplication rec {
     ];
     mainProgram = "linode-cli";
   };
-}
+})
