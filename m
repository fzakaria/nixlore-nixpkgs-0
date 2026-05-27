From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ultraheat-api: 0.5.7 -> 0.6.0
Date: Wed, 27 May 2026 09:38:17 +0000
Message-ID: <524761.patch.cf736af656b7@nixpkgs.nixlore.dev>
In-Reply-To: <524761@nixpkgs.nixlore.dev>
References: <524761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524761/commits/cf736af656b71540f6ae2e68a82dfad5ce65c615
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/vpathuis/ultraheat/releases/tag/v0.6.0
---
 .../python-modules/ultraheat-api/default.nix  | 20 +++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/ultraheat-api/default.nix b/pkgs/development/python-modules/ultraheat-api/default.nix
index 4ac8ac49d2c0..cff9ca6e7cc6 100644
--- a/pkgs/development/python-modules/ultraheat-api/default.nix
+++ b/pkgs/development/python-modules/ultraheat-api/default.nix
@@ -2,21 +2,24 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  pyserial,
+  serialx,
+  setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "ultraheat-api";
-  version = "0.5.7";
-  format = "setuptools";
+  version = "0.6.0";
+  pyproject = true;
 
   src = fetchPypi {
     pname = "ultraheat_api";
-    inherit version;
-    hash = "sha256-rRQTjV9hyUawMaXBgUx/d6pQjM8ffjcFJE2x08Cf4Gw=";
+    inherit (finalAttrs) version;
+    hash = "sha256-YWasu54E/8xDZPvaRHph6EM0+UXeRGE2CXheYdwDpNE=";
   };
 
-  propagatedBuildInputs = [ pyserial ];
+  build-system = [ setuptools ];
+
+  dependencies = [ serialx ];
 
   # Source is not tagged, only PyPI releases
   doCheck = false;
@@ -26,7 +29,8 @@ buildPythonPackage rec {
   meta = {
     description = "Module for working with data from Landis+Gyr Ultraheat heat meter unit";
     homepage = "https://github.com/vpathuis/uh50";
+    changelog = "https://github.com/vpathuis/ultraheat/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
