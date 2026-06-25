From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/32] python3Packages.alibabacloud-darabonba-signature-util: init at 0.0.4
Date: Thu, 25 Jun 2026 23:27:35 +0000
Message-ID: <535426.patch.fd3288a0c01f@nixpkgs.nixlore.dev>
In-Reply-To: <535426@nixpkgs.nixlore.dev>
References: <535426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535426/commits/fd3288a0c01fc43bcff1c5b4b6de9854fd13e422
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darabonba Signature Util Library for Alibaba Cloud Python SDK

https://github.com/aliyun/darabonba-crypto-util
---
 .../default.nix                               | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/alibabacloud-darabonba-signature-util/default.nix

diff --git a/pkgs/development/python-modules/alibabacloud-darabonba-signature-util/default.nix b/pkgs/development/python-modules/alibabacloud-darabonba-signature-util/default.nix
new file mode 100644
index 000000000000..51abf003111a
--- /dev/null
+++ b/pkgs/development/python-modules/alibabacloud-darabonba-signature-util/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildPythonPackage,
+  cryptography,
+  fetchPypi,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "alibabacloud-darabonba-signature-util";
+  version = "0.0.4";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchPypi {
+    pname = "alibabacloud_darabonba_signature_util";
+    inherit (finalAttrs) version;
+    hash = "sha256-cdebKuZZV7z79pnO2JT9p4KzL5Y18WFmNVM+WpDV/rA=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ cryptography ];
+
+  pythonImportsCheck = [ "alibabacloud_darabonba_signature_util" ];
+
+  # Module has no tests
+  doCheck = false;
+
+  meta = {
+    description = "Darabonba Signature Util Library for Alibaba Cloud Python SDK";
+    homepage = "https://github.com/aliyun/darabonba-crypto-util";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b5111a6427bb..a76f2c1243cb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -666,6 +666,10 @@ self: super: with self; {
 
   alibabacloud-cs20151215 = callPackage ../development/python-modules/alibabacloud-cs20151215 { };
 
+  alibabacloud-darabonba-signature-util =
+    callPackage ../development/python-modules/alibabacloud-darabonba-signature-util
+      { };
+
   alibabacloud-darabonba-string =
     callPackage ../development/python-modules/alibabacloud-darabonba-string
       { };
