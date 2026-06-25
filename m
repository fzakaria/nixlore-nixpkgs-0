From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/32] python3Packages.alibabacloud-gateway-oss: init at 0.0.27
Date: Thu, 25 Jun 2026 23:27:40 +0000
Message-ID: <535426.patch.196cedd08c76@nixpkgs.nixlore.dev>
In-Reply-To: <535426@nixpkgs.nixlore.dev>
References: <535426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535426/commits/196cedd08c76c945df154b49bef14899c40b7149
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aliyun Gateway OSS Library for Python

https://pypi.org/project/alibabacloud-gateway-oss/
---
 .../alibabacloud-gateway-oss/default.nix      | 63 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 65 insertions(+)
 create mode 100644 pkgs/development/python-modules/alibabacloud-gateway-oss/default.nix

diff --git a/pkgs/development/python-modules/alibabacloud-gateway-oss/default.nix b/pkgs/development/python-modules/alibabacloud-gateway-oss/default.nix
new file mode 100644
index 000000000000..fe70db7d78ff
--- /dev/null
+++ b/pkgs/development/python-modules/alibabacloud-gateway-oss/default.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  alibabacloud-darabonba-array,
+  alibabacloud-darabonba-encode-util,
+  alibabacloud-darabonba-map,
+  alibabacloud-darabonba-signature-util,
+  alibabacloud-darabonba-string,
+  alibabacloud-darabonba-time,
+  alibabacloud-gateway-oss-util,
+  alibabacloud-gateway-spi,
+  alibabacloud-openapi-util,
+  alibabacloud-oss-util,
+  alibabacloud-tea-util,
+  alibabacloud-tea-xml,
+  buildPythonPackage,
+  darabonba-core,
+  fetchPypi,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "alibabacloud-gateway-oss";
+  version = "0.0.27";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchPypi {
+    pname = "alibabacloud_gateway_oss";
+    inherit (finalAttrs) version;
+    hash = "sha256-sUBDgkDLzieRDe08J2iVdcAwHwrhGghKqii3ST3rYFI=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    alibabacloud-gateway-spi
+    alibabacloud-tea-util
+    alibabacloud-oss-util
+    alibabacloud-openapi-util
+    alibabacloud-tea-xml
+    alibabacloud-darabonba-string
+    alibabacloud-darabonba-map
+    alibabacloud-darabonba-array
+    alibabacloud-darabonba-encode-util
+    alibabacloud-darabonba-signature-util
+    alibabacloud-darabonba-time
+    alibabacloud-gateway-oss-util
+    darabonba-core
+  ];
+
+  pythonImportsCheck = [ "alibabacloud_gateway_oss" ];
+
+  # Module has only tests in the untagged upstream repo
+  doCheck = false;
+
+  meta = {
+    description = "Aliyun Gateway OSS Library for Python";
+    homepage = "https://pypi.org/project/alibabacloud-gateway-oss/";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 02cb55b83427..11993cee3373 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -696,6 +696,8 @@ self: super: with self; {
     callPackage ../development/python-modules/alibabacloud-endpoint-util
       { };
 
+  alibabacloud-gateway-oss = callPackage ../development/python-modules/alibabacloud-gateway-oss { };
+
   alibabacloud-gateway-oss-util =
     callPackage ../development/python-modules/alibabacloud-gateway-oss-util
       { };
