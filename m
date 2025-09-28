From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.zlib-ng: 0.5.1 -> 1.0.0
Date: Sun, 28 Sep 2025 19:35:41 +0000
Message-ID: <446977.patch.92a7bc42ea44@nixpkgs.nixlore.dev>
In-Reply-To: <446977@nixpkgs.nixlore.dev>
References: <446977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446977/commits/92a7bc42ea4475cdfd3d0509e8b3207adead2572
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pycompression/python-zlib-ng/blob/v1.0.0/CHANGELOG.rst
---
 .../python-modules/zlib-ng/default.nix           | 15 ++++-----------
 .../python-modules/zlib-ng/version.patch         | 16 ----------------
 2 files changed, 4 insertions(+), 27 deletions(-)
 delete mode 100644 pkgs/development/python-modules/zlib-ng/version.patch

diff --git a/pkgs/development/python-modules/zlib-ng/default.nix b/pkgs/development/python-modules/zlib-ng/default.nix
index 15380edc65fa..f17959460b61 100644
--- a/pkgs/development/python-modules/zlib-ng/default.nix
+++ b/pkgs/development/python-modules/zlib-ng/default.nix
@@ -2,12 +2,11 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  replaceVars,
 
   # build-system
   cmake,
   setuptools,
-  versioningit,
+  setuptools-scm,
 
   # native dependencies
   zlib-ng,
@@ -18,26 +17,20 @@
 
 buildPythonPackage rec {
   pname = "zlib-ng";
-  version = "0.5.1";
+  version = "1.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pycompression";
     repo = "python-zlib-ng";
     rev = "v${version}";
-    hash = "sha256-UsdZgpRI7h6GemT1+1g/cP/8uhLykZ//saH4JMwwlY4=";
+    hash = "sha256-t/PSby1LUTyp+7XXKZTWjRrPvAei1ZrGSGU2CIcAQBc=";
   };
 
-  patches = [
-    (replaceVars ./version.patch {
-      inherit version;
-    })
-  ];
-
   build-system = [
     cmake
     setuptools
-    versioningit
+    setuptools-scm
   ];
 
   dontUseCmakeConfigure = true;
diff --git a/pkgs/development/python-modules/zlib-ng/version.patch b/pkgs/development/python-modules/zlib-ng/version.patch
deleted file mode 100644
index e1f335525646..000000000000
--- a/pkgs/development/python-modules/zlib-ng/version.patch
+++ /dev/null
@@ -1,16 +0,0 @@
-diff --git a/pyproject.toml b/pyproject.toml
-index 28ae41d..05ad409 100644
---- a/pyproject.toml
-+++ b/pyproject.toml
-@@ -2,9 +2,8 @@
- requires = ["setuptools>=64", "versioningit>=1.1.0"]
- build-backend = "setuptools.build_meta"
- 
--[tool.versioningit.vcs]
--method="git"
--default-tag = "v0.0.0"
-+[tool.versioningit]
-+default-version = "@version@"
- 
- [tool.versioningit.write]
- file = "src/zlib_ng/_version.py"
