From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fritz-exporter: 2.6.2 -> 3.5.1
Date: Thu, 15 Oct 2026 17:01:11 +0000
Message-ID: <574527.patch.372def43ac69@nixpkgs.nixlore.dev>
In-Reply-To: <574527@nixpkgs.nixlore.dev>
References: <574527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574527/commits/372def43ac69ce0e9649edf4d66cb2014f78ef9f
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/pdreker/fritz_exporter/blob/fritzexporter-v3.5.1/CHANGELOG.md
---
 pkgs/by-name/fr/fritz-exporter/package.nix | 29 ++++++++--------------
 1 file changed, 11 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/fr/fritz-exporter/package.nix b/pkgs/by-name/fr/fritz-exporter/package.nix
index 58c2735a7753..e42f35c3171b 100644
--- a/pkgs/by-name/fr/fritz-exporter/package.nix
+++ b/pkgs/by-name/fr/fritz-exporter/package.nix
@@ -1,19 +1,19 @@
 {
   lib,
-  python3,
+  python3Packages,
   fetchFromGitHub,
 }:
 
-python3.pkgs.buildPythonApplication (finalAttrs: {
+python3Packages.buildPythonApplication (finalAttrs: {
   pname = "fritz-exporter";
-  version = "2.6.2";
+  version = "3.5.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pdreker";
     repo = "fritz_exporter";
     tag = "fritzexporter-v${finalAttrs.version}";
-    hash = "sha256-qHx96TluE3RdkIfMcsnMt+LcHoqS2l5sD0+94yizbp8=";
+    hash = "sha256-IFTaBPv8sXeynGCr9R4ahfuGdl9wyULt0f6S6Acaqcs=";
   };
 
   postPatch = ''
@@ -21,27 +21,20 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     sed -i "/^addopts/d" pyproject.toml
   '';
 
-  pythonRelaxDeps = [
-    "defusedxml"
-    "attrs"
-  ];
+  pythonRelaxDeps = [ "defusedxml" ];
 
-  nativeBuildInputs = with python3.pkgs; [
-    poetry-core
-  ];
+  build-system = with python3Packages; [ hatchling ];
 
-  propagatedBuildInputs = with python3.pkgs; [
-    attrs
-    defusedxml
-    fritzconnection
+  dependencies = with python3Packages; [
     prometheus-client
+    fritzconnection
     pyyaml
     requests
+    attrs
+    defusedxml
   ];
 
-  nativeCheckInputs = with python3.pkgs; [
-    pytestCheckHook
-  ];
+  nativeCheckInputs = with python3Packages; [ pytestCheckHook ];
 
   # Required for tests
   __darwinAllowLocalNetworking = true;
