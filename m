From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/32] python3Packages.alibabacloud-gateway-sls-util: init at 0.4.1
Date: Thu, 25 Jun 2026 23:27:43 +0000
Message-ID: <535426.patch.6b3f35864511@nixpkgs.nixlore.dev>
In-Reply-To: <535426@nixpkgs.nixlore.dev>
References: <535426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535426/commits/6b3f358645115f09eb34fb4092a2ca804be2c882
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alibaba Gateway SLS Util Library for Python

https://pypi.org/project/alibabacloud-gateway-sls-util/
---
 .../alibabacloud-gateway-sls-util/default.nix | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/alibabacloud-gateway-sls-util/default.nix

diff --git a/pkgs/development/python-modules/alibabacloud-gateway-sls-util/default.nix b/pkgs/development/python-modules/alibabacloud-gateway-sls-util/default.nix
new file mode 100644
index 000000000000..21566831604b
--- /dev/null
+++ b/pkgs/development/python-modules/alibabacloud-gateway-sls-util/default.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  aliyun-log-fastpb,
+  buildPythonPackage,
+  fetchPypi,
+  lz4,
+  setuptools,
+  zstd,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "alibabacloud-gateway-sls-util";
+  version = "0.4.1";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchPypi {
+    pname = "alibabacloud_gateway_sls_util";
+    inherit (finalAttrs) version;
+    hash = "sha256-KJ8wLg4HRWvl+BG+m5tSZEVXauO5HxJfFYcNM1ohEjQ=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    aliyun-log-fastpb
+    lz4
+    zstd
+  ];
+
+  pythonImportsCheck = [ "alibabacloud_gateway_sls_util" ];
+
+  # Module has no tests
+  doCheck = false;
+
+  meta = {
+    description = "Alibaba Gateway SLS Util Library for Python";
+    homepage = "https://pypi.org/project/alibabacloud-gateway-sls-util/";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2e29ef21d322..1b8affd5be8f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -702,6 +702,10 @@ self: super: with self; {
     callPackage ../development/python-modules/alibabacloud-gateway-oss-util
       { };
 
+  alibabacloud-gateway-sls-util =
+    callPackage ../development/python-modules/alibabacloud-gateway-sls-util
+      { };
+
   alibabacloud-gateway-spi = callPackage ../development/python-modules/alibabacloud-gateway-spi { };
 
   alibabacloud-openapi-util = callPackage ../development/python-modules/alibabacloud-openapi-util { };
