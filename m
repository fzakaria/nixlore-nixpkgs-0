From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.openrgb-python: 0.3.6 -> 0.3.7
Date: Wed, 30 Sep 2026 19:13:07 +0000
Message-ID: <568762.patch.044fc31468d1@nixpkgs.nixlore.dev>
In-Reply-To: <568762@nixpkgs.nixlore.dev>
References: <568762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568762/commits/044fc31468d10f353b5e4cbe98e77ed15adf4afe
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/jath03/openrgb-python/releases/tag/v0.3.7
---
 .../python-modules/openrgb-python/default.nix  | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/openrgb-python/default.nix b/pkgs/development/python-modules/openrgb-python/default.nix
index 702c4f725bd1..1c8d731f9ef2 100644
--- a/pkgs/development/python-modules/openrgb-python/default.nix
+++ b/pkgs/development/python-modules/openrgb-python/default.nix
@@ -1,18 +1,20 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "openrgb-python";
-  version = "0.3.6";
+  version = "0.3.7";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-86jy8hoOgQocdCeapjaRFO9PKx/TW9kcN16UKSWNVps=";
+  src = fetchFromGitHub {
+    owner = "jath03";
+    repo = "openrgb-python";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Xvx0gl0kPC1/yJrSO9STPEPxw5lRlV8sLNwCUsvIGvI=";
   };
 
   build-system = [ setuptools ];
@@ -25,8 +27,8 @@ buildPythonPackage rec {
   meta = {
     description = "Module for the OpenRGB SDK";
     homepage = "https://openrgb-python.readthedocs.io/";
-    changelog = "https://github.com/jath03/openrgb-python/releases/tag/v${version}";
+    changelog = "https://github.com/jath03/openrgb-python/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
