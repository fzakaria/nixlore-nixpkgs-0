From: "Robert Sliwinski" <r@sliwi.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pythonPackages.pytest-plus: init at 0.8.1
Date: Fri, 08 Aug 2025 09:01:57 +0000
Message-ID: <431958.patch.1f82bcd4b653@nixpkgs.nixlore.dev>
In-Reply-To: <431958@nixpkgs.nixlore.dev>
References: <431958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431958/commits/1f82bcd4b6531e5c30eeb2637c1d2f7674c0c017
X-GitHub-Login: robsliwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytest-plus/default.nix    | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/pytest-plus/default.nix

diff --git a/pkgs/development/python-modules/pytest-plus/default.nix b/pkgs/development/python-modules/pytest-plus/default.nix
new file mode 100644
index 000000000000..bcfd6cd33f2d
--- /dev/null
+++ b/pkgs/development/python-modules/pytest-plus/default.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pytestCheckHook,
+  pythonOlder,
+  setuptools,
+  setuptools-scm,
+}:
+
+buildPythonPackage rec {
+  pname = "pytest-plus";
+  version = "0.8.1";
+  pyproject = true;
+
+  disabled = pythonOlder "3.10";
+
+  src = fetchFromGitHub {
+    owner = "pytest-dev";
+    repo = "pytest-plus";
+    tag = "v${version}";
+    hash = "sha256-XlEtekOASIjZretTbQAf0eyQN6qZ9c6zI1ESss/hxfI=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  enabledTestPaths = [ "test/" ];
+
+  pythonImportsCheck = [ "pytest_plus" ];
+
+  meta = with lib; {
+    description = "pytest-plus adds new features to pytest";
+    homepage = "https://github.com/pytest-dev/pytest-plus";
+    changelog = "https://github.com/pytest-dev/pytest-plus/releases/tag/${src.tag}";
+    license = licenses.mit;
+    maintainers = with maintainers; [ robsliwi ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7457cb63d539..e3cd13b3bd99 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14299,6 +14299,8 @@ self: super: with self; {
 
   pytest-plt = callPackage ../development/python-modules/pytest-plt { };
 
+  pytest-plus = callPackage ../development/python-modules/pytest-plus { };
+
   pytest-pook = callPackage ../development/python-modules/pytest-pook { };
 
   pytest-postgresql = callPackage ../development/python-modules/pytest-postgresql { };
