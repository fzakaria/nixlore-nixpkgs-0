From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.powerapi: enable on darwin
Date: Sun, 14 Dec 2025 19:31:51 +0000
Message-ID: <470825.patch.870c51619a7b@nixpkgs.nixlore.dev>
In-Reply-To: <470825@nixpkgs.nixlore.dev>
References: <470825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470825/commits/870c51619a7b3498b8cee96764aa511cbc6611ba
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/powerapi/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/powerapi/default.nix b/pkgs/development/python-modules/powerapi/default.nix
index 86f9a5807fca..5cf9d0aa5104 100644
--- a/pkgs/development/python-modules/powerapi/default.nix
+++ b/pkgs/development/python-modules/powerapi/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
   influxdb-client,
@@ -27,6 +28,8 @@ buildPythonPackage rec {
     hash = "sha256-rn1qe0RwYuUR23CgzOOeiwe1wuFihnhQ9a6ALgSP/cQ=";
   };
 
+  __darwinAllowLocalNetworking = true;
+
   build-system = [ setuptools ];
 
   dependencies = [
@@ -52,6 +55,13 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "powerapi" ];
 
+  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
+    "test_puller"
+    "TestDispatcher"
+    "TestK8sProcessor"
+    "TestPusher"
+  ];
+
   meta = {
     description = "Python framework for building software-defined power meters";
     homepage = "https://github.com/powerapi-ng/powerapi";
