From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python313Packages.pytest-docker: init at 3.2.3
Date: Sat, 04 Oct 2025 23:55:57 +0000
Message-ID: <448686.patch.c2a560bee32d@nixpkgs.nixlore.dev>
In-Reply-To: <448686@nixpkgs.nixlore.dev>
References: <448686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448686/commits/c2a560bee32dea42708684e2602a9971c594dd81
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Docker-based integration tests

https://github.com/avast/pytest-docker
---
 .../python-modules/pytest-docker/default.nix  | 64 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 66 insertions(+)
 create mode 100644 pkgs/development/python-modules/pytest-docker/default.nix

diff --git a/pkgs/development/python-modules/pytest-docker/default.nix b/pkgs/development/python-modules/pytest-docker/default.nix
new file mode 100644
index 000000000000..e16888e1b635
--- /dev/null
+++ b/pkgs/development/python-modules/pytest-docker/default.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  attrs,
+  buildPythonPackage,
+  fetchFromGitHub,
+  py,
+  pytest-mypy,
+  pytest-pycodestyle,
+  pytest-pylint,
+  pytest,
+  pytestCheckHook,
+  requests,
+  setuptools,
+  types-requests,
+  types-setuptools,
+  writableTmpDirAsHomeHook,
+}:
+
+buildPythonPackage rec {
+  pname = "pytest-docker";
+  version = "3.2.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "avast";
+    repo = "pytest-docker";
+    tag = "v${version}";
+    hash = "sha256-LV4v4vyfXwFHOYJdS3kPyPbFWpwXfx1rKZQfFQ0pdQ4=";
+  };
+
+  build-system = [ setuptools ];
+
+  buildInputs = [ pytest ];
+
+  dependencies = [ attrs ];
+
+  nativeCheckInputs = [
+    py
+    pytest-mypy
+    pytest-pycodestyle
+    pytest-pylint
+    pytestCheckHook
+    requests
+    types-requests
+    types-setuptools
+    writableTmpDirAsHomeHook
+  ];
+
+  pythonImportsCheck = [ "pytest_docker" ];
+
+  disabledTests = [
+    # Tests wants to run docker
+    "test_containers_and_volumes_get_cleaned_up"
+    "test_main_fixtures_work"
+  ];
+
+  meta = {
+    description = "Docker-based integration tests";
+    homepage = "https://github.com/avast/pytest-docker";
+    changelog = "https://github.com/avast/pytest-docker/blob/${src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1782cf5592fa..560ecc8aa937 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14451,6 +14451,8 @@ self: super: with self; {
 
   pytest-django = callPackage ../development/python-modules/pytest-django { };
 
+  pytest-docker = callPackage ../development/python-modules/pytest-docker { };
+
   pytest-docker-tools = callPackage ../development/python-modules/pytest-docker-tools { };
 
   pytest-doctestplus = callPackage ../development/python-modules/pytest-doctestplus { };
