From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/32] python3Packages.alibabacloud-darabonba-map: init at 0.0.1
Date: Thu, 25 Jun 2026 23:27:36 +0000
Message-ID: <535426.patch.91a3fcf77f3d@nixpkgs.nixlore.dev>
In-Reply-To: <535426@nixpkgs.nixlore.dev>
References: <535426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535426/commits/91a3fcf77f3d2d205514d7bedfa149901c06d03e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alibaba Cloud Darabonba Map SDK Library for Python

https://github.com/aliyun/darabonba-map
---
 .../alibabacloud-darabonba-map/default.nix    | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 +++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/python-modules/alibabacloud-darabonba-map/default.nix

diff --git a/pkgs/development/python-modules/alibabacloud-darabonba-map/default.nix b/pkgs/development/python-modules/alibabacloud-darabonba-map/default.nix
new file mode 100644
index 000000000000..9f005664d0bb
--- /dev/null
+++ b/pkgs/development/python-modules/alibabacloud-darabonba-map/default.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "alibabacloud-darabonba-map";
+  version = "0.0.1";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchPypi {
+    pname = "alibabacloud_darabonba_map";
+    inherit (finalAttrs) version;
+    hash = "sha256-rbFzhGWKGo9yQY8YONS2pf0lZr/TkqPvBtnbsKWVoj8=";
+  };
+
+  build-system = [ setuptools ];
+
+  pythonImportsCheck = [ "alibabacloud_darabonba_map" ];
+
+  # Module has no tests
+  doCheck = false;
+
+  meta = {
+    description = "Alibaba Cloud Darabonba Map SDK Library for Python";
+    homepage = "https://github.com/aliyun/darabonba-map";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a76f2c1243cb..942780a4b4a1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -666,6 +666,10 @@ self: super: with self; {
 
   alibabacloud-cs20151215 = callPackage ../development/python-modules/alibabacloud-cs20151215 { };
 
+  alibabacloud-darabonba-map =
+    callPackage ../development/python-modules/alibabacloud-darabonba-map
+      { };
+
   alibabacloud-darabonba-signature-util =
     callPackage ../development/python-modules/alibabacloud-darabonba-signature-util
       { };
