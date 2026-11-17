From: "b-rodrigues" <brodriguesco@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.stdio-mgr: init at 1.0.1.1
Date: Tue, 17 Nov 2026 16:59:02 +0000
Message-ID: <589580.patch.05ed04fa3431@nixpkgs.nixlore.dev>
In-Reply-To: <589580@nixpkgs.nixlore.dev>
References: <589580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589580/commits/05ed04fa343179adefbd22328809cd02e0d5368d
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Packaged as a dependency of the sphobjinv test suite
(requirements-dev.txt), and useful as a standalone library.

https://github.com/bskinn/stdio-mgr/blob/v1.0.1.1/CHANGELOG.md

Assisted-by: Freebuff (Muse Spark 1.3)
---
 .../python-modules/stdio-mgr/default.nix      | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/stdio-mgr/default.nix

diff --git a/pkgs/development/python-modules/stdio-mgr/default.nix b/pkgs/development/python-modules/stdio-mgr/default.nix
new file mode 100644
index 000000000000..a8d1d47768df
--- /dev/null
+++ b/pkgs/development/python-modules/stdio-mgr/default.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  attrs,
+  buildPythonPackage,
+  fetchPypi,
+  pythonOlder,
+  setuptools,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "stdio-mgr";
+  version = "1.0.1.1";
+  pyproject = true;
+
+  disabled = pythonOlder "3.10";
+
+  src = fetchPypi {
+    pname = "stdio_mgr";
+    inherit (finalAttrs) version;
+    hash = "sha256-7WIPxOTNA01Iap3hw4hQf5E7Oh/I4T86BB7fwL4uqoc=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ attrs ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "stdio_mgr" ];
+
+  meta = {
+    description = "Context manager for managing stdin, stdout, and stderr";
+    homepage = "https://github.com/bskinn/stdio-mgr";
+    changelog = "https://github.com/bskinn/stdio-mgr/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ b-rodrigues ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c2d398202ea5..33329ebd627b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20345,6 +20345,8 @@ self: super: with self; {
 
   std2 = callPackage ../development/python-modules/std2 { };
 
+  stdio-mgr = callPackage ../development/python-modules/stdio-mgr { };
+
   stdiomask = callPackage ../development/python-modules/stdiomask { };
 
   stdlib-list = callPackage ../development/python-modules/stdlib-list { };
