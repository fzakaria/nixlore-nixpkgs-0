From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.langgraph-checkpoint-mongodb: apply correction after python-updater-script
Date: Mon, 02 Mar 2026 23:21:13 +0000
Message-ID: <496007.patch.2df2f0c096a3@nixpkgs.nixlore.dev>
In-Reply-To: <496007@nixpkgs.nixlore.dev>
References: <496007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496007/commits/2df2f0c096a332c4a8a6fdff50446359eb6b532c
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6a8c9fb83fc8e6360fa68d81b280577b48a4c36d)
---
 .../langgraph-checkpoint-mongodb/default.nix    | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/langgraph-checkpoint-mongodb/default.nix b/pkgs/development/python-modules/langgraph-checkpoint-mongodb/default.nix
index 18c0059bf130..2fbe14a3c830 100644
--- a/pkgs/development/python-modules/langgraph-checkpoint-mongodb/default.nix
+++ b/pkgs/development/python-modules/langgraph-checkpoint-mongodb/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  gitUpdater,
 
   # build-system
   hatchling,
@@ -14,14 +15,14 @@
 
 buildPythonPackage rec {
   pname = "langgraph-checkpoint-mongodb";
-  version = "0.3.0";
+  version = "0.3.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langchain-mongodb";
     tag = "libs/langgraph-checkpoint-mongodb/v${version}";
-    hash = "sha256-pfgqJ7QPtAxV86HEEaRBMAOCKC8y/iTlZmPzu1szE/o=";
+    hash = "sha256-vCiZ6Mp6aHmSEkLbeM6qTLJaxH0uoAdq80olTT5saX0=";
   };
 
   sourceRoot = "${src.name}/libs/langgraph-checkpoint-mongodb";
@@ -30,6 +31,10 @@ buildPythonPackage rec {
     hatchling
   ];
 
+  pythonRelaxDeps = [
+    "pymongo"
+  ];
+
   dependencies = [
     langgraph-checkpoint
     langchain-mongodb
@@ -41,6 +46,14 @@ buildPythonPackage rec {
   # Connection refused (to localhost:27017) for all tests
   doCheck = false;
 
+  passthru = {
+    # python updater script sets the wrong tag
+    skipBulkUpdate = true;
+    updateScript = gitUpdater {
+      rev-prefix = "libs/langgraph-checkpoint-mongodb/v";
+    };
+  };
+
   # no pythonImportsCheck as this package does not provide any direct imports
   pythonImportsCheck = [ "langgraph.checkpoint.mongodb" ];
 
