From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/32] python3Packages.alibabacloud-sls20201230: init at 5.14.0
Date: Thu, 25 Jun 2026 23:27:45 +0000
Message-ID: <535426.patch.d920c934e662@nixpkgs.nixlore.dev>
In-Reply-To: <535426@nixpkgs.nixlore.dev>
References: <535426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535426/commits/d920c934e6621eabc709848431904f3b9bf472a2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alibaba Cloud Log Service (20201230) SDK Library for Python

https://pypi.org/project/alibabacloud-sls20201230/
---
 .../alibabacloud-sls20201230/default.nix      | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/alibabacloud-sls20201230/default.nix

diff --git a/pkgs/development/python-modules/alibabacloud-sls20201230/default.nix b/pkgs/development/python-modules/alibabacloud-sls20201230/default.nix
new file mode 100644
index 000000000000..ae7345c28dd2
--- /dev/null
+++ b/pkgs/development/python-modules/alibabacloud-sls20201230/default.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  alibabacloud-gateway-sls,
+  alibabacloud-tea-openapi,
+  buildPythonPackage,
+  darabonba-core,
+  fetchPypi,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "alibabacloud-sls20201230";
+  version = "5.14.0";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchPypi {
+    pname = "alibabacloud_sls20201230";
+    inherit (finalAttrs) version;
+    hash = "sha256-tySehsqxNdVfTHan9603srbIuwOQDx6FLAB6S3Cc1YQ=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    alibabacloud-gateway-sls
+    alibabacloud-tea-openapi
+    darabonba-core
+  ];
+
+  pythonImportsCheck = [ "alibabacloud_sls20201230" ];
+
+  # Module has no tests
+  doCheck = false;
+
+  meta = {
+    description = "Alibaba Cloud Log Service (20201230) SDK Library for Python";
+    homepage = "https://pypi.org/project/alibabacloud-sls20201230/";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f18487f858ff..d6edee2c99f2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -722,6 +722,8 @@ self: super: with self; {
 
   alibabacloud-sas20181203 = callPackage ../development/python-modules/alibabacloud-sas20181203 { };
 
+  alibabacloud-sls20201230 = callPackage ../development/python-modules/alibabacloud-sls20201230 { };
+
   alibabacloud-sts20150401 = callPackage ../development/python-modules/alibabacloud-sts20150401 { };
 
   alibabacloud-tea = callPackage ../development/python-modules/alibabacloud-tea { };
