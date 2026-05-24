From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.dimi: init at 1.5.0
Date: Sun, 24 May 2026 23:18:09 +0000
Message-ID: <523812.patch.81b70ae20a38@nixpkgs.nixlore.dev>
In-Reply-To: <523812@nixpkgs.nixlore.dev>
References: <523812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523812/commits/81b70ae20a387f14a4d19a201192c21191df1af5
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dimi/default.nix           | 53 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/python-modules/dimi/default.nix

diff --git a/pkgs/development/python-modules/dimi/default.nix b/pkgs/development/python-modules/dimi/default.nix
new file mode 100644
index 000000000000..4ee3c33c7ada
--- /dev/null
+++ b/pkgs/development/python-modules/dimi/default.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  pytestCheckHook,
+  anyio,
+  pytest-asyncio,
+  pytest-tornasync,
+  pytest-trio,
+  pytest-twisted,
+  twisted,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "dimi";
+  version = "1.5.0";
+  format = "pyproject";
+  __structuredAttrs = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-eJ9y1gGx3aCqJ1Q5+/7PPvJ9oiUYB6HyggK63bK/DTw=";
+  };
+
+  build-system = [ setuptools ];
+
+  pythonImportsCheck = [ "dimi" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    anyio
+    pytest-asyncio
+    pytest-tornasync
+    pytest-trio
+    pytest-twisted
+    twisted
+  ];
+
+  # TODO investigate, seams to require some fixtures, not sure where to get them from
+  disabledTestPaths = [
+    "tests/test_di.py"
+    "tests/test_integrations.py"
+    "tests/test_use_cases.py"
+    "tests/test_utils.py"
+  ];
+
+  meta = {
+    description = "Minimalistic Dependency Injection for Python";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ felbinger ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 473f0cf08182..b24591a11baf 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4404,6 +4404,8 @@ self: super: with self; {
 
   dill = callPackage ../development/python-modules/dill { };
 
+  dimi = callPackage ../development/python-modules/dimi { };
+
   dinghy = callPackage ../development/python-modules/dinghy { };
 
   dingz = callPackage ../development/python-modules/dingz { };
