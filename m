From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] codechecker: Split base components out into unwrapped package
Date: Tue, 14 Jul 2026 21:42:53 +0000
Message-ID: <541962.patch.e79d029defb1@nixpkgs.nixlore.dev>
In-Reply-To: <541962@nixpkgs.nixlore.dev>
References: <541962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541962/commits/e79d029defb1bbd698bd8637c6dbf51fe0f030e1
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In order to avoid rebuilds on the actual CodeChecker software, split it
up into an unwrapped and wrapped package, while the wrapped one serves
as a layer on top of the unwrapped one pulling in the desired compiler
backends.

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 .../co/codechecker-unwrapped/package.nix      | 70 +++++++++++++
 pkgs/by-name/co/codechecker/package.nix       | 97 +++++--------------
 2 files changed, 95 insertions(+), 72 deletions(-)
 create mode 100644 pkgs/by-name/co/codechecker-unwrapped/package.nix

diff --git a/pkgs/by-name/co/codechecker-unwrapped/package.nix b/pkgs/by-name/co/codechecker-unwrapped/package.nix
new file mode 100644
index 000000000000..c3035619cd26
--- /dev/null
+++ b/pkgs/by-name/co/codechecker-unwrapped/package.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  fetchPypi,
+  python313Packages,
+}:
+
+# Starting the codechecker server currently breaks with Python 3.14
+# https://github.com/Ericsson/codechecker/issues/4773
+python313Packages.buildPythonApplication (finalAttrs: {
+  pname = "codechecker-unwrapped";
+  version = "6.29.1";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) version;
+    pname = "codechecker";
+    hash = "sha256-0D8eO+UumjZXh/t00IUcBLtUUwXJINbFaUG+svkOScQ=";
+  };
+
+  build-system = with python313Packages; [
+    setuptools
+    types-setuptools
+  ];
+
+  dependencies = with python313Packages; [
+    alembic
+    argcomplete
+    authlib
+    distutils # required in python312 to call subcommands (see https://github.com/Ericsson/codechecker/issues/4350)
+    lxml
+    multiprocess
+    portalocker
+    psutil
+    semver
+    sqlalchemy
+    thrift
+    gitpython
+    pyyaml
+    requests
+    types-pyyaml
+    sarif-tools
+    types-psutil
+    types-lxml
+    prettytable
+  ];
+
+  pythonRelaxDeps = true;
+  nativeBuildInputs = with python313Packages; [
+    pythonRelaxDepsHook
+  ];
+
+  meta = {
+    homepage = "https://github.com/Ericsson/codechecker";
+    changelog = "https://github.com/Ericsson/codechecker/releases/tag/v${finalAttrs.version}";
+    description = "Analyzer tooling, defect database and viewer extension for the Clang Static Analyzer and Clang Tidy";
+    license = with lib.licenses; [
+      asl20
+      llvm-exception
+    ];
+    maintainers = with lib.maintainers; [
+      zebreus
+      felixsinger
+      kacper-uminski
+    ];
+    mainProgram = "CodeChecker";
+    platforms = lib.platforms.darwin ++ lib.platforms.linux;
+  };
+})
diff --git a/pkgs/by-name/co/codechecker/package.nix b/pkgs/by-name/co/codechecker/package.nix
index e5f95d7398f5..ee36c30ef5a0 100644
--- a/pkgs/by-name/co/codechecker/package.nix
+++ b/pkgs/by-name/co/codechecker/package.nix
@@ -1,93 +1,46 @@
 {
-  lib,
-  fetchpatch,
-  fetchPypi,
-  makeWrapper,
-  python313Packages,
-  libclang,
   clang-tools,
+  codechecker-unwrapped,
   cppcheck,
   gcc,
   infer,
+  lib,
+  libclang,
+  makeWrapper,
+  symlinkJoin,
   withClang ? false,
   withClangTools ? false,
   withCppcheck ? false,
   withGcc ? false,
   withInfer ? false,
 }:
-# Starting the codechecker server currently breaks with Python 3.14
-# https://github.com/Ericsson/codechecker/issues/4773
-python313Packages.buildPythonApplication (finalAttrs: {
-  pname = "codechecker";
-  version = "6.29.1";
-  pyproject = true;
 
-  __structuredAttrs = true;
+symlinkJoin {
+  pname = "codechecker";
 
-  src = fetchPypi {
-    inherit (finalAttrs) pname version;
-    hash = "sha256-0D8eO+UumjZXh/t00IUcBLtUUwXJINbFaUG+svkOScQ=";
-  };
+  inherit (codechecker-unwrapped) version meta;
 
-  build-system = with python313Packages; [
-    setuptools
-    types-setuptools
-  ];
+  strictDeps = true;
+  __structuredAttrs = true;
 
-  dependencies = with python313Packages; [
-    alembic
-    argcomplete
-    authlib
-    distutils # required in python312 to call subcommands (see https://github.com/Ericsson/codechecker/issues/4350)
-    lxml
-    multiprocess
-    portalocker
-    psutil
-    semver
-    sqlalchemy
-    thrift
-    gitpython
-    pyyaml
-    requests
-    types-pyyaml
-    sarif-tools
-    types-psutil
-    types-lxml
-    prettytable
+  paths = [
+    codechecker-unwrapped
   ];
 
-  pythonRelaxDeps = true;
-  nativeBuildInputs = with python313Packages; [
+  nativeBuildInputs = [
     makeWrapper
-    pythonRelaxDepsHook
   ];
 
-  postInstall = ''
-    wrapProgram "$out/bin/CodeChecker" --prefix PATH : ${
-      lib.makeBinPath (
-        lib.optional withClang libclang
-        ++ lib.optional withClangTools clang-tools
-        ++ lib.optional withCppcheck cppcheck
-        ++ lib.optional withGcc gcc
-        ++ lib.optional withInfer infer
-      )
-    }
+  postBuild = ''
+    wrapProgram "$out/bin/CodeChecker" \
+      --prefix PATH : ${
+        lib.makeBinPath (
+          lib.optional withClang libclang
+          ++ lib.optional withClangTools clang-tools
+          ++ lib.optional withCppcheck cppcheck
+          ++ lib.optional withGcc gcc
+          ++ lib.optional withInfer infer
+        )
+      }
   '';
-
-  meta = {
-    homepage = "https://github.com/Ericsson/codechecker";
-    changelog = "https://github.com/Ericsson/codechecker/releases/tag/v${finalAttrs.version}";
-    description = "Analyzer tooling, defect database and viewer extension for the Clang Static Analyzer and Clang Tidy";
-    license = with lib.licenses; [
-      asl20
-      llvm-exception
-    ];
-    maintainers = with lib.maintainers; [
-      zebreus
-      felixsinger
-      kacper-uminski
-    ];
-    mainProgram = "CodeChecker";
-    platforms = lib.platforms.darwin ++ lib.platforms.linux;
-  };
-})
+}
