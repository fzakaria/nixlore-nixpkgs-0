From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] python313Packages.cmudict: enable tests
Date: Mon, 05 Jan 2026 05:39:10 +0000
Message-ID: <477045.patch.16a151c31010@nixpkgs.nixlore.dev>
In-Reply-To: <477045@nixpkgs.nixlore.dev>
References: <477045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477045/commits/16a151c310104eb2d3a7771c5fe28f84e43193cb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/cmudict/default.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/cmudict/default.nix b/pkgs/development/python-modules/cmudict/default.nix
index 52c11ee115e2..ad9878c10d9b 100644
--- a/pkgs/development/python-modules/cmudict/default.nix
+++ b/pkgs/development/python-modules/cmudict/default.nix
@@ -1,10 +1,11 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   importlib-metadata,
   importlib-resources,
   poetry-core,
+  pytestCheckHook,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -12,9 +13,12 @@ buildPythonPackage (finalAttrs: {
   version = "1.1.3";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit (finalAttrs) pname version;
-    hash = "sha256-9sHLmi/+zvOHvxobk75sYckbxvQXFPGDw+tNWz4f9fY=";
+  src = fetchFromGitHub {
+    owner = "prosegrinder";
+    repo = "python-cmudict";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-pOqzezrDlwlVsvBHreHmLKxYKDxllZNs0TgLwxBhy58=";
+    fetchSubmodules = true;
   };
 
   build-system = [ poetry-core ];
@@ -24,6 +28,8 @@ buildPythonPackage (finalAttrs: {
     importlib-resources
   ];
 
+  nativeCheckInputs = [ pytestCheckHook ];
+
   pythonImportsCheck = [ "cmudict" ];
 
   meta = {
