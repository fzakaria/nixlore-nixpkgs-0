From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/32] python3Packages.alibabacloud-tea-openapi: init at 0.4.2
Date: Thu, 25 Jun 2026 23:27:20 +0000
Message-ID: <535426.patch.3c0f5b033064@nixpkgs.nixlore.dev>
In-Reply-To: <535426@nixpkgs.nixlore.dev>
References: <535426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535426/commits/3c0f5b0330648b2d27815c27440f8b2c95bd9b36
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aliyun Tea OpenAPI Library for Python

https://pypi.org/project/alibabacloud-tea-openapi/
---
 .../alibabacloud-tea-openapi/default.nix      | 47 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/alibabacloud-tea-openapi/default.nix

diff --git a/pkgs/development/python-modules/alibabacloud-tea-openapi/default.nix b/pkgs/development/python-modules/alibabacloud-tea-openapi/default.nix
new file mode 100644
index 000000000000..89101620b4b0
--- /dev/null
+++ b/pkgs/development/python-modules/alibabacloud-tea-openapi/default.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  alibabacloud-credentials,
+  alibabacloud-gateway-spi,
+  alibabacloud-tea-util,
+  buildPythonPackage,
+  cryptography,
+  darabonba-core,
+  fetchPypi,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "alibabacloud-tea-openapi";
+  version = "0.4.2";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "alibabacloud_tea_openapi";
+    inherit (finalAttrs) version;
+    hash = "sha256-Co15N0ymkkaUcjVaEllpyKIsxfsIMox1wmZjzPXIsWg=";
+  };
+
+  pythonRelaxDeps = [ "cryptography" ];
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    alibabacloud-credentials
+    alibabacloud-gateway-spi
+    alibabacloud-tea-util
+    cryptography
+    darabonba-core
+  ];
+
+  pythonImportsCheck = [ "Tea" ];
+
+  # Module has only tests in the untagged upstream repo
+  doCheck = false;
+
+  meta = {
+    description = "Aliyun Tea OpenAPI Library for Python";
+    homepage = "https://pypi.org/project/alibabacloud-tea-openapi/";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 71123c5e28af..bb8685566bc0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -670,6 +670,8 @@ self: super: with self; {
 
   alibabacloud-tea = callPackage ../development/python-modules/alibabacloud-tea { };
 
+  alibabacloud-tea-openapi = callPackage ../development/python-modules/alibabacloud-tea-openapi { };
+
   alibabacloud-tea-util = callPackage ../development/python-modules/alibabacloud-tea-util { };
 
   aligator = callPackage ../development/python-modules/aligator { inherit (pkgs) aligator; };
