From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/64] python3Packages.pytest-aioresponses: init at 0.3.0
Date: Fri, 31 Oct 2025 22:50:18 +0000
Message-ID: <457380.patch.265b498a9a5d@nixpkgs.nixlore.dev>
In-Reply-To: <457380@nixpkgs.nixlore.dev>
References: <457380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457380/commits/265b498a9a5d300586722529d865a2aef9ae557b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pytest-aioresponses/default.nix           | 59 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/development/python-modules/pytest-aioresponses/default.nix

diff --git a/pkgs/development/python-modules/pytest-aioresponses/default.nix b/pkgs/development/python-modules/pytest-aioresponses/default.nix
new file mode 100644
index 000000000000..4f0a60fa3912
--- /dev/null
+++ b/pkgs/development/python-modules/pytest-aioresponses/default.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchpatch,
+  fetchPypi,
+  poetry-core,
+  aioresponses,
+  pytest,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "pytest-aioresponses";
+  version = "0.3.0";
+  pyproject = true;
+
+  # no tags on GitHub
+  src = fetchPypi {
+    pname = "pytest_aioresponses";
+    inherit version;
+    hash = "sha256-VnezLfoaNpCLNHUktYZ6qzWsHFzh1JcCRNb2YAm8p7Y=";
+  };
+
+  patches = [
+    # https://github.com/pheanex/pytest-aioresponses/pull/5
+    (fetchpatch {
+      name = "use-poetry-core.patch";
+      url = "https://github.com/pheanex/pytest-aioresponses/commit/05595c1b73a9d9b01179bd434fb7cc57230c9251.patch";
+      hash = "sha256-CejYyzAYwsueI0k9O4fcTGC0O8dz0vgE057IrvC5YRo=";
+    })
+  ];
+
+  build-system = [ poetry-core ];
+
+  dependencies = [
+    aioresponses
+  ];
+
+  buildInputs = [
+    pytest
+  ];
+
+  pythonImportsCheck = [ "pytest_aioresponses" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  # test_pytest_aioresponses.py isn't distributed on PyPI
+  doCheck = false;
+
+  meta = {
+    changelog = "https://github.com/pheanex/pytest-aioresponses/blob/main/Changelog";
+    description = "Py.test integration for aioresponses";
+    homepage = "https://github.com/pheanex/pytest-aioresponses";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 90055cc2154c..d9287e3c6811 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14515,6 +14515,8 @@ self: super: with self; {
 
   pytest-aiohttp = callPackage ../development/python-modules/pytest-aiohttp { };
 
+  pytest-aioresponses = callPackage ../development/python-modules/pytest-aioresponses { };
+
   pytest-annotate = callPackage ../development/python-modules/pytest-annotate { };
 
   pytest-ansible = callPackage ../development/python-modules/pytest-ansible { };
