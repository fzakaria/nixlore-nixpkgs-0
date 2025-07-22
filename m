From: "Arunabh" <arunabhghosh98@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/55] pythonPackages.pymisp: init at 2.4.174
Date: Tue, 22 Jul 2025 00:26:22 +0000
Message-ID: <427277.patch.500fe44443e6@nixpkgs.nixlore.dev>
In-Reply-To: <427277@nixpkgs.nixlore.dev>
References: <427277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427277/commits/500fe44443e6f7336880e6cdd0d171ed917793c8
X-GitHub-Login: canberkkoc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: John Soo <jsoo1@users.noreply.github.com>
---
 .../python-modules/pymisp/default.nix         | 61 +++++++++++++++++++
 .../pymisp/pymisp-remove-poetry-group.patch   | 25 ++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 88 insertions(+)
 create mode 100644 pkgs/development/python-modules/pymisp/default.nix
 create mode 100644 pkgs/development/python-modules/pymisp/pymisp-remove-poetry-group.patch

diff --git a/pkgs/development/python-modules/pymisp/default.nix b/pkgs/development/python-modules/pymisp/default.nix
new file mode 100644
index 000000000000..f8a5d16233b9
--- /dev/null
+++ b/pkgs/development/python-modules/pymisp/default.nix
@@ -0,0 +1,61 @@
+{ lib, buildPythonPackage, fetchFromGitHub, pythonOlder, pytestCheckHook, pytest-mock, poetry-core
+, requests, python-dateutil, jsonschema, deprecated, setuptools
+}:
+
+let version = "2.4.174"; in
+
+buildPythonPackage {
+  pname = "pymisp";
+  inherit version;
+  format = "pyproject";
+  disabled = pythonOlder "3.8";
+
+  src = fetchFromGitHub {
+    owner = "MISP";
+    repo = "PyMISP";
+    rev = "v${version}";
+    hash = "sha256-OBchUEz+ZK6XNbnFFL6nsCuXniZ0vAfdJLj6LaFC2i0=";
+  };
+
+  patches = [ ./pymisp-remove-poetry-group.patch ];
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace 'jsonschema = "^4.18.4"' 'jsonschema = "*"' \
+      --replace 'requests = "^2.31.0"' 'requests = "*"' \
+      --replace 'deprecated = "^1.2.14"' 'deprecated = "*"' \
+      --replace 'publicsuffixlist = {version = "^0.10.0.20230730", optional = true}' ""
+  '';
+
+  nativeBuildInputs = [ poetry-core setuptools ];
+
+  checkInputs = [ pytestCheckHook pytest-mock ];
+
+  propagatedBuildInputs = [
+    requests python-dateutil jsonschema deprecated
+  ];
+
+  pythonImportsCheck = [ "pymisp" ];
+
+  # testing optional email feature
+  pytestFlagsArray = [ "--ignore tests/test_emailobject.py" ];
+
+  disabledTests = [
+    "test_mime"
+    "test_default_attributes"
+    "test_feed"
+    "test_git_vuln_finder"
+    "test_obj_default_values"
+    "test_object_galaxy"
+    "test_object_tag"
+    "test_to_dict_json_format"
+  ];
+
+  meta = with lib; {
+    description = "Python API for MISP";
+    homepage =  "https://github.com/MISP/PyMISP";
+    maintainers = [ maintainers.jsoo1 ];
+    platforms = platforms.unix;
+    license = licenses.bsd2;
+  };
+}
diff --git a/pkgs/development/python-modules/pymisp/pymisp-remove-poetry-group.patch b/pkgs/development/python-modules/pymisp/pymisp-remove-poetry-group.patch
new file mode 100644
index 000000000000..0c17d0c358ec
--- /dev/null
+++ b/pkgs/development/python-modules/pymisp/pymisp-remove-poetry-group.patch
@@ -0,0 +1,25 @@
+diff --git a/pyproject.toml b/pyproject.toml
+index 7fc1a65..15548d8 100644
+--- a/pyproject.toml
++++ b/pyproject.toml
+@@ -71,20 +71,6 @@ url = ['pyfaup']
+ email = ['extract_msg', "RTFDE", "oletools"]
+ brotli = ['urllib3']
+ 
+-[tool.poetry.group.dev.dependencies]
+-requests-mock = "^1.11.0"
+-mypy = "^1.4.1"
+-ipython = [
+-    {version = "<8.13.0", python = "<3.9"},
+-    {version = "^8.13.0", python = ">=3.9"}
+-]
+-jupyterlab = "^4.0.3"
+-types-requests = "^2.31.0.2"
+-types-python-dateutil = "^2.8.19.14"
+-types-redis = "^4.6.0.3"
+-types-Flask = "^1.1.6"
+-pytest-cov = "^4.1.0"
+-
+ [build-system]
+ requires = ["poetry_core>=1.1", "setuptools"]
+ build-backend = "poetry.core.masonry.api"
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 155c29d3b09a..dee82d480526 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12670,6 +12670,8 @@ self: super: with self; {
 
   pymitv = callPackage ../development/python-modules/pymitv { };
 
+  pymisp = callPackage ../development/python-modules/pymisp { };
+
   pymodbus = callPackage ../development/python-modules/pymodbus { };
 
   pymodbus-repl = callPackage ../development/python-modules/pymodbus-repl { };
