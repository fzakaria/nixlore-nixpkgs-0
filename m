From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.alibabacloud-gateway-pop: init at 0.1.6
Date: Mon, 16 Nov 2026 23:52:05 +0000
Message-ID: <589240.patch.d521c1dac263@nixpkgs.nixlore.dev>
In-Reply-To: <589240@nixpkgs.nixlore.dev>
References: <589240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589240/commits/d521c1dac26321e8ccebe566d57b7933f45a0bc4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alibaba Cloud Gateway POP SDK Library for Python

https://pypi.org/project/alibabacloud-gateway-pop/
---
 .../alibabacloud-gateway-pop/default.nix      | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/alibabacloud-gateway-pop/default.nix

diff --git a/pkgs/development/python-modules/alibabacloud-gateway-pop/default.nix b/pkgs/development/python-modules/alibabacloud-gateway-pop/default.nix
new file mode 100644
index 000000000000..72bac3a485c9
--- /dev/null
+++ b/pkgs/development/python-modules/alibabacloud-gateway-pop/default.nix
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
+  pname = "alibabacloud-gateway-pop";
+  version = "0.1.6";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchPypi {
+    pname = "alibabacloud_gateway_pop";
+    inherit (finalAttrs) version;
+    hash = "sha256-SYdX+Psa/GqpYKlBz8NikkOA17wCGxi2BCfX5VXFXr0=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    alibabacloud-tea-openapi
+    darabonba-core
+  ];
+
+  pythonImportsCheck = [ "alibabacloud_gateway_pop" ];
+
+  # Module has no tests
+  doCheck = false;
+
+  meta = {
+    description = "Alibaba Cloud Gateway POP SDK Library for Python";
+    homepage = "https://pypi.org/project/alibabacloud-gateway-pop/";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6bb67cf02abc..b61496939a47 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -746,6 +746,8 @@ self: super: with self; {
     callPackage ../development/python-modules/alibabacloud-gateway-oss-util
       { };
 
+  alibabacloud-gateway-pop = callPackage ../development/python-modules/alibabacloud-gateway-pop { };
+
   alibabacloud-gateway-sls = callPackage ../development/python-modules/alibabacloud-gateway-sls { };
 
   alibabacloud-gateway-sls-util =
