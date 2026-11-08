From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.wasm-tools: init at 2.1.0
Date: Sun, 08 Nov 2026 11:30:11 +0000
Message-ID: <584909.patch.f6e8a6a83790@nixpkgs.nixlore.dev>
In-Reply-To: <584909@nixpkgs.nixlore.dev>
References: <584909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584909/commits/f6e8a6a8379020cb84bac040c180aa34b8f0ef85
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-By: nix-init
---
 .../python-modules/wasm-tools/default.nix     | 56 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/development/python-modules/wasm-tools/default.nix

diff --git a/pkgs/development/python-modules/wasm-tools/default.nix b/pkgs/development/python-modules/wasm-tools/default.nix
new file mode 100644
index 000000000000..75cc5de27700
--- /dev/null
+++ b/pkgs/development/python-modules/wasm-tools/default.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  poetry-core,
+
+  # tests
+  jq,
+  pytest-cov-stub,
+  pytestCheckHook,
+  runtimeShell,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "wasm-tools";
+  version = "2.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "appthreat";
+    repo = "wasm-tools";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-AwpQ5jCg6C7opBLaL6GU3Ve2iiwxkNl6CpL6oS3osfU=";
+  };
+
+  postPatch = ''
+    substituteInPlace tests/test_docs.py \
+      --replace-fail '#!/usr/bin/env bash' '#!${runtimeShell}'
+  '';
+
+  build-system = [
+    poetry-core
+  ];
+
+  pythonImportsCheck = [
+    "wasm_tools"
+  ];
+
+  nativeCheckInputs = [
+    jq
+    pytest-cov-stub
+    pytestCheckHook
+  ];
+
+  meta = {
+    description = "WebAssembly parser and disassembler in python";
+    homepage = "https://github.com/appthreat/wasm-tools";
+    changelog = "https://github.com/appthreat/wasm-tools/releases/tag/${finalAttrs.src.tag}";
+    mainProgram = "wasm-tools";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ eljamm ];
+    teams = with lib.teams; [ ngi ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 23467bb54d8d..e8c70bd445ed 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -22695,6 +22695,8 @@ self: super: with self; {
 
   wasabi = callPackage ../development/python-modules/wasabi { };
 
+  wasm-tools = callPackage ../development/python-modules/wasm-tools { inherit (pkgs) jq; };
+
   inherit (self.wasmerPackages)
     wasmer
     wasmer-compiler-cranelift
