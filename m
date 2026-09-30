From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiopulse: 0.4.7 -> 0.5.3
Date: Wed, 30 Sep 2026 11:06:05 +0000
Message-ID: <568591.patch.d109bd22fbb6@nixpkgs.nixlore.dev>
In-Reply-To: <568591@nixpkgs.nixlore.dev>
References: <568591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568591/commits/d109bd22fbb6c3b1c62ea5265d41c825eb1e1df7
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/atmurray/aiopulse/releases/tag/v0.5.3
---
 .../python-modules/aiopulse/default.nix          | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/aiopulse/default.nix b/pkgs/development/python-modules/aiopulse/default.nix
index 293bcb195ccc..012a8401a14d 100644
--- a/pkgs/development/python-modules/aiopulse/default.nix
+++ b/pkgs/development/python-modules/aiopulse/default.nix
@@ -1,27 +1,31 @@
 {
   lib,
-  async-timeout,
   buildPythonPackage,
   fetchPypi,
   hatchling,
+  psutil,
+  pytest-asyncio,
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "aiopulse";
-  version = "0.4.7";
+  version = "0.5.3";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-DM/zDFoTYgaW+o2YYv4bDAja5iwabIBfFJ7Yep4Fywc=";
+    hash = "sha256-acUcJM5ghUKezpYTncDADQTZa6NMyteG6Yu7GFPbuLs=";
   };
 
   build-system = [ hatchling ];
 
-  dependencies = [ async-timeout ];
+  dependencies = [ psutil ];
 
-  # Tests are not present
-  doCheck = false;
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+  ];
 
   pythonImportsCheck = [ "aiopulse" ];
 
