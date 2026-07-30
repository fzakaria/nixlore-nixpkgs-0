From: "Dylan M. Taylor" <dylan@dylanmtaylor.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.meraki: 3.0.1 -> 4.3.1
Date: Thu, 30 Jul 2026 20:51:33 +0000
Message-ID: <547528.patch.75663eb8e451@nixpkgs.nixlore.dev>
In-Reply-To: <547528@nixpkgs.nixlore.dev>
References: <547528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547528/commits/75663eb8e451df351e20eaa803ba710cd805e04b
X-GitHub-Login: dylanmtaylor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Kiro CLI (GPT 5.6 Sol)
---
 pkgs/by-name/me/meraki-cli/package.nix             |  6 +++++-
 pkgs/development/python-modules/meraki/default.nix | 14 ++++----------
 2 files changed, 9 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/me/meraki-cli/package.nix b/pkgs/by-name/me/meraki-cli/package.nix
index b450b75dacb7..229b213f7539 100644
--- a/pkgs/by-name/me/meraki-cli/package.nix
+++ b/pkgs/by-name/me/meraki-cli/package.nix
@@ -23,6 +23,11 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "TestUpgrade"
   ];
 
+  disabledTestPaths = [
+    # requests-mock cannot intercept meraki's httpx client
+    "tests/test_user_agent.py"
+  ];
+
   build-system = with python3Packages; [
     setuptools
   ];
@@ -36,7 +41,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   nativeCheckInputs = with python3Packages; [
     pytestCheckHook
-    requests-mock
   ];
 
   pythonImportsCheck = [
diff --git a/pkgs/development/python-modules/meraki/default.nix b/pkgs/development/python-modules/meraki/default.nix
index 17e0cf792e6a..f5235883f7b4 100644
--- a/pkgs/development/python-modules/meraki/default.nix
+++ b/pkgs/development/python-modules/meraki/default.nix
@@ -1,32 +1,26 @@
 {
   lib,
-  aiohttp,
   buildPythonPackage,
   fetchFromGitHub,
   hatchling,
-  requests,
+  httpx,
 }:
 
 buildPythonPackage rec {
   pname = "meraki";
-  version = "3.0.1";
+  version = "4.3.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "meraki";
     repo = "dashboard-api-python";
     tag = version;
-    hash = "sha256-XP0wvq9CoUpjGsIKmzgLrAmxhJ0F2mHDXJZdeU+AEkE=";
+    hash = "sha256-X4ndUNSnn7Dx2le9Ryfio1/x8J3NjCGcjVHg0JmVoMk=";
   };
 
-  pythonRelaxDeps = [ "aiohttp" ];
-
   build-system = [ hatchling ];
 
-  dependencies = [
-    aiohttp
-    requests
-  ];
+  dependencies = [ httpx ];
 
   # All tests require an API key
   doCheck = false;
