From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python313Packages.llama-index-graph-stores-neo4j: relax neo4j
Date: Fri, 03 Oct 2025 23:03:26 +0000
Message-ID: <448369.patch.e91d0b096ecf@nixpkgs.nixlore.dev>
In-Reply-To: <448369@nixpkgs.nixlore.dev>
References: <448369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448369/commits/e91d0b096ecf72d3e40f51a2ae885023d19f9855
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../llama-index-graph-stores-neo4j/default.nix       | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/llama-index-graph-stores-neo4j/default.nix b/pkgs/development/python-modules/llama-index-graph-stores-neo4j/default.nix
index 871e927b0fa0..08beab28e8b9 100644
--- a/pkgs/development/python-modules/llama-index-graph-stores-neo4j/default.nix
+++ b/pkgs/development/python-modules/llama-index-graph-stores-neo4j/default.nix
@@ -2,10 +2,9 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  neo4j,
-  llama-index-core,
   hatchling,
-  pythonOlder,
+  llama-index-core,
+  neo4j,
 }:
 
 buildPythonPackage rec {
@@ -13,14 +12,14 @@ buildPythonPackage rec {
   version = "0.5.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchPypi {
     pname = "llama_index_graph_stores_neo4j";
     inherit version;
     hash = "sha256-P3EzR6piD49dFQY26LuV4/gZpOsFe5Hfp87BFiwo1Xg=";
   };
 
+  pythonRelaxDeps = [ "neo4j" ];
+
   build-system = [ hatchling ];
 
   dependencies = [
@@ -28,6 +27,9 @@ buildPythonPackage rec {
     llama-index-core
   ];
 
+  # Tests are not shipped with PyPI package
+  doCheck = false;
+
   pythonImportsCheck = [ "llama_index.graph_stores.neo4j" ];
 
   meta = with lib; {
