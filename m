From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python313Packages.dtschema: modernize
Date: Sun, 18 Jan 2026 04:10:43 +0000
Message-ID: <481221.patch.5130c5d16ebe@nixpkgs.nixlore.dev>
In-Reply-To: <481221@nixpkgs.nixlore.dev>
References: <481221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481221/commits/5130c5d16ebeb1441423cb3399c8f885dd2fcfc0
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dtschema/default.nix            | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/dtschema/default.nix b/pkgs/development/python-modules/dtschema/default.nix
index 1cd18560ac39..a4a3037ad2cb 100644
--- a/pkgs/development/python-modules/dtschema/default.nix
+++ b/pkgs/development/python-modules/dtschema/default.nix
@@ -12,7 +12,7 @@
   dtc,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "dtschema";
   version = "2025.12";
   pyproject = true;
@@ -20,13 +20,13 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "devicetree-org";
     repo = "dt-schema";
-    tag = "v${version}";
-    sha256 = "sha256-DCkZDI0/W/4IkMzaa769vKJxlSMWoEsLIdlyChYd+Mk=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-DCkZDI0/W/4IkMzaa769vKJxlSMWoEsLIdlyChYd+Mk=";
   };
 
-  nativeBuildInputs = [ setuptools-scm ];
+  build-system = [ setuptools-scm ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     jsonschema
     rfc3987
     ruamel-yaml
@@ -45,7 +45,7 @@ buildPythonPackage rec {
   meta = {
     description = "Tooling for devicetree validation using YAML and jsonschema";
     homepage = "https://github.com/devicetree-org/dt-schema/";
-    changelog = "https://github.com/devicetree-org/dt-schema/releases/tag/v${version}";
+    changelog = "https://github.com/devicetree-org/dt-schema/releases/tag/v${finalAttrs.version}";
     license = with lib.licenses; [
       bsd2 # or
       gpl2Only
@@ -55,4 +55,4 @@ buildPythonPackage rec {
     # Library not loaded: @rpath/libfdt.1.dylib
     broken = stdenv.hostPlatform.isDarwin;
   };
-}
+})
