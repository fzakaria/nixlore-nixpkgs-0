From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.stackit-core: 0.2.0 -> 0.3.0
Date: Mon, 24 Aug 2026 22:42:25 +0000
Message-ID: <556242.patch.2d84f3e5ad40@nixpkgs.nixlore.dev>
In-Reply-To: <556242@nixpkgs.nixlore.dev>
References: <556242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556242/commits/2d84f3e5ad40be2bcd6bc4cfc8d67aded00a4ebe
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/stackitcloud/stackit-sdk-python/releases/tag/core/v0.3.0
---
 .../python-modules/stackit-core/default.nix           | 11 +++--------
 1 file changed, 3 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/stackit-core/default.nix b/pkgs/development/python-modules/stackit-core/default.nix
index 74ec02dad246..3ca777592b34 100644
--- a/pkgs/development/python-modules/stackit-core/default.nix
+++ b/pkgs/development/python-modules/stackit-core/default.nix
@@ -5,17 +5,15 @@
   fetchPypi,
   hatchling,
   nix-update-script,
-  poetry-core,
   pydantic,
   pyjwt,
   requests,
-  setuptools,
   urllib3,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "stackit-core";
-  version = "0.2.0";
+  version = "0.3.0";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -23,13 +21,10 @@ buildPythonPackage (finalAttrs: {
   src = fetchPypi {
     pname = "stackit_core";
     inherit (finalAttrs) version;
-    hash = "sha256-uK+Rh3zbBg1paaMD2M8gvAszs0Wv2R9nnESphzgeLUc=";
+    hash = "sha256-v9ItsZYLRz4DSk/xxDDHk5r/HKCVh8D0fgIKet1E01I=";
   };
 
-  build-system = [
-    poetry-core
-    setuptools
-  ];
+  build-system = [ hatchling ];
 
   dependencies = [
     cryptography
