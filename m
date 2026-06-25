From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/32] python3Packages.darabonba-core: init at 1.0.7
Date: Thu, 25 Jun 2026 23:27:19 +0000
Message-ID: <535426.patch.b0edce3edd38@nixpkgs.nixlore.dev>
In-Reply-To: <535426@nixpkgs.nixlore.dev>
References: <535426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535426/commits/b0edce3edd381f783762afba3f9fb40bc661de71
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The darabonba module of alibabaCloud Python SDK

https://github.com/aliyun/tea-python
---
 .../python-modules/darabonba-core/default.nix | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/darabonba-core/default.nix

diff --git a/pkgs/development/python-modules/darabonba-core/default.nix b/pkgs/development/python-modules/darabonba-core/default.nix
new file mode 100644
index 000000000000..00b697641aca
--- /dev/null
+++ b/pkgs/development/python-modules/darabonba-core/default.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  aiohttp,
+  alibabacloud-tea,
+  buildPythonPackage,
+  fetchPypi,
+  requests,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "darabonba-core";
+  version = "1.0.7";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchPypi {
+    pname = "darabonba_core";
+    inherit (finalAttrs) version;
+    hash = "sha256-wt4u4mBoK0wIyexneT3maivfMWNjuRZfFSuayqFrTcM=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    aiohttp
+    alibabacloud-tea
+    requests
+  ];
+
+  pythonImportsCheck = [ "Tea" ];
+
+  # Module has no tests
+  doCheck = false;
+
+  meta = {
+    description = "The darabonba module of alibabaCloud Python SDK";
+    homepage = "https://github.com/aliyun/tea-python";
+    changelog = "https://github.com/aliyun/tea-python/blob/master/ChangeLog.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f3cb3778fdd7..71123c5e28af 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3583,6 +3583,8 @@ self: super: with self; {
 
   daqp = callPackage ../development/python-modules/daqp { };
 
+  darabonba-core = callPackage ../development/python-modules/darabonba-core { };
+
   darkdetect = callPackage ../development/python-modules/darkdetect { };
 
   dartsim = toPythonModule (
