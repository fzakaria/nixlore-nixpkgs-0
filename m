From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python3Packages.vllm: 0.15.0 -> 0.15.1
Date: Thu, 19 Feb 2026 13:18:01 +0000
Message-ID: <492092.patch.cec993d5e863@nixpkgs.nixlore.dev>
In-Reply-To: <492092@nixpkgs.nixlore.dev>
References: <492092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492092/commits/cec993d5e8638f34da3c5838d5dd1104fbd8634c
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/vllm-project/vllm/compare/v0.15.0...v0.15.1

Changelog: https://github.com/vllm-project/vllm/releases/tag/v0.15.1
(cherry picked from commit 80282ca350ec642a06fdba485d51390164b51704)
---
 pkgs/development/python-modules/kserve/default.nix | 12 ++++++------
 pkgs/development/python-modules/vllm/default.nix   |  6 +++---
 2 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/kserve/default.nix b/pkgs/development/python-modules/kserve/default.nix
index 8e48e98fc6ca..112b09379f84 100644
--- a/pkgs/development/python-modules/kserve/default.nix
+++ b/pkgs/development/python-modules/kserve/default.nix
@@ -52,7 +52,7 @@
   tomlkit,
 }:
 
-buildPythonPackage (finalAttrs: {
+buildPythonPackage rec {
   pname = "kserve";
   version = "0.16.0";
   pyproject = true;
@@ -60,7 +60,7 @@ buildPythonPackage (finalAttrs: {
   src = fetchFromGitHub {
     owner = "kserve";
     repo = "kserve";
-    tag = "v${finalAttrs.version}";
+    tag = "v${version}";
     hash = "sha256-f6ILZMLxfckEpy7wSgCqUx89JWSnn0DbQiqRSHcQHms=";
   };
 
@@ -75,7 +75,7 @@ buildPythonPackage (finalAttrs: {
     })
   ];
 
-  sourceRoot = "${finalAttrs.src.name}/python/kserve";
+  sourceRoot = "${src.name}/python/kserve";
 
   pythonRelaxDeps = [
     "fastapi"
@@ -142,7 +142,7 @@ buildPythonPackage (finalAttrs: {
     pytestCheckHook
     tomlkit
   ]
-  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
+  ++ lib.flatten (builtins.attrValues optional-dependencies);
 
   pythonImportsCheck = [ "kserve" ];
 
@@ -197,8 +197,8 @@ buildPythonPackage (finalAttrs: {
   meta = {
     description = "Standardized Serverless ML Inference Platform on Kubernetes";
     homepage = "https://github.com/kserve/kserve/tree/master/python/kserve";
-    changelog = "https://github.com/kserve/kserve/releases/tag/${finalAttrs.src.tag}";
+    changelog = "https://github.com/kserve/kserve/releases/tag/${src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ GaetanLepage ];
   };
-})
+}
diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
index cdf37abf73f0..981252a5b86a 100644
--- a/pkgs/development/python-modules/vllm/default.nix
+++ b/pkgs/development/python-modules/vllm/default.nix
@@ -299,7 +299,7 @@ in
 
 buildPythonPackage rec {
   pname = "vllm";
-  version = "0.15.0";
+  version = "0.15.1";
   pyproject = true;
 
   stdenv = torch.stdenv;
@@ -307,8 +307,8 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "vllm-project";
     repo = "vllm";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-E6F69tVN4+uws9X8wJzwRrFYuLsf7Iv88n3zcVH1geg=";
+    tag = "v${version}";
+    hash = "sha256-qsAvcOB8ugGlBqBrLfNHqaIUcxLwaXBTg8xWRnGyd94=";
   };
 
   patches = [
