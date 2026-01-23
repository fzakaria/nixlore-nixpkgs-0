From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/28] python3Packages.aocd: migrate to by-name
Date: Fri, 23 Jan 2026 01:28:35 +0000
Message-ID: <482889.patch.786605fbd7a1@nixpkgs.nixlore.dev>
In-Reply-To: <482889@nixpkgs.nixlore.dev>
References: <482889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482889/commits/786605fbd7a15801fe758faf48278a69bd3ad9a3
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ao/aocd/package.nix              |  4 +
 pkgs/by-name/ao/aocd/unwrapped.nix            | 76 +++++++++++++++++++
 .../python-modules/aocd/default.nix           | 76 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 pkgs/top-level/python-packages.nix            |  2 +-
 5 files changed, 81 insertions(+), 79 deletions(-)
 create mode 100644 pkgs/by-name/ao/aocd/package.nix
 create mode 100644 pkgs/by-name/ao/aocd/unwrapped.nix
 delete mode 100644 pkgs/development/python-modules/aocd/default.nix

diff --git a/pkgs/by-name/ao/aocd/package.nix b/pkgs/by-name/ao/aocd/package.nix
new file mode 100644
index 000000000000..91ced33d3221
--- /dev/null
+++ b/pkgs/by-name/ao/aocd/package.nix
@@ -0,0 +1,4 @@
+{
+  python3Packages,
+}:
+python3Packages.toPythonApplication python3Packages.aocd
diff --git a/pkgs/by-name/ao/aocd/unwrapped.nix b/pkgs/by-name/ao/aocd/unwrapped.nix
new file mode 100644
index 000000000000..888742aafac2
--- /dev/null
+++ b/pkgs/by-name/ao/aocd/unwrapped.nix
@@ -0,0 +1,76 @@
+{
+  lib,
+  aocd-example-parser,
+  beautifulsoup4,
+  buildPythonPackage,
+  fetchFromGitHub,
+  numpy,
+  pebble,
+  pook,
+  pytest-freezegun,
+  pytest-mock,
+  pytest-cov-stub,
+  pytest-raisin,
+  pytest-socket,
+  pytestCheckHook,
+  python-dateutil,
+  requests,
+  requests-mock,
+  rich,
+  setuptools,
+  termcolor,
+  tzlocal,
+}:
+
+buildPythonPackage rec {
+  pname = "aocd";
+  version = "2.2.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "wimglenn";
+    repo = "advent-of-code-data";
+    tag = "v${version}";
+    hash = "sha256-Oe+9Ur5O2GSRY7qB8oja7quJqEX/0yXKh4R5+N4kv7Q=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    aocd-example-parser
+    beautifulsoup4
+    pebble
+    python-dateutil
+    requests
+    rich # for example parser aoce. must either be here or checkInputs
+    termcolor
+    tzlocal
+  ];
+
+  nativeCheckInputs = [
+    numpy
+    pook
+    pytest-freezegun
+    pytest-mock
+    pytest-raisin
+    pytest-socket
+    pytestCheckHook
+    pytest-cov-stub
+    requests-mock
+  ];
+
+  enabledTestPaths = [
+    "tests/"
+  ];
+
+  pythonImportsCheck = [ "aocd" ];
+
+  meta = {
+    description = "Get your Advent of Code data with a single import statement";
+    homepage = "https://github.com/wimglenn/advent-of-code-data";
+    changelog = "https://github.com/wimglenn/advent-of-code-data/releases/tag/${src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ aadibajpai ];
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/development/python-modules/aocd/default.nix b/pkgs/development/python-modules/aocd/default.nix
deleted file mode 100644
index 888742aafac2..000000000000
--- a/pkgs/development/python-modules/aocd/default.nix
+++ /dev/null
@@ -1,76 +0,0 @@
-{
-  lib,
-  aocd-example-parser,
-  beautifulsoup4,
-  buildPythonPackage,
-  fetchFromGitHub,
-  numpy,
-  pebble,
-  pook,
-  pytest-freezegun,
-  pytest-mock,
-  pytest-cov-stub,
-  pytest-raisin,
-  pytest-socket,
-  pytestCheckHook,
-  python-dateutil,
-  requests,
-  requests-mock,
-  rich,
-  setuptools,
-  termcolor,
-  tzlocal,
-}:
-
-buildPythonPackage rec {
-  pname = "aocd";
-  version = "2.2.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "wimglenn";
-    repo = "advent-of-code-data";
-    tag = "v${version}";
-    hash = "sha256-Oe+9Ur5O2GSRY7qB8oja7quJqEX/0yXKh4R5+N4kv7Q=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [
-    aocd-example-parser
-    beautifulsoup4
-    pebble
-    python-dateutil
-    requests
-    rich # for example parser aoce. must either be here or checkInputs
-    termcolor
-    tzlocal
-  ];
-
-  nativeCheckInputs = [
-    numpy
-    pook
-    pytest-freezegun
-    pytest-mock
-    pytest-raisin
-    pytest-socket
-    pytestCheckHook
-    pytest-cov-stub
-    requests-mock
-  ];
-
-  enabledTestPaths = [
-    "tests/"
-  ];
-
-  pythonImportsCheck = [ "aocd" ];
-
-  meta = {
-    description = "Get your Advent of Code data with a single import statement";
-    homepage = "https://github.com/wimglenn/advent-of-code-data";
-    changelog = "https://github.com/wimglenn/advent-of-code-data/releases/tag/${src.tag}";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ aadibajpai ];
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c8c01ff0d16a..4e68b19ffe42 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -273,8 +273,6 @@ with pkgs;
 
   # addDriverRunpath is the preferred package name, as this enables
   # many more scenarios than just opengl now.
-  aocd = with python3Packages; toPythonApplication aocd;
-
   cve = with python3Packages; toPythonApplication cvelib;
 
   bloodhound-py = with python3Packages; toPythonApplication bloodhound-py;
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c13dc795c296..d4a2127430e3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -838,7 +838,7 @@ self: super: with self; {
 
   anywidget = callPackage ../development/python-modules/anywidget { };
 
-  aocd = callPackage ../development/python-modules/aocd { };
+  aocd = callPackage ../by-name/ao/aocd/unwrapped.nix { };
 
   aocd-example-parser = callPackage ../development/python-modules/aocd-example-parser { };
 
