From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 52/89] python3Packages.llama-cloud-services: fix broken bulk update, configure auto-update
Date: Wed, 04 Mar 2026 22:29:20 +0000
Message-ID: <496714.patch.eca01a5231a2@nixpkgs.nixlore.dev>
In-Reply-To: <496714@nixpkgs.nixlore.dev>
References: <496714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496714/commits/eca01a5231a277d4e81cf16b19a3165ab339fff8
X-GitHub-Login: maxcabrajac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../llama-cloud-services/default.nix               | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/llama-cloud-services/default.nix b/pkgs/development/python-modules/llama-cloud-services/default.nix
index fcc8509ca390..95aba689c682 100644
--- a/pkgs/development/python-modules/llama-cloud-services/default.nix
+++ b/pkgs/development/python-modules/llama-cloud-services/default.nix
@@ -2,22 +2,20 @@
   lib,
   buildPythonPackage,
   click,
-  deepdiff,
   eval-type-backport,
   fetchFromGitHub,
+  gitUpdater,
   llama-cloud,
   llama-index-core,
   platformdirs,
   hatchling,
   pydantic,
-  pytest-asyncio,
-  pytestCheckHook,
   python-dotenv,
 }:
 
 buildPythonPackage rec {
   pname = "llama-cloud-services";
-  version = "0.6.79";
+  version = "0.6.94";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -48,6 +46,14 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "llama_cloud_services" ];
 
+  # update script sets wrong version
+  passthru = {
+    skipBulkUpdate = true;
+    updateScript = gitUpdater {
+      rev-prefix = "llama-cloud-services-py@";
+    };
+  };
+
   meta = {
     description = "Knowledge Agents and Management in the Cloud";
     homepage = "https://github.com/run-llama/llama_cloud_services";
