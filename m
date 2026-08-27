From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytest-skip-slow: init at 1.0
Date: Thu, 27 Aug 2026 22:27:33 +0000
Message-ID: <557186.patch.e2ac6ddb39dc@nixpkgs.nixlore.dev>
In-Reply-To: <557186@nixpkgs.nixlore.dev>
References: <557186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557186/commits/e2ac6ddb39dcbfcd98c301b163d4a83865adbf58
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pytest plugin to skip `@pytest.mark.slow` tests by default

https://github.com/okken/pytest-skip-slow
---
 .../pytest-skip-slow/default.nix              | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/pytest-skip-slow/default.nix

diff --git a/pkgs/development/python-modules/pytest-skip-slow/default.nix b/pkgs/development/python-modules/pytest-skip-slow/default.nix
new file mode 100644
index 000000000000..39f70a6891a2
--- /dev/null
+++ b/pkgs/development/python-modules/pytest-skip-slow/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  flit-core,
+  pytest,
+  pytestCheckHook,
+  nix-update-script,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pytest-skip-slow";
+  version = "1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "okken";
+    repo = "pytest-skip-slow";
+    tag = finalAttrs.version;
+    hash = "sha256-Pn8GEHUvBJUoXrCxSxcG8H+Cm6ITmOcY1JsVj07U0jw=";
+  };
+
+  build-system = [ flit-core ];
+
+  buildInputs = [ pytest ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "pytest_skip_slow" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Pytest plugin to skip `@pytest.mark.slow` tests by default";
+    homepage = "https://github.com/okken/pytest-skip-slow";
+    changelog = "https://github.com/okken/pytest-skip-slow/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d8e70ec95add..7866ac047f7b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16612,6 +16612,8 @@ self: super: with self; {
 
   pytest-shutil = callPackage ../development/python-modules/pytest-shutil { };
 
+  pytest-skip-slow = callPackage ../development/python-modules/pytest-skip-slow { };
+
   pytest-smtpd = callPackage ../development/python-modules/pytest-smtpd { };
 
   pytest-snapshot = callPackage ../development/python-modules/pytest-snapshot { };
