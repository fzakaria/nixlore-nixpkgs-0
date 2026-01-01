From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.aliyun-python-sdk-alimt: init at 3.2.0
Date: Thu, 01 Jan 2026 16:16:53 +0000
Message-ID: <475943.patch.a361eddce2f5@nixpkgs.nixlore.dev>
In-Reply-To: <475943@nixpkgs.nixlore.dev>
References: <475943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475943/commits/a361eddce2f5b978784687ff673eb299ed3d063d
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../aliyun-python-sdk-alimt/default.nix       | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/aliyun-python-sdk-alimt/default.nix

diff --git a/pkgs/development/python-modules/aliyun-python-sdk-alimt/default.nix b/pkgs/development/python-modules/aliyun-python-sdk-alimt/default.nix
new file mode 100644
index 000000000000..0cf8c0d931e7
--- /dev/null
+++ b/pkgs/development/python-modules/aliyun-python-sdk-alimt/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  aliyun-python-sdk-core,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "aliyun-python-sdk-alimt";
+  version = "3.2.0";
+  format = "pyproject";
+
+  # Upstream doesn't tag releases on Github
+  # https://github.com/aliyun/aliyun-openapi-python-sdk/issues/551
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-oz8PNY/j6xE7pY91F8O5ed2j02q8tFl1A/u9Q5fYbuA=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ aliyun-python-sdk-core ];
+
+  # All components are stored in a mono repo
+  doCheck = false;
+
+  pythonImportsCheck = [ "aliyunsdkalimt" ];
+
+  meta = {
+    description = "ALIMT module of Aliyun Python SDK";
+    homepage = "https://github.com/aliyun/aliyun-openapi-python-sdk";
+    changelog = "https://github.com/aliyun/aliyun-openapi-python-sdk/blob/master/aliyun-python-sdk-sts/ChangeLog.txt";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ erictapen ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c0f172b404a1..ceb6f7432ea6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -640,6 +640,8 @@ self: super: with self; {
 
   alive-progress = callPackage ../development/python-modules/alive-progress { };
 
+  aliyun-python-sdk-alimt = callPackage ../development/python-modules/aliyun-python-sdk-alimt { };
+
   aliyun-python-sdk-cdn = callPackage ../development/python-modules/aliyun-python-sdk-cdn { };
 
   aliyun-python-sdk-config = callPackage ../development/python-modules/aliyun-python-sdk-config { };
