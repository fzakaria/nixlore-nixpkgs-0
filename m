From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/16] python3Packages.sphinx-hoverxref: drop
Date: Sun, 18 Jan 2026 01:18:06 +0000
Message-ID: <481193.patch.3bed28b3c8ec@nixpkgs.nixlore.dev>
In-Reply-To: <481193@nixpkgs.nixlore.dev>
References: <481193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481193/commits/3bed28b3c8ecd220fc4456387b0b0c272a7f84da
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Deprecated leaf package, that now fails to build.
---
 .../sphinx-hoverxref/default.nix              | 79 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 81 deletions(-)
 delete mode 100644 pkgs/development/python-modules/sphinx-hoverxref/default.nix

diff --git a/pkgs/development/python-modules/sphinx-hoverxref/default.nix b/pkgs/development/python-modules/sphinx-hoverxref/default.nix
deleted file mode 100644
index a476099165d4..000000000000
--- a/pkgs/development/python-modules/sphinx-hoverxref/default.nix
+++ /dev/null
@@ -1,79 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  flit-core,
-  # documentation build dependencies
-  sphinxHook,
-  sphinx-notfound-page,
-  sphinx-prompt,
-  sphinx-rtd-theme,
-  sphinx-tabs,
-  sphinx-version-warning,
-  sphinx-autoapi,
-  sphinxcontrib-bibtex,
-  sphinxemoji,
-  # runtime dependencies
-  sphinx,
-  sphinxcontrib-jquery,
-}:
-
-buildPythonPackage rec {
-  pname = "sphinx-hoverxref";
-  version = "1.5.0";
-  pyproject = true;
-
-  outputs = [
-    "out"
-    "doc"
-  ];
-
-  src = fetchFromGitHub {
-    owner = "readthedocs";
-    repo = "sphinx-hoverxref";
-    rev = version;
-    hash = "sha256-JHNJGUkO/HXnnnROYBd1pAcoAEYo6b7eK4tyC+ujc+A=";
-  };
-
-  postPatch = ''
-    substituteInPlace docs/conf.py --replace-fail "sphinx-prompt" "sphinx_prompt"
-  '';
-
-  build-system = [
-    flit-core
-  ];
-
-  nativeBuildInputs = [
-    sphinxHook
-    sphinx-autoapi
-    sphinx-rtd-theme
-    sphinx-tabs
-    sphinx-prompt
-    sphinx-version-warning
-    sphinx-notfound-page
-    sphinxcontrib-bibtex
-    sphinxemoji
-  ];
-
-  dependencies = [
-    sphinx
-    sphinxcontrib-jquery
-  ];
-
-  pythonImportsCheck = [ "hoverxref" ];
-
-  meta = {
-    description = "Sphinx extension for creating tooltips on the cross references of the documentation";
-    longDescription = ''
-      sphinx-hoverxref is a Sphinx extension to show a floating window
-      (tooltips or modal dialogues) on the cross references of the
-      documentation embedding the content of the linked section on them.
-
-      With sphinx-hoverxref, you don’t need to click a link to see what’s
-      in there.
-    '';
-    homepage = "https://github.com/readthedocs/sphinx-hoverxref";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ kaction ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 4daab36e2a2c..e578e7c3dddc 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -470,6 +470,7 @@ mapAliases {
   spark_parser = throw "'spark_parser' has been renamed to/replaced by 'spark-parser'"; # Converted to throw 2025-10-29
   SPARQLWrapper = throw "'SPARQLWrapper' has been renamed to/replaced by 'sparqlwrapper'"; # Converted to throw 2025-10-29
   sparsezoo = throw "sparsezoo has been removed since it is abandonned"; # added 2025-09-01
+  sphinx-hoverxref = throw "'sphinx-hoverxref' has been deprecated upstream. It's functionality was merged into the readthedocs.org admin panel."; # Added 2026-01-18"
   sphinx-jquery = throw "'sphinx-jquery' has been renamed to/replaced by 'sphinxcontrib-jquery'"; # Converted to throw 2025-10-29
   sphinx_rtd_theme = throw "'sphinx_rtd_theme' has been renamed to/replaced by 'sphinx-rtd-theme'"; # Converted to throw 2025-10-29
   sphinxcontrib-autoapi = throw "'sphinxcontrib-autoapi' has been renamed to/replaced by 'sphinx-autoapi'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 869959e2b59c..89b7757711ce 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17799,8 +17799,6 @@ self: super: with self; {
 
   sphinx-fortran = callPackage ../development/python-modules/sphinx-fortran { };
 
-  sphinx-hoverxref = callPackage ../development/python-modules/sphinx-hoverxref { };
-
   sphinx-inline-tabs = callPackage ../development/python-modules/sphinx-inline-tabs { };
 
   sphinx-intl = callPackage ../development/python-modules/sphinx-intl { };
