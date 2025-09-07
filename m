From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python313Packages.llama-index-vector-stores-milvus: init at 0.9.1
Date: Sun, 07 Sep 2025 19:38:13 +0000
Message-ID: <441022.patch.533ea25b0053@nixpkgs.nixlore.dev>
In-Reply-To: <441022@nixpkgs.nixlore.dev>
References: <441022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441022/commits/533ea25b0053990cc97e5a6be9df5af859717374
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Llama-index vector_stores milvus integration

https://pypi.org/project/llama-index-vector-stores-milvus/
---
 .../default.nix                               | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/llama-index-vector-stores-milvus/default.nix

diff --git a/pkgs/development/python-modules/llama-index-vector-stores-milvus/default.nix b/pkgs/development/python-modules/llama-index-vector-stores-milvus/default.nix
new file mode 100644
index 000000000000..e1b95f532a69
--- /dev/null
+++ b/pkgs/development/python-modules/llama-index-vector-stores-milvus/default.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  hatchling,
+  llama-index-core,
+  pymilvus,
+}:
+
+buildPythonPackage rec {
+  pname = "llama-index-vector-stores-milvus";
+  version = "0.9.1";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "llama_index_vector_stores_milvus";
+    inherit version;
+    hash = "sha256-8alWmT1CglPpvDqbav7AoahIOcabchsiUmrAbBeOyZI=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    llama-index-core
+    pymilvus
+  ];
+
+  pythonImportsCheck = [ "llama_index.vector_stores.milvus" ];
+
+  # Module has no tests
+  doCheck = false;
+
+  meta = {
+    description = "Llama-index vector_stores milvus integration";
+    homepage = "https://pypi.org/project/llama-index-vector-stores-milvus/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3fa5006a6825..2b865168d263 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8588,6 +8588,10 @@ self: super: with self; {
     callPackage ../development/python-modules/llama-index-vector-stores-google
       { };
 
+  llama-index-vector-stores-milvus =
+    callPackage ../development/python-modules/llama-index-vector-stores-milvus
+      { };
+
   llama-index-vector-stores-postgres =
     callPackage ../development/python-modules/llama-index-vector-stores-postgres
       { };
