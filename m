From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.amqp: migrate to finalAttrs
Date: Tue, 13 Oct 2026 06:06:24 +0000
Message-ID: <573499.patch.d547587412fb@nixpkgs.nixlore.dev>
In-Reply-To: <573499@nixpkgs.nixlore.dev>
References: <573499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573499/commits/d547587412fbbc774209ab947564f1a7910c8626
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/amqp/default.nix | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/amqp/default.nix b/pkgs/development/python-modules/amqp/default.nix
index 4c8738b7775e..0a771c4f0991 100644
--- a/pkgs/development/python-modules/amqp/default.nix
+++ b/pkgs/development/python-modules/amqp/default.nix
@@ -5,20 +5,23 @@
   fetchPypi,
   pytestCheckHook,
   pytest-rerunfailures,
+  setuptools,
   vine,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "amqp";
   version = "5.4.1";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
+    inherit (finalAttrs) pname version;
     hash = "sha256-eanAq3DnF0VmfxJ/+AZmiUpzTCYja28zFJyWSwlvCyA=";
   };
 
-  propagatedBuildInputs = [ vine ];
+  build-system = [ setuptools ];
+
+  dependencies = [ vine ];
 
   __darwinAllowLocalNetworking = true;
 
@@ -41,8 +44,8 @@ buildPythonPackage rec {
   meta = {
     description = "Python client for the Advanced Message Queuing Protocol (AMQP). This is a fork of amqplib which is maintained by the Celery project";
     homepage = "https://github.com/celery/py-amqp";
-    changelog = "https://github.com/celery/py-amqp/releases/tag/v${version}";
+    changelog = "https://github.com/celery/py-amqp/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
