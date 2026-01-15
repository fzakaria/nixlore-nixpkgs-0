From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.kestra: migrate to finalAttrs
Date: Thu, 15 Jan 2026 20:30:15 +0000
Message-ID: <480469.patch.09d637c8da7d@nixpkgs.nixlore.dev>
In-Reply-To: <480469@nixpkgs.nixlore.dev>
References: <480469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480469/commits/09d637c8da7d3dbf2778272e9cbc8c60969296a1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/kestra/default.nix          | 18 ++++++++----------
 1 file changed, 8 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/kestra/default.nix b/pkgs/development/python-modules/kestra/default.nix
index ce1a223689d4..9783f1704b71 100644
--- a/pkgs/development/python-modules/kestra/default.nix
+++ b/pkgs/development/python-modules/kestra/default.nix
@@ -10,7 +10,8 @@
   pytest-mock,
   requests-mock,
 }:
-buildPythonPackage rec {
+
+buildPythonPackage (finalAttrs: {
   pname = "kestra";
   version = "1.2.0";
   pyproject = true;
@@ -18,15 +19,13 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "kestra-io";
     repo = "libs";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-JpePlqwjIalbkVMIIqZ4z6YfkvjyuYUbhXcD2Z6hp/Y=";
   };
 
-  sourceRoot = "${src.name}/python";
+  sourceRoot = "${finalAttrs.src.name}/python";
 
-  build-system = [
-    setuptools
-  ];
+  build-system = [ setuptools ];
 
   dependencies = [
     requests
@@ -34,9 +33,7 @@ buildPythonPackage rec {
     python-dateutil
   ];
 
-  pythonImportsCheck = [
-    "kestra"
-  ];
+  pythonImportsCheck = [ "kestra" ];
 
   nativeCheckInputs = [
     pytestCheckHook
@@ -47,7 +44,8 @@ buildPythonPackage rec {
   meta = {
     description = "Infinitely scalable orchestration and scheduling platform, creating, running, scheduling, and monitoring millions of complex pipelines";
     homepage = "https://github.com/kestra-io/libs";
+    changelog = "https://github.com/kestra-io/libs/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.apsl20;
     maintainers = with lib.maintainers; [ DataHearth ];
   };
-}
+})
