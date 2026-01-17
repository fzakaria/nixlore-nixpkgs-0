From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.langgraph-runtime-inmem: refactor
Date: Sat, 17 Jan 2026 03:07:00 +0000
Message-ID: <480897.patch.3ed1848327d1@nixpkgs.nixlore.dev>
In-Reply-To: <480897@nixpkgs.nixlore.dev>
References: <480897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480897/commits/3ed1848327d12f97a9f813caa65e72721334af90
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../langgraph-runtime-inmem/default.nix       | 20 +++++--------------
 1 file changed, 5 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/langgraph-runtime-inmem/default.nix b/pkgs/development/python-modules/langgraph-runtime-inmem/default.nix
index f4d942739885..d8ef124f05d8 100644
--- a/pkgs/development/python-modules/langgraph-runtime-inmem/default.nix
+++ b/pkgs/development/python-modules/langgraph-runtime-inmem/default.nix
@@ -11,7 +11,7 @@
   structlog,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "langgraph-runtime-inmem";
   version = "0.22.1";
   pyproject = true;
@@ -19,13 +19,11 @@ buildPythonPackage rec {
   # Not available in any repository
   src = fetchPypi {
     pname = "langgraph_runtime_inmem";
-    inherit version;
+    inherit (finalAttrs) version;
     hash = "sha256-u9mDl13Dcq1c1SiCY9NHFzKw3/K6s8b0Hl/ls6OOoe4=";
   };
 
-  build-system = [
-    hatchling
-  ];
+  build-system = [ hatchling ];
 
   dependencies = [
     blockbuster
@@ -36,15 +34,7 @@ buildPythonPackage rec {
     structlog
   ];
 
-  # Can remove after blockbuster version bump
-  # https://github.com/NixOS/nixpkgs/pull/431547
-  pythonRelaxDeps = [
-    "blockbuster"
-  ];
-
-  pythonImportsCheck = [
-    "langgraph_runtime_inmem"
-  ];
+  pythonImportsCheck = [ "langgraph_runtime_inmem" ];
 
   # no tests
   doCheck = false;
@@ -56,4 +46,4 @@ buildPythonPackage rec {
     license = lib.licenses.elastic20;
     maintainers = with lib.maintainers; [ sarahec ];
   };
-}
+})
