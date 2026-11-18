From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] python3Packages.cel-expr-python: init at 0.1.4
Date: Wed, 18 Nov 2026 14:43:38 +0000
Message-ID: <589941.patch.6bf689209f86@nixpkgs.nixlore.dev>
In-Reply-To: <589941@nixpkgs.nixlore.dev>
References: <589941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589941/commits/6bf689209f8626d5b84e1b2cdc341cfff7131f51
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cel-expr-python/default.nix               | 59 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/development/python-modules/cel-expr-python/default.nix

diff --git a/pkgs/development/python-modules/cel-expr-python/default.nix b/pkgs/development/python-modules/cel-expr-python/default.nix
new file mode 100644
index 000000000000..3f25e1267f1b
--- /dev/null
+++ b/pkgs/development/python-modules/cel-expr-python/default.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  stdenv,
+  python,
+  buildPythonPackage,
+  fetchPypi,
+  autoPatchelfHook,
+}:
+
+let
+  abi = "cp${builtins.replaceStrings [ "." ] [ "" ] python.pythonVersion}";
+  platform =
+    {
+      "x86_64-linux" = "manylinux_2_27_x86_64.manylinux_2_28_x86_64";
+      "aarch64-linux" = "manylinux_2_26_aarch64.manylinux_2_28_aarch64";
+    }
+    .${stdenv.hostPlatform.system};
+  hashes = {
+    "x86_64-linux" = {
+      "cp313" = "sha256-vD79M21LwFPNwfhTed0/lm41lrYnrtmO2Rx3XCbxzMI=";
+      "cp314" = "sha256-kUCRHY+52MqADs95c4ujVS9S3UmrtwYVvU3QLAAHg20=";
+    };
+    "aarch64-linux" = {
+      "cp313" = "sha256-2JXz/r2gQ6/Zcohs6eYfgfFNm8hiuYxIjCI1aK6Idns=";
+      "cp314" = "sha256-4ERVSD3mL5oA2dRocWqaN1RGHQbDDhhFsc4KbPjuMFU=";
+    };
+  };
+in
+buildPythonPackage (finalAttrs: {
+  pname = "cel-expr-python";
+  version = "0.1.4";
+
+  # I tried building this from source with Bazel, but failed
+  format = "wheel";
+
+  src = fetchPypi {
+    pname = "cel_expr_python";
+    inherit (finalAttrs) version;
+    format = "wheel";
+    inherit abi platform;
+    dist = abi;
+    python = abi;
+    hash = hashes.${stdenv.hostPlatform.system}.${abi};
+  };
+
+  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook ];
+
+  pythonImportsCheck = [ "cel_expr_python" ];
+
+  meta = {
+    description = "The CEL Python runtime";
+    homepage = "https://github.com/cel-expr/cel-python";
+    changelog = "https://github.com/cel-expr/cel-python/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ erictapen ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    platforms = lib.attrNames hashes;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4ded925ae5f5..b123b77cd0a8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3024,6 +3024,8 @@ self: super: with self; {
 
   cel-python = callPackage ../development/python-modules/cel-python { };
 
+  cel-expr-python = callPackage ../development/python-modules/cel-expr-python { };
+
   celery = callPackage ../development/python-modules/celery { };
 
   celery-batches = callPackage ../development/python-modules/celery-batches { };
