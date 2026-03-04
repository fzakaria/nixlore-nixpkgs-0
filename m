From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 63/89] python3Packages.llama-index-indices-managed-llama-cloud: relax dependency on deprecated
Date: Wed, 04 Mar 2026 22:29:31 +0000
Message-ID: <496714.patch.7bcf3c5baeb9@nixpkgs.nixlore.dev>
In-Reply-To: <496714@nixpkgs.nixlore.dev>
References: <496714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496714/commits/7bcf3c5baeb94ebef8fff5485fc8f130441cbeb4
X-GitHub-Login: maxcabrajac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Deprecated package, ironically depends on a specific version of python3Packages.deprecated.
---
 .../llama-index-indices-managed-llama-cloud/default.nix    | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/llama-index-indices-managed-llama-cloud/default.nix b/pkgs/development/python-modules/llama-index-indices-managed-llama-cloud/default.nix
index db455d4a5b8f..10d11c058b89 100644
--- a/pkgs/development/python-modules/llama-index-indices-managed-llama-cloud/default.nix
+++ b/pkgs/development/python-modules/llama-index-indices-managed-llama-cloud/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  deprecated,
   hatchling,
   llama-cloud,
   llama-index-core,
@@ -18,11 +19,15 @@ buildPythonPackage rec {
     hash = "sha256-teAHUqswVkq/GcV1laIQf1aXw7A7CFgXtPyoSjjrvVk=";
   };
 
-  pythonRelaxDeps = [ "llama-cloud" ];
+  pythonRelaxDeps = [
+    "deprecated"
+    "llama-cloud"
+  ];
 
   build-system = [ hatchling ];
 
   dependencies = [
+    deprecated
     llama-cloud
     llama-index-core
   ];
