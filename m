From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.trio-typing: init at 0.10.0
Date: Wed, 08 Oct 2025 22:59:11 +0000
Message-ID: <450103.patch.cb8aa61a2b60@nixpkgs.nixlore.dev>
In-Reply-To: <450103@nixpkgs.nixlore.dev>
References: <450103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450103/commits/cb8aa61a2b60574f091d5a703f0571fa14fa6391
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Type hints for Trio and related projects

https://github.com/python-trio/trio-typing
---
 .../python-modules/trio-typing/default.nix    | 50 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/python-modules/trio-typing/default.nix

diff --git a/pkgs/development/python-modules/trio-typing/default.nix b/pkgs/development/python-modules/trio-typing/default.nix
new file mode 100644
index 000000000000..acf6a4c2dd24
--- /dev/null
+++ b/pkgs/development/python-modules/trio-typing/default.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  async-generator,
+  buildPythonPackage,
+  fetchFromGitHub,
+  importlib-metadata,
+  mypy-extensions,
+  setuptools,
+  trio,
+  typing-extensions,
+}:
+
+buildPythonPackage rec {
+  pname = "trio-typing";
+  version = "0.10.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "python-trio";
+    repo = "trio-typing";
+    tag = "v${version}";
+    hash = "sha256-6IhPdPj+bHzMyt3uyqfX2UOuCmV8lb6vmgdlc5+9/4g=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    async-generator
+    importlib-metadata
+    mypy-extensions
+    trio
+    typing-extensions
+  ];
+
+  pythonImportsCheck = [ "trio_typing" ];
+
+  # Module has no test
+  doCheck = false;
+
+  meta = {
+    description = "Type hints for Trio and related projects";
+    homepage = "https://github.com/python-trio/trio-typing";
+    changelog = "https://github.com/python-trio/trio-typing/releases/tag/${src.tag}";
+    license = with lib.licenses; [
+      mit
+      asl20
+    ];
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 02b7710525a3..a7fb3fe294f7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18773,6 +18773,8 @@ self: super: with self; {
 
   trio-asyncio = callPackage ../development/python-modules/trio-asyncio { };
 
+  trio-typing = callPackage ../development/python-modules/trio-typing { };
+
   trio-websocket = callPackage ../development/python-modules/trio-websocket { };
 
   triton = callPackage ../development/python-modules/triton { llvm = pkgs.triton-llvm; };
