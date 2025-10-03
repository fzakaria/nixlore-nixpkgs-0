From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 100/100] python313Packages.mkdocs-drawio-exporter: modernize
Date: Fri, 03 Oct 2025 07:59:17 +0000
Message-ID: <448168.patch.8eb54fdd4b09@nixpkgs.nixlore.dev>
In-Reply-To: <448168@nixpkgs.nixlore.dev>
References: <448168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448168/commits/8eb54fdd4b09270b733f69292180befffde903bb
X-GitHub-Login: TerryGarcia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mkdocs-drawio-exporter/default.nix        | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/mkdocs-drawio-exporter/default.nix b/pkgs/development/python-modules/mkdocs-drawio-exporter/default.nix
index d63cfef83694..7d3146f9288d 100644
--- a/pkgs/development/python-modules/mkdocs-drawio-exporter/default.nix
+++ b/pkgs/development/python-modules/mkdocs-drawio-exporter/default.nix
@@ -1,13 +1,13 @@
 {
+  lib,
   buildPythonPackage,
   drawio-headless,
   fetchPypi,
-  isPy3k,
-  lib,
+  livereload,
   mkdocs,
   poetry-core,
-  livereload,
   tornado,
+  unittestCheckHook,
 }:
 
 buildPythonPackage rec {
@@ -15,8 +15,6 @@ buildPythonPackage rec {
   version = "0.10.2";
   pyproject = true;
 
-  disabled = !isPy3k;
-
   src = fetchPypi {
     pname = "mkdocs_drawio_exporter";
     inherit version;
@@ -32,15 +30,18 @@ buildPythonPackage rec {
     tornado
   ];
 
+  nativeCheckInputs = [ unittestCheckHook ];
+
   pythonImportsCheck = [ "mkdocs_drawio_exporter" ];
 
   meta = with lib; {
-    description = "Exports your Draw.io diagrams at build time for easier embedding into your documentation";
-    homepage = "https://github.com/LukeCarrier/mkdocs-drawio-exporter/";
-    license = licenses.mit;
-    maintainers = with maintainers; [ snpschaaf ];
+    description = "Module for exporting Draw.io diagrams";
     longDescription = ''
       Exports your Draw.io diagrams at build time for easier embedding into your documentation.
     '';
+    homepage = "https://github.com/LukeCarrier/mkdocs-drawio-exporter/";
+    changelog = "https://github.com/LukeCarrier/mkdocs-drawio-exporter/releases/tag/v${version}";
+    license = licenses.mit;
+    maintainers = with maintainers; [ snpschaaf ];
   };
 }
