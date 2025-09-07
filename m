From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python313Packages.llama-index-readers-docling: init at 0.4.0
Date: Sun, 07 Sep 2025 19:38:12 +0000
Message-ID: <441022.patch.838e1e480df9@nixpkgs.nixlore.dev>
In-Reply-To: <441022@nixpkgs.nixlore.dev>
References: <441022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441022/commits/838e1e480df95a33dee952cdb24fec385a0d3885
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Llama-index readers docling integration

https://pypi.org/project/llama-index-readers-docling/
---
 .../llama-index-readers-docling/default.nix   | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/llama-index-readers-docling/default.nix

diff --git a/pkgs/development/python-modules/llama-index-readers-docling/default.nix b/pkgs/development/python-modules/llama-index-readers-docling/default.nix
new file mode 100644
index 000000000000..fdad8918d170
--- /dev/null
+++ b/pkgs/development/python-modules/llama-index-readers-docling/default.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildPythonPackage,
+  docling-core,
+  docling,
+  fetchPypi,
+  hatchling,
+  llama-index-core,
+  numpy,
+}:
+
+buildPythonPackage rec {
+  pname = "llama-index-readers-docling";
+  version = "0.4.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "llama_index_readers_docling";
+    inherit version;
+    hash = "sha256-b9UxJWlh/KnfTIOcKe9jiWCD1VknqeJH2hQjrDNmsOg=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    docling
+    docling-core
+    llama-index-core
+    numpy
+  ];
+
+  pythonImportsCheck = [ "llama_index.readers.docling" ];
+
+  # Module has no tests
+  doCheck = false;
+
+  meta = {
+    description = "Llama-index readers docling integration";
+    homepage = "https://pypi.org/project/llama-index-readers-docling/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index caa21d3c86c4..3fa5006a6825 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8556,6 +8556,10 @@ self: super: with self; {
     callPackage ../development/python-modules/llama-index-readers-database
       { };
 
+  llama-index-readers-docling =
+    callPackage ../development/python-modules/llama-index-readers-docling
+      { };
+
   llama-index-readers-file = callPackage ../development/python-modules/llama-index-readers-file { };
 
   llama-index-readers-json = callPackage ../development/python-modules/llama-index-readers-json { };
