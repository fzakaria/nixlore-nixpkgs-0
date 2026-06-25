From: "LodWKobku" <lodwkobku@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/13] python3Packages.llama-index-retrievers-bm25: init at 0.7.1
Date: Thu, 25 Jun 2026 11:24:35 +0000
Message-ID: <535249.patch.5360af04fed3@nixpkgs.nixlore.dev>
In-Reply-To: <535249@nixpkgs.nixlore.dev>
References: <535249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535249/commits/5360af04fed320a4f01e2033f936d208faa8939c
X-GitHub-Login: LodWKobku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../llama-index-retrievers-bm25/default.nix   | 51 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/python-modules/llama-index-retrievers-bm25/default.nix

diff --git a/pkgs/development/python-modules/llama-index-retrievers-bm25/default.nix b/pkgs/development/python-modules/llama-index-retrievers-bm25/default.nix
new file mode 100644
index 000000000000..0fbc96f7a899
--- /dev/null
+++ b/pkgs/development/python-modules/llama-index-retrievers-bm25/default.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  nix-update-script,
+  # Build system
+  hatchling,
+  # Dependencies
+  bm25s,
+  llama-index-core,
+  pystemmer,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "llama-index-retrievers-bm25";
+  version = "0.7.1";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchPypi {
+    pname = "llama_index_retrievers_bm25";
+    inherit (finalAttrs) version;
+    hash = "sha256-Zb/5XFwTVIVDlCCUBtLTQv9eYpg/8oGP0rhdW+1wvtA=";
+  };
+
+  build-system = [
+    hatchling
+  ];
+
+  dependencies = [
+    bm25s
+    llama-index-core
+    pystemmer
+  ];
+  pythonRelaxDeps = [
+    "pystemmer"
+  ];
+
+  pythonImportsCheck = [
+    "llama_index.retrievers.bm25"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Llama-index retrievers bm25 integration";
+    homepage = "https://pypi.org/project/llama-index-retrievers-bm25";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ LodWKobku ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 80263ceaccea..27cc916dbd8f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10162,6 +10162,10 @@ self: super: with self; {
     callPackage ../development/python-modules/llama-index-readers-weather
       { };
 
+  llama-index-retrievers-bm25 =
+    callPackage ../development/python-modules/llama-index-retrievers-bm25
+      { };
+
   llama-index-vector-stores-chroma =
     callPackage ../development/python-modules/llama-index-vector-stores-chroma
       { };
