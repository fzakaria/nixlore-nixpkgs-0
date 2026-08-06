From: "Leona Maroni" <lm@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.myst-docutils: drop
Date: Thu, 06 Aug 2026 09:52:55 +0000
Message-ID: <549827.patch.92627c0952d7@nixpkgs.nixlore.dev>
In-Reply-To: <549827@nixpkgs.nixlore.dev>
References: <549827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549827/commits/92627c0952d70c2290828164a434cc4afee4baa2
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

myst-docutils is currently identical to myst-parser in Nixpkgs, but broken.
It has almost no in-tree consumers, so let's just remove it.
---
 .../python-modules/myst-docutils/default.nix  | 75 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 77 deletions(-)
 delete mode 100644 pkgs/development/python-modules/myst-docutils/default.nix

diff --git a/pkgs/development/python-modules/myst-docutils/default.nix b/pkgs/development/python-modules/myst-docutils/default.nix
deleted file mode 100644
index 2cf526518173..000000000000
--- a/pkgs/development/python-modules/myst-docutils/default.nix
+++ /dev/null
@@ -1,75 +0,0 @@
-{
-  lib,
-  beautifulsoup4,
-  buildPythonPackage,
-  defusedxml,
-  docutils,
-  fetchFromGitHub,
-  flit-core,
-  jinja2,
-  markdown-it-py,
-  mdit-py-plugins,
-  pytest-param-files,
-  pytest-regressions,
-  pytestCheckHook,
-  pyyaml,
-  sphinx-pytest,
-  sphinx,
-  typing-extensions,
-}:
-
-buildPythonPackage rec {
-  pname = "myst-docutils";
-  version = "5.0.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "executablebooks";
-    repo = "MyST-Parser";
-    tag = "v${version}";
-    hash = "sha256-0lGejdGVVvZar3sPBbvThXzJML7PcR5+shyDHTTtVEY=";
-  };
-
-  build-system = [ flit-core ];
-
-  dependencies = [
-    docutils
-    jinja2
-    markdown-it-py
-    mdit-py-plugins
-    pyyaml
-    sphinx
-    typing-extensions
-  ];
-
-  nativeCheckInputs = [
-    beautifulsoup4
-    defusedxml
-    pytest-param-files
-    pytest-regressions
-    pytestCheckHook
-    sphinx-pytest
-  ];
-
-  pythonImportsCheck = [ "myst_parser" ];
-
-  disabledTests = [
-    # Tests require linkify
-    "test_cmdline"
-    "test_extended_syntaxes"
-    # sphinx compat
-    "test_sphinx_directives"
-  ];
-
-  disabledTestPaths = [
-    # Assertion errors
-    "tests/test_sphinx/"
-  ];
-
-  meta = {
-    description = "Extended commonmark compliant parser, with bridges to docutils/sphinx";
-    homepage = "https://github.com/executablebooks/MyST-Parser";
-    changelog = "https://github.com/executablebooks/MyST-Parser/blob/${src.tag}/CHANGELOG.md";
-    license = lib.licenses.mit;
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 27bdc7782dfa..9a7cc974478f 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -411,6 +411,7 @@ mapAliases {
   multi_key_dict = throw "'multi_key_dict' has been renamed to/replaced by 'multi-key-dict'"; # Converted to throw 2025-10-29
   mutag = throw "mutag has been removed because it is unmaintained since 2018"; # added 2025-05-25
   mysql-connector = mysql-connector-python; # added 2026-06-21
+  myst-docutils = warnAlias "'myst-docutils' has been removed as it was identical to 'myst-parser'" myst-parser;
   napari-npe2 = warnAlias "napari-npe2 has been renamed to 'npe2'" npe2; # added 2026-07-28
   net2grid = throw "'net2grid' has been renamed to/replaced by 'gridnet'"; # Converted to throw 2025-10-29
   ninja-python = throw "'ninja-python' has been renamed to/replaced by 'ninja'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 53e84a304532..9eff4cdaff7c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11476,8 +11476,6 @@ self: super: with self; {
 
   mysqlclient = callPackage ../development/python-modules/mysqlclient { };
 
-  myst-docutils = callPackage ../development/python-modules/myst-docutils { };
-
   myst-nb = callPackage ../development/python-modules/myst-nb { };
 
   myst-parser = callPackage ../development/python-modules/myst-parser { };
