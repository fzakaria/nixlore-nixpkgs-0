From: "kilyanni" <github@nkilian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.llama-index-vector-stores-faiss: init at 0.6.0
Date: Wed, 06 May 2026 22:22:13 +0000
Message-ID: <517461.patch.47e59623ba64@nixpkgs.nixlore.dev>
In-Reply-To: <517461@nixpkgs.nixlore.dev>
References: <517461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517461/commits/47e59623ba64eb21a35bc3a0074da3c9d852ef6c
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../default.nix                               | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/llama-index-vector-stores-faiss/default.nix

diff --git a/pkgs/development/python-modules/llama-index-vector-stores-faiss/default.nix b/pkgs/development/python-modules/llama-index-vector-stores-faiss/default.nix
new file mode 100644
index 000000000000..fdc0a13cfab1
--- /dev/null
+++ b/pkgs/development/python-modules/llama-index-vector-stores-faiss/default.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildPythonPackage,
+  faiss,
+  fetchPypi,
+  hatchling,
+  llama-index-core,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "llama-index-vector-stores-faiss";
+  version = "0.6.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "llama_index_vector_stores_faiss";
+    inherit (finalAttrs) version;
+    hash = "sha256-AL/rbLdXHg6FZWbLTxDIm0FbYQjxUdmtSO6cMdpWP14=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    faiss
+    llama-index-core
+  ];
+
+  pythonImportsCheck = [ "llama_index.vector_stores.faiss" ];
+
+  meta = {
+    description = "LlamaIndex Vector Store Integration for Faiss";
+    homepage = "https://github.com/run-llama/llama_index/tree/main/llama-index-integrations/vector_stores/llama-index-vector-stores-faiss";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      fab
+      kilyanni
+    ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e8558e3a9521..00c28c4b354e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9163,6 +9163,10 @@ self: super: with self; {
     callPackage ../development/python-modules/llama-index-vector-stores-chroma
       { };
 
+  llama-index-vector-stores-faiss =
+    callPackage ../development/python-modules/llama-index-vector-stores-faiss
+      { };
+
   llama-index-vector-stores-google =
     callPackage ../development/python-modules/llama-index-vector-stores-google
       { };
