From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python313Packages.kvf: init at 0.0.3
Date: Wed, 14 Jan 2026 11:52:46 +0000
Message-ID: <480017.patch.f7d1e2baf9f5@nixpkgs.nixlore.dev>
In-Reply-To: <480017@nixpkgs.nixlore.dev>
References: <480017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480017/commits/f7d1e2baf9f545a1ac534620f68a61e53f921792
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The key-value file format with sections

https://pypi.org/project/kvf/
---
 .../python-modules/kvf/default.nix            | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/kvf/default.nix

diff --git a/pkgs/development/python-modules/kvf/default.nix b/pkgs/development/python-modules/kvf/default.nix
new file mode 100644
index 000000000000..ac333b93f82a
--- /dev/null
+++ b/pkgs/development/python-modules/kvf/default.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  braq,
+  buildPythonPackage,
+  fetchPypi,
+  paradict,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "kvf";
+  version = "0.0.3";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-9IhbG75myMIP2r5c7es8Dl0SpUrElfnl/Pb+0ODFG3M=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    braq
+    paradict
+  ];
+
+  pythonImportsCheck = [ "kvf" ];
+
+  # Module has no tests
+  doCheck = false;
+
+  meta = {
+    description = "The key-value file format with sections";
+    homepage = "https://pypi.org/project/kvf/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 16851296068d..c50e473ad5c5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8185,6 +8185,8 @@ self: super: with self; {
 
   kuzu = callPackage ../development/python-modules/kuzu { };
 
+  kvf = callPackage ../development/python-modules/kvf { };
+
   l18n = callPackage ../development/python-modules/l18n { };
 
   la-panic = callPackage ../development/python-modules/la-panic { };
