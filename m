From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.axisregistry: 0.4.20 -> 0.6.0
Date: Thu, 26 Nov 2026 17:58:25 +0000
Message-ID: <593745.patch.02b6639c4540@nixpkgs.nixlore.dev>
In-Reply-To: <593745@nixpkgs.nixlore.dev>
References: <593745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593745/commits/02b6639c45406c3a96edfe9b627aeb6b89a3f9f9
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/axisregistry/default.nix    | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/axisregistry/default.nix b/pkgs/development/python-modules/axisregistry/default.nix
index 823d92eded58..f1d099b397e2 100644
--- a/pkgs/development/python-modules/axisregistry/default.nix
+++ b/pkgs/development/python-modules/axisregistry/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   fonttools,
   protobuf,
   gfmetadata,
@@ -9,14 +9,16 @@
   setuptools-scm,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "axisregistry";
-  version = "0.4.20";
+  version = "0.6.0";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-y+x/EUp+LPVkviXKok3pg/mPxpzSiuYimIL27Xm4G28=";
+  src = fetchFromGitHub {
+    owner = "googlefonts";
+    repo = "axisregistry";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-EE5EzHBzah8shB95D5SeNFXgH0CLXG++y9jMzORLc2U=";
   };
 
   # Relax the dependency on protobuf 3. Other packages in the Google Fonts
@@ -42,11 +44,11 @@ buildPythonPackage rec {
   meta = {
     description = "Google Fonts registry of OpenType variation axis tags";
     homepage = "https://github.com/googlefonts/axisregistry";
-    changelog = "https://github.com/googlefonts/axisregistry/releases/tag/v${version}";
+    changelog = "https://github.com/googlefonts/axisregistry/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       danc86
       jopejoe1
     ];
   };
-}
+})
