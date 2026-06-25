From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/32] python3Packages.alibabacloud-ram20150501: init at 1.2.0
Date: Thu, 25 Jun 2026 23:27:30 +0000
Message-ID: <535426.patch.c49bc5673270@nixpkgs.nixlore.dev>
In-Reply-To: <535426@nixpkgs.nixlore.dev>
References: <535426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535426/commits/c49bc56732702aebceeb0925b6c84345a5c4056f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alibaba Cloud Resource Access Management (20150501) SDK Library
for Python

https://pypi.org/project/alibabacloud-ram20150501/
---
 .../alibabacloud-ram20150501/default.nix      | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            | 14 ++++++
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/development/python-modules/alibabacloud-ram20150501/default.nix

diff --git a/pkgs/development/python-modules/alibabacloud-ram20150501/default.nix b/pkgs/development/python-modules/alibabacloud-ram20150501/default.nix
new file mode 100644
index 000000000000..ffa802f1a398
--- /dev/null
+++ b/pkgs/development/python-modules/alibabacloud-ram20150501/default.nix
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
+  pname = "alibabacloud-ram20150501";
+  version = "1.2.0";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchPypi {
+    pname = "alibabacloud_ram20150501";
+    inherit (finalAttrs) version;
+    hash = "sha256-YlNRPIiAdp9P1bNv7d2zYqnKYorZrpwFwO6s9fvJW0I=";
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
+  pythonImportsCheck = [ "alibabacloud_ram20150501" ];
+
+  # Module has no tests
+  doCheck = false;
+
+  meta = {
+    description = "Alibaba Cloud Resource Access Management (20150501) SDK Library for Python";
+    homepage = "https://pypi.org/project/alibabacloud-ram20150501/";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2cde510ad6d3..69b71329543d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -676,8 +676,22 @@ self: super: with self; {
 
   alibabacloud-openapi-util = callPackage ../development/python-modules/alibabacloud-openapi-util { };
 
+  alibabacloud-oss-util = callPackage ../development/python-modules/alibabacloud-oss-util { };
+
+  alibabacloud-oss20190517 = callPackage ../development/python-modules/alibabacloud-oss20190517 { };
+
+  alibabacloud-ram20150501 = callPackage ../development/python-modules/alibabacloud-ram20150501 { };
+
+  alibabacloud-rds20140815 = callPackage ../development/python-modules/alibabacloud-rds20140815 { };
+
   alibabacloud-rds20140815 = callPackage ../development/python-modules/alibabacloud-rds20140815 { };
 
+  alibabacloud-gateway-sls = callPackage ../development/python-modules/alibabacloud-gateway-sls { };
+
+  alibabacloud-gateway-sls-util =
+    callPackage ../development/python-modules/alibabacloud-gateway-sls-util
+      { };
+
   alibabacloud-sas20181203 = callPackage ../development/python-modules/alibabacloud-sas20181203 { };
 
   alibabacloud-sts20150401 = callPackage ../development/python-modules/alibabacloud-sts20150401 { };
