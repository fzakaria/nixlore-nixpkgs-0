From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.tagoio-sdk: modernize
Date: Sat, 20 Sep 2025 08:18:48 +0000
Message-ID: <444562.patch.6dc8602fea03@nixpkgs.nixlore.dev>
In-Reply-To: <444562@nixpkgs.nixlore.dev>
References: <444562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444562/commits/6dc8602fea03fb69a0dfd5bd32aa8fb703f5bdca
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tagoio-sdk/default.nix       | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/tagoio-sdk/default.nix b/pkgs/development/python-modules/tagoio-sdk/default.nix
index efc9fff18e22..b7f8944e682e 100644
--- a/pkgs/development/python-modules/tagoio-sdk/default.nix
+++ b/pkgs/development/python-modules/tagoio-sdk/default.nix
@@ -3,21 +3,20 @@
   aiohttp,
   buildPythonPackage,
   fetchFromGitHub,
-  poetry-core,
+  hatchling,
   pytestCheckHook,
   python-dateutil,
   python-socketio,
-  pythonOlder,
   requests,
   requests-mock,
+  requests-toolbelt,
+  sseclient-py,
 }:
 
 buildPythonPackage rec {
   pname = "tagoio-sdk";
   version = "5.0.3";
-  format = "pyproject";
-
-  disabled = pythonOlder "3.9";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tago-io";
@@ -28,15 +27,15 @@ buildPythonPackage rec {
 
   pythonRelaxDeps = [ "requests" ];
 
-  nativeBuildInputs = [
-    poetry-core
-  ];
+  build-system = [ hatchling ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     aiohttp
     python-dateutil
     python-socketio
     requests
+    requests-toolbelt
+    sseclient-py
   ];
 
   nativeCheckInputs = [
