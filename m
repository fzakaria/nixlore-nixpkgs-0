From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/32] python3Packages.alibabacloud-oss-util: init at 0.0.6
Date: Thu, 25 Jun 2026 23:27:39 +0000
Message-ID: <535426.patch.2554917415e2@nixpkgs.nixlore.dev>
In-Reply-To: <535426@nixpkgs.nixlore.dev>
References: <535426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535426/commits/2554917415e27d2c1542b76c8aa2bf4ba3fa3f20
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alibaba Cloud Cloud OSS Util Library for Python

https://pypi.org/project/alibabacloud-oss-util/
---
 .../alibabacloud-oss-util/default.nix         | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            | 10 -----
 2 files changed, 37 insertions(+), 10 deletions(-)
 create mode 100644 pkgs/development/python-modules/alibabacloud-oss-util/default.nix

diff --git a/pkgs/development/python-modules/alibabacloud-oss-util/default.nix b/pkgs/development/python-modules/alibabacloud-oss-util/default.nix
new file mode 100644
index 000000000000..3e792fd07dec
--- /dev/null
+++ b/pkgs/development/python-modules/alibabacloud-oss-util/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  alibabacloud-tea,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "alibabacloud-oss-util";
+  version = "0.0.6";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchPypi {
+    pname = "alibabacloud_oss_util";
+    inherit (finalAttrs) version;
+    hash = "sha256-0+zsNmMkNL1QmhE+jPMn3CPoMKyNndaUmSb04zTItdY=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ alibabacloud-tea ];
+
+  pythonImportsCheck = [ "alibabacloud_oss_util" ];
+
+  # Module has no tests
+  doCheck = false;
+
+  meta = {
+    description = "Alibaba Cloud Cloud OSS Util Library for Python";
+    homepage = "https://pypi.org/project/alibabacloud-oss-util/";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 30474cb5ecf3..02cb55b83427 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -710,16 +710,6 @@ self: super: with self; {
 
   alibabacloud-ram20150501 = callPackage ../development/python-modules/alibabacloud-ram20150501 { };
 
-  alibabacloud-rds20140815 = callPackage ../development/python-modules/alibabacloud-rds20140815 { };
-
-  alibabacloud-rds20140815 = callPackage ../development/python-modules/alibabacloud-rds20140815 { };
-
-  alibabacloud-gateway-sls = callPackage ../development/python-modules/alibabacloud-gateway-sls { };
-
-  alibabacloud-gateway-sls-util =
-    callPackage ../development/python-modules/alibabacloud-gateway-sls-util
-      { };
-
   alibabacloud-sas20181203 = callPackage ../development/python-modules/alibabacloud-sas20181203 { };
 
   alibabacloud-sts20150401 = callPackage ../development/python-modules/alibabacloud-sts20150401 { };
