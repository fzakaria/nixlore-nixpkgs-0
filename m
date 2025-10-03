From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.jupytext: 1.17.2 -> 1.17.3
Date: Fri, 03 Oct 2025 23:39:25 +0000
Message-ID: <448379.patch.6094a17dc209@nixpkgs.nixlore.dev>
In-Reply-To: <448379@nixpkgs.nixlore.dev>
References: <448379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448379/commits/6094a17dc20922246e2906d60a959ce690b30de7
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mwouts/jupytext/compare/v1.17.2...v1.17.3

Changelog: https://github.com/mwouts/jupytext/blob/v1.17.3/CHANGELOG.md

Co-authored-by: Kirill Radzikhovskyy <kirillrdy@gmail.com>
---
 .../python-modules/jupytext/default.nix       | 22 ++++---
 ...x-yarn-lock-typescript-offline-cache.patch | 58 +++++++++++++++++++
 .../jupytext/fix-yarn-lock-typescript.patch   | 58 +++++++++++++++++++
 3 files changed, 131 insertions(+), 7 deletions(-)
 create mode 100644 pkgs/development/python-modules/jupytext/fix-yarn-lock-typescript-offline-cache.patch
 create mode 100644 pkgs/development/python-modules/jupytext/fix-yarn-lock-typescript.patch

diff --git a/pkgs/development/python-modules/jupytext/default.nix b/pkgs/development/python-modules/jupytext/default.nix
index ccefc9fe2f70..3789ffb1311b 100644
--- a/pkgs/development/python-modules/jupytext/default.nix
+++ b/pkgs/development/python-modules/jupytext/default.nix
@@ -21,26 +21,32 @@
   tomli,
 
   # tests
+  addBinToPathHook,
   jupyter-client,
   notebook,
   pytest-asyncio,
   pytest-xdist,
   pytestCheckHook,
   versionCheckHook,
+  writableTmpDirAsHomeHook,
 }:
 
 buildPythonPackage rec {
   pname = "jupytext";
-  version = "1.17.2";
+  version = "1.17.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mwouts";
     repo = "jupytext";
     tag = "v${version}";
-    hash = "sha256-xMmtppXect+PRlEp2g0kJurALVvcfza+FBbZbK2SbHc=";
+    hash = "sha256-qxQU3b+u9sQD0mtvZz6fw0jYmdfQmwtKaGxUc/qOcTE=";
   };
 
+  patches = [
+    ./fix-yarn-lock-typescript.patch
+  ];
+
   nativeBuildInputs = [
     nodejs
     yarn-berry_3.yarnBerryConfigHook
@@ -50,8 +56,11 @@ buildPythonPackage rec {
 
   offlineCache = yarn-berry_3.fetchYarnBerryDeps {
     inherit src missingHashes;
+    patches = [
+      ./fix-yarn-lock-typescript-offline-cache.patch
+    ];
     sourceRoot = "${src.name}/jupyterlab";
-    hash = "sha256-UOsQsvnPpwpiKilaS0Rs/j1YReDljpLbEWZaeoRVK9g=";
+    hash = "sha256-k2lQnlSmCghIkp6VwNmq5KpSHS5tEbnFnsM+xqo3Ebw=";
   };
 
   env.HATCH_BUILD_HOOKS_ENABLE = true;
@@ -80,20 +89,19 @@ buildPythonPackage rec {
   ++ lib.optionals (pythonOlder "3.11") [ tomli ];
 
   nativeCheckInputs = [
+    addBinToPathHook
     jupyter-client
     notebook
     pytest-asyncio
     pytest-xdist
     pytestCheckHook
     versionCheckHook
+    # Tests that use a Jupyter notebook require $HOME to be writable
+    writableTmpDirAsHomeHook
   ];
   versionCheckProgramArg = "--version";
 
   preCheck = ''
-    # Tests that use a Jupyter notebook require $HOME to be writable
-    export HOME=$(mktemp -d);
-    export PATH=$out/bin:$PATH;
-
     substituteInPlace tests/functional/contents_manager/test_async_and_sync_contents_manager_are_in_sync.py \
       --replace-fail "from black import FileMode, format_str" "" \
       --replace-fail "format_str(sync_code, mode=FileMode())" "sync_code"
diff --git a/pkgs/development/python-modules/jupytext/fix-yarn-lock-typescript-offline-cache.patch b/pkgs/development/python-modules/jupytext/fix-yarn-lock-typescript-offline-cache.patch
new file mode 100644
index 000000000000..290c8f1679c9
--- /dev/null
+++ b/pkgs/development/python-modules/jupytext/fix-yarn-lock-typescript-offline-cache.patch
@@ -0,0 +1,58 @@
+diff --git a/yarn.lock b/yarn.lock
+index eb08ec21..b8cd1e79 100644
+--- a/yarn.lock
++++ b/yarn.lock
+@@ -7137,7 +7137,7 @@ __metadata:
+     jupyterlab-rise: ^0.43.1
+     npm-run-all: ^4.1.5
+     rimraf: ^6.0.1
+-    typescript: ~5.8.2
++    typescript: ~5.9.2
+   languageName: unknown
+   linkType: soft
+ 
+@@ -10906,7 +10906,7 @@ __metadata:
+   languageName: node
+   linkType: hard
+ 
+-"typescript@npm:>=3 < 6, typescript@npm:~5.8.2":
++"typescript@npm:>=3 < 6":
+   version: 5.8.2
+   resolution: "typescript@npm:5.8.2"
+   bin:
+@@ -10916,7 +10916,17 @@ __metadata:
+   languageName: node
+   linkType: hard
+ 
+-"typescript@patch:typescript@>=3 < 6#~builtin<compat/typescript>, typescript@patch:typescript@~5.8.2#~builtin<compat/typescript>":
++"typescript@npm:~5.9.2":
++  version: 5.9.3
++  resolution: "typescript@npm:5.9.3"
++  bin:
++    tsc: bin/tsc
++    tsserver: bin/tsserver
++  checksum: 0d0ffb84f2cd072c3e164c79a2e5a1a1f4f168e84cb2882ff8967b92afe1def6c2a91f6838fb58b168428f9458c57a2ba06a6737711fdd87a256bbe83e9a217f
++  languageName: node
++  linkType: hard
++
++"typescript@patch:typescript@>=3 < 6#~builtin<compat/typescript>":
+   version: 5.8.2
+   resolution: "typescript@patch:typescript@npm%3A5.8.2#~builtin<compat/typescript>::version=5.8.2&hash=5786d5"
+   bin:
+@@ -10926,6 +10936,16 @@ __metadata:
+   languageName: node
+   linkType: hard
+ 
++"typescript@patch:typescript@~5.9.2#~builtin<compat/typescript>":
++  version: 5.9.3
++  resolution: "typescript@patch:typescript@npm%3A5.9.3#~builtin<compat/typescript>::version=5.9.3&hash=5786d5"
++  bin:
++    tsc: bin/tsc
++    tsserver: bin/tsserver
++  checksum: a5a6dc399d3761ded54192031f11d3ad5df8001c7febe3fbbc8098efcb552cdf8f2f402b3618c56dafcd04fef63dee005f4900f608e185404caedc46480539ed
++  languageName: node
++  linkType: hard
++
+ "typestyle@npm:^2.0.4":
+   version: 2.4.0
+   resolution: "typestyle@npm:2.4.0"
diff --git a/pkgs/development/python-modules/jupytext/fix-yarn-lock-typescript.patch b/pkgs/development/python-modules/jupytext/fix-yarn-lock-typescript.patch
new file mode 100644
index 000000000000..db83c083ec8b
--- /dev/null
+++ b/pkgs/development/python-modules/jupytext/fix-yarn-lock-typescript.patch
@@ -0,0 +1,58 @@
+diff --git a/jupyterlab/yarn.lock b/jupyterlab/yarn.lock
+index eb08ec21..b8cd1e79 100644
+--- a/jupyterlab/yarn.lock
++++ b/jupyterlab/yarn.lock
+@@ -7137,7 +7137,7 @@ __metadata:
+     jupyterlab-rise: ^0.43.1
+     npm-run-all: ^4.1.5
+     rimraf: ^6.0.1
+-    typescript: ~5.8.2
++    typescript: ~5.9.2
+   languageName: unknown
+   linkType: soft
+ 
+@@ -10906,7 +10906,7 @@ __metadata:
+   languageName: node
+   linkType: hard
+ 
+-"typescript@npm:>=3 < 6, typescript@npm:~5.8.2":
++"typescript@npm:>=3 < 6":
+   version: 5.8.2
+   resolution: "typescript@npm:5.8.2"
+   bin:
+@@ -10916,7 +10916,17 @@ __metadata:
+   languageName: node
+   linkType: hard
+ 
+-"typescript@patch:typescript@>=3 < 6#~builtin<compat/typescript>, typescript@patch:typescript@~5.8.2#~builtin<compat/typescript>":
++"typescript@npm:~5.9.2":
++  version: 5.9.3
++  resolution: "typescript@npm:5.9.3"
++  bin:
++    tsc: bin/tsc
++    tsserver: bin/tsserver
++  checksum: 0d0ffb84f2cd072c3e164c79a2e5a1a1f4f168e84cb2882ff8967b92afe1def6c2a91f6838fb58b168428f9458c57a2ba06a6737711fdd87a256bbe83e9a217f
++  languageName: node
++  linkType: hard
++
++"typescript@patch:typescript@>=3 < 6#~builtin<compat/typescript>":
+   version: 5.8.2
+   resolution: "typescript@patch:typescript@npm%3A5.8.2#~builtin<compat/typescript>::version=5.8.2&hash=5786d5"
+   bin:
+@@ -10926,6 +10936,16 @@ __metadata:
+   languageName: node
+   linkType: hard
+ 
++"typescript@patch:typescript@~5.9.2#~builtin<compat/typescript>":
++  version: 5.9.3
++  resolution: "typescript@patch:typescript@npm%3A5.9.3#~builtin<compat/typescript>::version=5.9.3&hash=5786d5"
++  bin:
++    tsc: bin/tsc
++    tsserver: bin/tsserver
++  checksum: a5a6dc399d3761ded54192031f11d3ad5df8001c7febe3fbbc8098efcb552cdf8f2f402b3618c56dafcd04fef63dee005f4900f608e185404caedc46480539ed
++  languageName: node
++  linkType: hard
++
+ "typestyle@npm:^2.0.4":
+   version: 2.4.0
+   resolution: "typestyle@npm:2.4.0"
