From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.venngram: init at 0.1.0
Date: Mon, 07 Dec 2026 23:53:17 +0000
Message-ID: <599016.patch.ccfca785b1a0@nixpkgs.nixlore.dev>
In-Reply-To: <599016@nixpkgs.nixlore.dev>
References: <599016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599016/commits/ccfca785b1a05e99c612f39d434e1f9dabef92f9
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207235317.XlxVHhxrWYGPI-pBm7tg1tPM4TybCPgRpFKWCNhOi54@z>

---
 .../python-modules/venngram/default.nix       | 78 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 80 insertions(+)
 create mode 100644 pkgs/development/python-modules/venngram/default.nix

diff --git a/pkgs/development/python-modules/venngram/default.nix b/pkgs/development/python-modules/venngram/default.nix
new file mode 100644
index 000000000000..042441831bb5
--- /dev/null
+++ b/pkgs/development/python-modules/venngram/default.nix
@@ -0,0 +1,78 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  huggingface-hub,
+  pyarrow,
+  pyyaml,
+  torch,
+
+  # optional-dependencies
+  transformers,
+
+  # tests
+  docutils,
+  peft,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "venngram";
+  version = "0.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "speediedan";
+    repo = "venngram";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-4AUggsDDtQp4tvT1BABC46yK1b+z5pUnyTPWOpT9Ggc=";
+  };
+
+  # pyarrow 24 infers hive partitions (`kind=...`) from the path of a single file, clashing with the
+  # file's own `kind` column: "ArrowTypeError: Unable to merge: Field kind has incompatible types"
+  postPatch = ''
+    substituteInPlace src/venngram/registry.py \
+      --replace-fail \
+        "pq.read_table(path)" \
+        "pq.read_table(path, partitioning=None)"
+    substituteInPlace tests/test_schema_evolution.py \
+      --replace-fail \
+        "pq.read_table(part)" \
+        "pq.read_table(part, partitioning=None)"
+  '';
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    huggingface-hub
+    pyarrow
+    pyyaml
+    torch
+  ];
+
+  optional-dependencies = {
+    hf = [ transformers ];
+  };
+
+  pythonImportsCheck = [ "venngram" ];
+
+  nativeCheckInputs = [
+    docutils
+    peft
+    pytestCheckHook
+  ]
+  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
+
+  meta = {
+    description = "Set-algebraic protocol for model addressing";
+    homepage = "https://github.com/speediedan/venngram";
+    changelog = "https://github.com/speediedan/venngram/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 72bf3ddfadcd..b0efae879445 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -22738,6 +22738,8 @@ self: super: with self; {
 
   velbus-aio = callPackage ../development/python-modules/velbus-aio { };
 
+  venngram = callPackage ../development/python-modules/venngram { };
+
   venstarcolortouch = callPackage ../development/python-modules/venstarcolortouch { };
 
   venusian = callPackage ../development/python-modules/venusian { };
