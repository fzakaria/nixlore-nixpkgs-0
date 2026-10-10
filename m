From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] {python3Packages.,}aocd: rename to advent-of-code-data
Date: Sat, 10 Oct 2026 13:51:00 +0000
Message-ID: <572496.patch.6ac8f48ad31d@nixpkgs.nixlore.dev>
In-Reply-To: <572496@nixpkgs.nixlore.dev>
References: <572496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572496/commits/6ac8f48ad31da57c1dde597f71002466acbc9e35
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pname` should match the library's name on PyPI. The incorrect `pname`
currently causes the build of `python3{13,14}Packages.aocd` to fail via
`pythonMetadataCheckPhase`.

Hydra: https://hydra.nixos.org/build/347232478

Useful links:

https://github.com/wimglenn/advent-of-code-data
https://pypi.org/project/aocd/
https://pypi.org/project/advent-of-code-data/
---
 .../advent-of-code-data/default.nix           | 82 +++++++++++++++++++
 .../python-modules/aocd/default.nix           | 82 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  2 +-
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  4 +-
 6 files changed, 87 insertions(+), 85 deletions(-)
 create mode 100644 pkgs/development/python-modules/advent-of-code-data/default.nix
 delete mode 100644 pkgs/development/python-modules/aocd/default.nix

diff --git a/pkgs/development/python-modules/advent-of-code-data/default.nix b/pkgs/development/python-modules/advent-of-code-data/default.nix
new file mode 100644
index 000000000000..ae25e39beaa7
--- /dev/null
+++ b/pkgs/development/python-modules/advent-of-code-data/default.nix
@@ -0,0 +1,82 @@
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
+  pythonAtLeast,
+  requests,
+  requests-mock,
+  rich,
+  setuptools,
+  termcolor,
+  tzlocal,
+}:
+
+buildPythonPackage rec {
+  pname = "advent-of-code-data";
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
+  disabledTests = lib.optionals (pythonAtLeast "3.14") [
+    # argparse prog detection changed in 3.14
+    "test_main_user_ambiguous"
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
index bb1b1a0c4281..000000000000
--- a/pkgs/development/python-modules/aocd/default.nix
+++ /dev/null
@@ -1,82 +0,0 @@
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
-  pythonAtLeast,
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
-  disabledTests = lib.optionals (pythonAtLeast "3.14") [
-    # argparse prog detection changed in 3.14
-    "test_main_user_ambiguous"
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
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index f00fe51c3537..db354dd1c9b4 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -326,6 +326,7 @@ mapAliases {
   antigravity-fhsWithPackages = warnAlias "'antigravity-fhsWithPackages' has been renamed to 'antigravity-ide-fhsWithPackages'" antigravity-ide-fhsWithPackages; # Added 2026-05-20
   antlr4_8 = throw "antlr4_8 has been removed. Consider using a more recent version of antlr4"; # Added 2025-10-20
   ao = throw "'ao' has been renamed to/replaced by 'libfive'"; # Converted to throw 2025-10-27
+  aocd = throw "'aocd' has been renamed to 'advent-of-code-data'"; # Added 2026-10-10
   apacheAnt = throw "'apacheAnt' has been renamed to/replaced by 'ant'"; # Converted to throw 2025-10-27
   apacheKafka_3_7 = throw "apacheKafka_2_8 through _4_0 have been removed from nixpkgs as outdated"; # Added 2025-09-27
   apacheKafka_3_8 = throw "apacheKafka_2_8 through _4_0 have been removed from nixpkgs as outdated"; # Added 2025-09-27
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 68f34679fd32..6f5bb47463c1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -292,7 +292,7 @@ with pkgs;
 
   # addDriverRunpath is the preferred package name, as this enables
   # many more scenarios than just opengl now.
-  aocd = with python3Packages; toPythonApplication aocd;
+  advent-of-code-data = with python3Packages; toPythonApplication advent-of-code-data;
 
   cve = with python3Packages; toPythonApplication cvelib;
 
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 3feb7a3a921b..963bdbf5f76b 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -94,6 +94,7 @@ mapAliases {
   ansible-vault-rw = ansible-vault; # Added 2026-07-10
   ansiconv = throw "ansiconv has been removed because it was archived upstream"; # Added 2026-01-14
   ansiwrap = throw "ansiwrap has been removed because it has been marked as broken since at least November 2024."; # Added 2025-10-03
+  aocd = throw "'aocd' has been renamed to 'advent-of-code-data'"; # Added 2026-10-10
   apkit = throw "apkit was removed because it is unmaintained upstream and different from apkit on PyPI"; # added 2025-09-13
   APScheduler = throw "'APScheduler' has been renamed to/replaced by 'apscheduler'"; # Converted to throw 2025-10-29
   argon2_cffi = throw "'argon2_cffi' has been renamed to/replaced by 'argon2-cffi'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 28d7799a34ce..da58c5566230 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -120,6 +120,8 @@ self: super: with self; {
 
   advantage-air = callPackage ../development/python-modules/advantage-air { };
 
+  advent-of-code-data = callPackage ../development/python-modules/advent-of-code-data { };
+
   aeidon = callPackage ../development/python-modules/aeidon { };
 
   aemet-opendata = callPackage ../development/python-modules/aemet-opendata { };
@@ -1193,8 +1195,6 @@ self: super: with self; {
 
   anywidget = callPackage ../development/python-modules/anywidget { };
 
-  aocd = callPackage ../development/python-modules/aocd { };
-
   aocd-example-parser = callPackage ../development/python-modules/aocd-example-parser { };
 
   aodhclient = callPackage ../development/python-modules/aodhclient { };
