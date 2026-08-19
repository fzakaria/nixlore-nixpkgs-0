From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.potentials: 0.4.1 -> 0.4.2
Date: Wed, 19 Aug 2026 22:56:06 +0000
Message-ID: <554506.patch.34258d0cc8a8@nixpkgs.nixlore.dev>
In-Reply-To: <554506@nixpkgs.nixlore.dev>
References: <554506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554506/commits/34258d0cc8a81342931b9afe38f2572f3f49f58a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/usnistgov/potentials/releases/tag/v0.4.2
---
 .../python-modules/potentials/default.nix     | 26 ++++++++-----------
 1 file changed, 11 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/potentials/default.nix b/pkgs/development/python-modules/potentials/default.nix
index 7eb053c7bd36..fc083ac7f6e6 100644
--- a/pkgs/development/python-modules/potentials/default.nix
+++ b/pkgs/development/python-modules/potentials/default.nix
@@ -1,16 +1,11 @@
 {
   lib,
-  buildPythonPackage,
-  fetchPypi,
-  fetchFromGitHub,
-
-  # build-system
-  setuptools,
-
-  # dependencies
   bibtexparser,
+  buildPythonPackage,
   cdcs,
   datamodeldict,
+  fetchFromGitHub,
+  fetchPypi,
   habanero,
   ipywidgets,
   lxml,
@@ -20,23 +15,24 @@
   requests,
   scipy,
   unidecode,
+  uv-build,
   xmltodict,
   yabadaba,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "potentials";
-  version = "0.4.1";
+  version = "0.4.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "usnistgov";
     repo = "potentials";
-    tag = "v${version}";
-    hash = "sha256-R6LGRmi6xeNp81qylXBAVdL62/SN87TvuyRqueQD6DA=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-GGEpxp0ww8Ridiol5xqAYA6zXUFnOGiMvka49nlJHEU=";
   };
 
-  build-system = [ setuptools ];
+  build-system = [ uv-build ];
 
   dependencies = [
     bibtexparser
@@ -63,8 +59,8 @@ buildPythonPackage rec {
   meta = {
     description = "Python API database tools for accessing the NIST Interatomic Potentials Repository";
     homepage = "https://github.com/usnistgov/potentials";
-    changelog = "https://github.com/usnistgov/potentials/releases/tag/v${version}";
+    changelog = "https://github.com/usnistgov/potentials/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
