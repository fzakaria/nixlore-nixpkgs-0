From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/32] python3Packages.alibabacloud-gateway-sls: init at 0.4.2
Date: Thu, 25 Jun 2026 23:27:44 +0000
Message-ID: <535426.patch.58c73e68bcdb@nixpkgs.nixlore.dev>
In-Reply-To: <535426@nixpkgs.nixlore.dev>
References: <535426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535426/commits/58c73e68bcdb5a61af119969d76a84cfd87b219f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aliyun Gateway SLS Library for Python

https://pypi.org/project/alibabacloud-gateway-sls/
---
 .../alibabacloud-gateway-sls/default.nix      | 55 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/development/python-modules/alibabacloud-gateway-sls/default.nix

diff --git a/pkgs/development/python-modules/alibabacloud-gateway-sls/default.nix b/pkgs/development/python-modules/alibabacloud-gateway-sls/default.nix
new file mode 100644
index 000000000000..d97e0b43c31e
--- /dev/null
+++ b/pkgs/development/python-modules/alibabacloud-gateway-sls/default.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  alibabacloud-darabonba-array,
+  alibabacloud-darabonba-encode-util,
+  alibabacloud-darabonba-map,
+  alibabacloud-darabonba-signature-util,
+  alibabacloud-darabonba-string,
+  alibabacloud-gateway-sls-util,
+  alibabacloud-gateway-spi,
+  alibabacloud-openapi-util,
+  alibabacloud-tea-util,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "alibabacloud-gateway-sls";
+  version = "0.4.2";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchPypi {
+    pname = "alibabacloud_gateway_sls";
+    inherit (finalAttrs) version;
+    hash = "sha256-EGaFojtJqy8Ggu4sPhYNqbUOpGbeUxtOklm8jAWD1h4=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    alibabacloud-darabonba-array
+    alibabacloud-darabonba-encode-util
+    alibabacloud-darabonba-map
+    alibabacloud-darabonba-signature-util
+    alibabacloud-darabonba-string
+    alibabacloud-gateway-sls-util
+    alibabacloud-gateway-spi
+    alibabacloud-openapi-util
+    alibabacloud-tea-util
+  ];
+
+  pythonImportsCheck = [ "alibabacloud_gateway_sls" ];
+
+  # Module has only tests in the untagged upstream repo
+  doCheck = false;
+
+  meta = {
+    description = "Aliyun Gateway SLS Library for Python";
+    homepage = "https://pypi.org/project/alibabacloud-gateway-sls/";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1b8affd5be8f..f18487f858ff 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -702,6 +702,8 @@ self: super: with self; {
     callPackage ../development/python-modules/alibabacloud-gateway-oss-util
       { };
 
+  alibabacloud-gateway-sls = callPackage ../development/python-modules/alibabacloud-gateway-sls { };
+
   alibabacloud-gateway-sls-util =
     callPackage ../development/python-modules/alibabacloud-gateway-sls-util
       { };
