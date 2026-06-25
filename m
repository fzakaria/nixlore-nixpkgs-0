From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/32] python3Packages.alibabacloud-actiontrail20200706: init at 2.6.0
Date: Thu, 25 Jun 2026 23:27:26 +0000
Message-ID: <535426.patch.7157147caf7c@nixpkgs.nixlore.dev>
In-Reply-To: <535426@nixpkgs.nixlore.dev>
References: <535426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535426/commits/7157147caf7c4d508cb3ed77bcbe7661959d2418
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alibaba Cloud ActionTrail (20200706) SDK Library for Python

https://pypi.org/project/alibabacloud-actiontrail20200706/
---
 .../default.nix                               | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/alibabacloud-actiontrail20200706/default.nix

diff --git a/pkgs/development/python-modules/alibabacloud-actiontrail20200706/default.nix b/pkgs/development/python-modules/alibabacloud-actiontrail20200706/default.nix
new file mode 100644
index 000000000000..5482393be588
--- /dev/null
+++ b/pkgs/development/python-modules/alibabacloud-actiontrail20200706/default.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  alibabacloud-tea-openapi,
+  buildPythonPackage,
+  darabonba-core,
+  fetchPypi,
+  nix-update-script,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "alibabacloud-actiontrail20200706";
+  version = "2.6.0";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchPypi {
+    pname = "alibabacloud_actiontrail20200706";
+    inherit (finalAttrs) version;
+    hash = "sha256-+vsUsjOZPaV8+GjmSQMGu62hmuNLDRcCvJo52WFNAVc=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    alibabacloud-tea-openapi
+    darabonba-core
+  ];
+
+  pythonImportsCheck = [ "alibabacloud_actiontrail20200706" ];
+
+  # Module has no tests
+  doCheck = false;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Alibaba Cloud ActionTrail (20200706) SDK Library for Python";
+    homepage = "https://pypi.org/project/alibabacloud-actiontrail20200706/";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c7cf8bed9754..f76a633ff95c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -654,6 +654,10 @@ self: super: with self; {
 
   algebraic-data-types = callPackage ../development/python-modules/algebraic-data-types { };
 
+  alibabacloud-actiontrail20200706 =
+    callPackage ../development/python-modules/alibabacloud-actiontrail20200706
+      { };
+
   alibabacloud-credentials = callPackage ../development/python-modules/alibabacloud-credentials { };
 
   alibabacloud-credentials-api =
