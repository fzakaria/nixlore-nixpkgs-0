From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] python313Packages.shared: init at 0.0.9
Date: Wed, 14 Jan 2026 11:52:48 +0000
Message-ID: <480017.patch.b02d2109a5ca@nixpkgs.nixlore.dev>
In-Reply-To: <480017@nixpkgs.nixlore.dev>
References: <480017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480017/commits/b02d2109a5ca2b15019889dc600622f5c6d56e3d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Data exchange and persistence based on human-readable files

https://github.com/pyrustic/shared
---
 .../python-modules/shared/default.nix         | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/shared/default.nix

diff --git a/pkgs/development/python-modules/shared/default.nix b/pkgs/development/python-modules/shared/default.nix
new file mode 100644
index 000000000000..8cb21e107292
--- /dev/null
+++ b/pkgs/development/python-modules/shared/default.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  kvf,
+  paradict,
+  probed,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "shared";
+  version = "0.0.9";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "pyrustic";
+    repo = "shared";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-roczP6WxpZ1AHjaD7XyjxYgb7hsP8a7hC6A3SYPNobQ=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    kvf
+    paradict
+    probed
+  ];
+
+  pythonImportsCheck = [ "shared" ];
+
+  # Module has no tests
+  doCheck = false;
+
+  meta = {
+    description = "Data exchange and persistence based on human-readable files";
+    homepage = "https://github.com/pyrustic/shared";
+    changelog = "https://github.com/pyrustic/shared/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9fc4be0d0f55..4fe0b30805a7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17179,6 +17179,8 @@ self: super: with self; {
 
   shaperglot = callPackage ../development/python-modules/shaperglot { };
 
+  shared = callPackage ../development/python-modules/shared { };
+
   sharedmem = callPackage ../development/python-modules/sharedmem { };
 
   sharkiq = callPackage ../development/python-modules/sharkiq { };
