From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/32] python3Packages.alibabacloud-darabonba-encode-util: init at 0.0.2
Date: Thu, 25 Jun 2026 23:27:37 +0000
Message-ID: <535426.patch.e711e03b861c@nixpkgs.nixlore.dev>
In-Reply-To: <535426@nixpkgs.nixlore.dev>
References: <535426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535426/commits/e711e03b861cac530b74f460a01ce8b6d7aea7a9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darabonba Encode Util Library for Alibaba Cloud Python SDK

https://github.com/aliyun/darabonba-crypto-util
---
 .../default.nix                               | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 +++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/python-modules/alibabacloud-darabonba-encode-util/default.nix

diff --git a/pkgs/development/python-modules/alibabacloud-darabonba-encode-util/default.nix b/pkgs/development/python-modules/alibabacloud-darabonba-encode-util/default.nix
new file mode 100644
index 000000000000..3b630f976cfb
--- /dev/null
+++ b/pkgs/development/python-modules/alibabacloud-darabonba-encode-util/default.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "alibabacloud-darabonba-encode-util";
+  version = "0.0.2";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchPypi {
+    pname = "alibabacloud_darabonba_encode_util";
+    inherit (finalAttrs) version;
+    hash = "sha256-8cSE8nbWBFD6SbSymHGU50H8svf6rn8ofArmWryF/U0=";
+  };
+
+  build-system = [ setuptools ];
+
+  pythonImportsCheck = [ "alibabacloud_darabonba_encode_util" ];
+
+  # Module has no tests
+  doCheck = false;
+
+  meta = {
+    description = "Darabonba Encode Util Library for Alibaba Cloud Python SDK";
+    homepage = "https://github.com/aliyun/darabonba-crypto-util";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 942780a4b4a1..f8392d776411 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -666,6 +666,10 @@ self: super: with self; {
 
   alibabacloud-cs20151215 = callPackage ../development/python-modules/alibabacloud-cs20151215 { };
 
+  alibabacloud-darabonba-encode-util =
+    callPackage ../development/python-modules/alibabacloud-darabonba-encode-util
+      { };
+
   alibabacloud-darabonba-map =
     callPackage ../development/python-modules/alibabacloud-darabonba-map
       { };
