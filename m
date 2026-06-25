From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/32] python3Packages.alibabacloud-oss20190517: init at 1.0.6
Date: Thu, 25 Jun 2026 23:27:41 +0000
Message-ID: <535426.patch.31ee745965b3@nixpkgs.nixlore.dev>
In-Reply-To: <535426@nixpkgs.nixlore.dev>
References: <535426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535426/commits/31ee745965b3e48bdd56c93f0fa54619274ba55d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alibaba Cloud Object Storage Service (20190517) SDK Library
for Python

https://pypi.org/project/alibabacloud-oss20190517/
---
 .../alibabacloud-oss20190517/default.nix      | 47 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/alibabacloud-oss20190517/default.nix

diff --git a/pkgs/development/python-modules/alibabacloud-oss20190517/default.nix b/pkgs/development/python-modules/alibabacloud-oss20190517/default.nix
new file mode 100644
index 000000000000..d1d8f72b3e16
--- /dev/null
+++ b/pkgs/development/python-modules/alibabacloud-oss20190517/default.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  alibabacloud-gateway-oss,
+  alibabacloud-gateway-spi,
+  alibabacloud-openapi-util,
+  alibabacloud-tea-openapi,
+  alibabacloud-tea-util,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "alibabacloud-oss20190517";
+  version = "1.0.6";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchPypi {
+    pname = "alibabacloud_oss20190517";
+    inherit (finalAttrs) version;
+    hash = "sha256-fND7Fq9hPOs40uDlKaofWAOMfPWetnyMh3WuROpxeFI=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    alibabacloud-gateway-oss
+    alibabacloud-gateway-spi
+    alibabacloud-openapi-util
+    alibabacloud-tea-openapi
+    alibabacloud-tea-util
+  ];
+
+  pythonImportsCheck = [ "alibabacloud_oss20190517" ];
+
+  # Module has no tests
+  doCheck = false;
+
+  meta = {
+    description = "Alibaba Cloud Object Storage Service (20190517) SDK Library for Python";
+    homepage = "https://pypi.org/project/alibabacloud-oss20190517/";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 11993cee3373..e20d082595fa 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -712,6 +712,8 @@ self: super: with self; {
 
   alibabacloud-ram20150501 = callPackage ../development/python-modules/alibabacloud-ram20150501 { };
 
+  alibabacloud-rds20140815 = callPackage ../development/python-modules/alibabacloud-rds20140815 { };
+
   alibabacloud-sas20181203 = callPackage ../development/python-modules/alibabacloud-sas20181203 { };
 
   alibabacloud-sts20150401 = callPackage ../development/python-modules/alibabacloud-sts20150401 { };
