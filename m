From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.textnets: fix build; cleanup
Date: Mon, 19 Oct 2026 15:47:24 +0000
Message-ID: <576032.patch.bef80ba5a9ba@nixpkgs.nixlore.dev>
In-Reply-To: <576032@nixpkgs.nixlore.dev>
References: <576032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576032/commits/bef80ba5a9ba5aa29dfe75a5910fca6ebc27cbd3
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../python-modules/textnets/default.nix       | 50 ++++++++++++-------
 1 file changed, 31 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/python-modules/textnets/default.nix b/pkgs/development/python-modules/textnets/default.nix
index 65e5d7e3dea4..8cb3723d372f 100644
--- a/pkgs/development/python-modules/textnets/default.nix
+++ b/pkgs/development/python-modules/textnets/default.nix
@@ -27,18 +27,33 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "textnets";
   version = "0.10.5";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "jboynyc";
     repo = "textnets";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-0KBKpA4nnHxem65tZTtZcXl/EVS1ifWOXGT7a/750Gk=";
   };
 
+  # tqdm 4.70.0 regression: thread_map fails on iterables without a length hint
+  # https://github.com/tqdm/tqdm/issues/1828 (fixed in tqdm 4.70.1)
+  postPatch = ''
+    substituteInPlace textnets/corpus.py \
+      --replace-fail \
+        "thread_map(nlp_ufunc, doc_chunks," \
+        "thread_map(nlp_ufunc, list(doc_chunks),"
+
+    substituteInPlace textnets/network.py \
+      --replace-fail \
+        "thread_map(sig_ufunc, edge_chunks," \
+        "thread_map(sig_ufunc, list(edge_chunks),"
+  '';
+
   build-system = [
     cython
     pdm-backend
@@ -46,10 +61,9 @@ buildPythonPackage rec {
   ];
 
   pythonRelaxDeps = [
-    "toolz"
     "pandas"
+    "toolz"
   ];
-
   dependencies = [
     igraph
     leidenalg
@@ -64,30 +78,28 @@ buildPythonPackage rec {
     wasabi
   ];
 
+  pythonImportsCheck = [ "textnets" ];
+
   nativeCheckInputs = [
     en_core_web_sm
     pytestCheckHook
   ];
 
-  disabledTests = [
-    # https://github.com/jboynyc/textnets/issues/66
-    "test_textnet_save_and_load"
-  ];
-
-  pythonImportsCheck = [ "textnets" ];
-
-  # Enable the package to find the cythonized .so files during testing. See #255262
-  # Set MPLBACKEND=agg for headless matplotlib on darwin. See #350784
-  preCheck = ''
-    rm -r textnets
-    export MPLBACKEND=agg
-  '';
+  preCheck =
+    # Enable the package to find the cythonized .so files during testing. See #255262
+    ''
+      rm -r textnets
+    ''
+    # Set MPLBACKEND=agg for headless matplotlib on darwin. See #350784
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      export MPLBACKEND=agg
+    '';
 
   meta = {
     description = "Text analysis with networks";
     homepage = "https://textnets.readthedocs.io";
-    changelog = "https://github.com/jboynyc/textnets/blob/v${version}/HISTORY.rst";
+    changelog = "https://github.com/jboynyc/textnets/blob/${finalAttrs.src.tag}/HISTORY.rst";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ jboy ];
   };
-}
+})
