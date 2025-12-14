From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] python313Packages.alibabacloud-gateway-spi: init at 0.0.3
Date: Sun, 14 Dec 2025 13:54:37 +0000
Message-ID: <470741.patch.50af606daee6@nixpkgs.nixlore.dev>
In-Reply-To: <470741@nixpkgs.nixlore.dev>
References: <470741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470741/commits/50af606daee6dc1bdc978a331525a1bceb57a3a9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aliyun Gateway SPI Library for Python

https://pypi.org/project/alibabacloud-gateway-spi/
---
 .../alibabacloud-gateway-spi/default.nix      | 35 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/alibabacloud-gateway-spi/default.nix

diff --git a/pkgs/development/python-modules/alibabacloud-gateway-spi/default.nix b/pkgs/development/python-modules/alibabacloud-gateway-spi/default.nix
new file mode 100644
index 000000000000..49cec2b80802
--- /dev/null
+++ b/pkgs/development/python-modules/alibabacloud-gateway-spi/default.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  alibabacloud-credentials,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "alibabacloud-gateway-spi";
+  version = "0.0.3";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "alibabacloud_gateway_spi";
+    inherit version;
+    hash = "sha256-ENHFOj/F+HkV+9a0mFuYM4p3bptEoCY/VmQ8UEgiO4s=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ alibabacloud-credentials ];
+
+  pythonImportsCheck = [ "alibabacloud_gateway_spi" ];
+
+  # Module has only tests in the untagged upstream repo
+  doCheck = false;
+
+  meta = {
+    description = "Aliyun Gateway SPI Library for Python";
+    homepage = "https://pypi.org/project/alibabacloud-gateway-spi/";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 861b4b5b3299..9ef68eb838d9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -616,6 +616,8 @@ self: super: with self; {
     callPackage ../development/python-modules/alibabacloud-endpoint-util
       { };
 
+  alibabacloud-gateway-spi = callPackage ../development/python-modules/alibabacloud-gateway-spi { };
+
   alibabacloud-tea = callPackage ../development/python-modules/alibabacloud-tea { };
 
   alibabacloud-tea-util = callPackage ../development/python-modules/alibabacloud-tea-util { };
