From: =?utf-8?q?Cl=C3=A9ment?= <git@drawbu.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.duckduckgo-search: rename to python3Packages.duckduckgo-search_8
Date: Mon, 04 Aug 2025 08:21:27 +0000
Message-ID: <430857.patch.c66e6386bf60@nixpkgs.nixlore.dev>
In-Reply-To: <430857@nixpkgs.nixlore.dev>
References: <430857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430857/commits/c66e6386bf60af8639917d75e846cba1f5245098
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2511.section.md          |  4 ++
 .../duckduckgo-search/default.nix             | 43 -------------------
 .../duckduckgo-search_8/default.nix           | 43 +++++++++++++++++++
 .../python-modules/smolagents/default.nix     |  4 +-
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 +-
 6 files changed, 51 insertions(+), 46 deletions(-)
 delete mode 100644 pkgs/development/python-modules/duckduckgo-search/default.nix
 create mode 100644 pkgs/development/python-modules/duckduckgo-search_8/default.nix

diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
index 332ae0b71aa1..dd3a3c222feb 100644
--- a/doc/release-notes/rl-2511.section.md
+++ b/doc/release-notes/rl-2511.section.md
@@ -68,6 +68,10 @@
 
 - [private-gpt](https://github.com/zylon-ai/private-gpt) service has been removed by lack of maintenance upstream.
 
+- `duckduckgo-search` has been updated to v9+ and therefore has be renamed to `ddgs`.
+  If you'd like to keep using v8, the package has been renamed `duckduckgo-search_8`.
+  See [release note for v9.0.0](https://github.com/deedy5/ddgs/releases/tag/v9.0.0)
+
 ## Other Notable Changes {#sec-nixpkgs-release-25.11-notable-changes}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/pkgs/development/python-modules/duckduckgo-search/default.nix b/pkgs/development/python-modules/duckduckgo-search/default.nix
deleted file mode 100644
index 644f6dc45646..000000000000
--- a/pkgs/development/python-modules/duckduckgo-search/default.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  setuptools,
-  click,
-  primp,
-  lxml,
-}:
-
-buildPythonPackage rec {
-  pname = "duckduckgo-search";
-  version = "8.1.1";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "deedy5";
-    repo = "ddgs";
-    tag = "v${version}";
-    hash = "sha256-ikNGBkDRyhX8yO/7DYMh1w4q3LCN7A7jsuqFsNQGsy4=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [
-    click
-    primp
-    lxml
-  ];
-
-  doCheck = false; # tests require network access
-
-  pythonImportsCheck = [ "duckduckgo_search" ];
-
-  meta = {
-    description = "Python CLI and library for searching for words, documents, images, videos, news, maps and text translation using the DuckDuckGo.com search engine";
-    mainProgram = "ddgs";
-    homepage = "https://github.com/deedy5/ddgs";
-    changelog = "https://github.com/deedy5/ddgs/releases/tag/${src.tag}";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ drawbu ];
-  };
-}
diff --git a/pkgs/development/python-modules/duckduckgo-search_8/default.nix b/pkgs/development/python-modules/duckduckgo-search_8/default.nix
new file mode 100644
index 000000000000..1f5c8a5f3103
--- /dev/null
+++ b/pkgs/development/python-modules/duckduckgo-search_8/default.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  click,
+  primp,
+  lxml,
+}:
+
+buildPythonPackage rec {
+  pname = "duckduckgo-search_8";
+  version = "8.1.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "deedy5";
+    repo = "ddgs";
+    tag = "v${version}";
+    hash = "sha256-ikNGBkDRyhX8yO/7DYMh1w4q3LCN7A7jsuqFsNQGsy4=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    click
+    primp
+    lxml
+  ];
+
+  doCheck = false; # tests require network access
+
+  pythonImportsCheck = [ "duckduckgo_search" ];
+
+  meta = {
+    description = "Python CLI and library for searching for words, documents, images, videos, news, maps and text translation using the DuckDuckGo.com search engine";
+    mainProgram = "ddgs";
+    homepage = "https://github.com/deedy5/ddgs";
+    changelog = "https://github.com/deedy5/ddgs/releases/tag/${src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ drawbu ];
+  };
+}
diff --git a/pkgs/development/python-modules/smolagents/default.nix b/pkgs/development/python-modules/smolagents/default.nix
index ad177f998e12..6168d38a2c4e 100644
--- a/pkgs/development/python-modules/smolagents/default.nix
+++ b/pkgs/development/python-modules/smolagents/default.nix
@@ -33,7 +33,7 @@
   # openai
   openai,
   # toolkit
-  duckduckgo-search,
+  duckduckgo-search_8,
   markdownify,
   # torch
   numpy,
@@ -108,7 +108,7 @@ buildPythonPackage rec {
     #   opentelemetry-sdk
     # ];
     toolkit = [
-      duckduckgo-search
+      duckduckgo-search_8
       markdownify
     ];
     torch = [
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 307b307774ff..556fdadaab81 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -229,6 +229,7 @@ mapAliases ({
   doctest-ignore-unicode = throw "doctest-ignore-unicode has been removed since it has been unmaintained for 11 years"; # added 2024-05-20
   dogpile_cache = dogpile-cache; # added 2021-10-28
   dogpile-core = throw "dogpile-core is no longer maintained, use dogpile-cache instead"; # added 2021-11-20
+  duckduckgo-search = throw "duckduckgo-search was rename to ddgs, use ddgs or duckduckgo-search_8 instead"; # added 2025-08-04
   dugong = throw "dugong is unmaintained since 2022 and has therefore been removed"; # added 2024-12-12
   eebrightbox = throw "eebrightbox is unmaintained upstream and has therefore been removed"; # added 2022-02-03
   EasyProcess = easyprocess; # added 2023-02-19
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 44053e4db9bb..c14fdd80d211 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4388,7 +4388,7 @@ self: super: with self; {
 
   duckdb-engine = callPackage ../development/python-modules/duckdb-engine { };
 
-  duckduckgo-search = callPackage ../development/python-modules/duckduckgo-search { };
+  duckduckgo-search_8 = callPackage ../development/python-modules/duckduckgo-search_8 { };
 
   duct-py = callPackage ../development/python-modules/duct-py { };
 
