From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/32] python3Packages.alibabacloud-rds20140815: init at 13.0.1
Date: Thu, 25 Jun 2026 23:27:29 +0000
Message-ID: <535426.patch.618fd6e93f2c@nixpkgs.nixlore.dev>
In-Reply-To: <535426@nixpkgs.nixlore.dev>
References: <535426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535426/commits/618fd6e93f2cbca6053eec9f02df444248ca6dbc
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alibaba Cloud rds (20140815) SDK Library for Python

https://pypi.org/project/alibabacloud-rds20140815/
---
 .../alibabacloud-rds20140815/default.nix      | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/alibabacloud-rds20140815/default.nix

diff --git a/pkgs/development/python-modules/alibabacloud-rds20140815/default.nix b/pkgs/development/python-modules/alibabacloud-rds20140815/default.nix
new file mode 100644
index 000000000000..e41abf5e0c9c
--- /dev/null
+++ b/pkgs/development/python-modules/alibabacloud-rds20140815/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  alibabacloud-endpoint-util,
+  alibabacloud-openapi-util,
+  alibabacloud-tea-openapi,
+  alibabacloud-tea-util,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "alibabacloud-rds20140815";
+  version = "13.0.1";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchPypi {
+    pname = "alibabacloud_rds20140815";
+    inherit (finalAttrs) version;
+    hash = "sha256-NKXg9OpjRcPzk6T54okr1Za2hmX5m2FV3y1QoYEqS3k=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    alibabacloud-endpoint-util
+    alibabacloud-openapi-util
+    alibabacloud-tea-openapi
+    alibabacloud-tea-util
+  ];
+
+  pythonImportsCheck = [ "alibabacloud_rds20140815" ];
+
+  # Module has no tests
+  doCheck = false;
+
+  meta = {
+    description = "Alibaba Cloud rds (20140815) SDK Library for Python";
+    homepage = "https://pypi.org/project/alibabacloud-rds20140815/";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a8f212a6f0b1..2cde510ad6d3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -676,6 +676,8 @@ self: super: with self; {
 
   alibabacloud-openapi-util = callPackage ../development/python-modules/alibabacloud-openapi-util { };
 
+  alibabacloud-rds20140815 = callPackage ../development/python-modules/alibabacloud-rds20140815 { };
+
   alibabacloud-sas20181203 = callPackage ../development/python-modules/alibabacloud-sas20181203 { };
 
   alibabacloud-sts20150401 = callPackage ../development/python-modules/alibabacloud-sts20150401 { };
