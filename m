From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/32] python3Packages.alibabacloud-cs20151215: init at 7.0.0
Date: Thu, 25 Jun 2026 23:27:25 +0000
Message-ID: <535426.patch.fd0564999702@nixpkgs.nixlore.dev>
In-Reply-To: <535426@nixpkgs.nixlore.dev>
References: <535426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535426/commits/fd0564999702c75198f1afb84109b856f9684e27
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alibaba Cloud CS (20151215) SDK Library for Python

https://pypi.org/project/alibabacloud-cs20151215/
---
 .../alibabacloud-cs20151215/default.nix       | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/alibabacloud-cs20151215/default.nix

diff --git a/pkgs/development/python-modules/alibabacloud-cs20151215/default.nix b/pkgs/development/python-modules/alibabacloud-cs20151215/default.nix
new file mode 100644
index 000000000000..ab477fa8f7f5
--- /dev/null
+++ b/pkgs/development/python-modules/alibabacloud-cs20151215/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  alibabacloud-tea-openapi,
+  buildPythonPackage,
+  darabonba-core,
+  fetchPypi,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "alibabacloud-cs20151215";
+  version = "7.0.0";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchPypi {
+    pname = "alibabacloud_cs20151215";
+    inherit (finalAttrs) version;
+    hash = "sha256-pmpUm/gLkGwtG7uSsd0YhngLe5TseF+ILrrnUhzpMJE=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    alibabacloud-tea-openapi
+    darabonba-core
+  ];
+
+  pythonImportsCheck = [ "alibabacloud_cs20151215" ];
+
+  # Module has no tests
+  doCheck = false;
+
+  meta = {
+    description = "Alibaba Cloud CS (20151215) SDK Library for Python";
+    homepage = "https://pypi.org/project/alibabacloud-cs20151215/";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 95315992b096..c7cf8bed9754 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -660,6 +660,8 @@ self: super: with self; {
     callPackage ../development/python-modules/alibabacloud-credentials-api
       { };
 
+  alibabacloud-cs20151215 = callPackage ../development/python-modules/alibabacloud-cs20151215 { };
+
   alibabacloud-endpoint-util =
     callPackage ../development/python-modules/alibabacloud-endpoint-util
       { };
