From: "Gautier DI FOLCO" <foss@difolco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.vicinity: init at 0.4.4
Date: Thu, 11 Jun 2026 19:32:23 +0000
Message-ID: <530834.patch.7985a16c0b45@nixpkgs.nixlore.dev>
In-Reply-To: <530834@nixpkgs.nixlore.dev>
References: <530834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530834/commits/7985a16c0b4555f607954f9f552db12269a5d1e3
X-GitHub-Login: blackheaven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lightweight Nearest Neighbors with Flexible Backends.

Assisted-by: Z.Ai/GLM
---
 .../python-modules/vicinity/default.nix       | 62 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 64 insertions(+)
 create mode 100644 pkgs/development/python-modules/vicinity/default.nix

diff --git a/pkgs/development/python-modules/vicinity/default.nix b/pkgs/development/python-modules/vicinity/default.nix
new file mode 100644
index 000000000000..e021367b4f3a
--- /dev/null
+++ b/pkgs/development/python-modules/vicinity/default.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+  setuptools,
+  setuptools-scm,
+  numpy,
+  orjson,
+  tqdm,
+  datasets,
+  hnswlib,
+  pynndescent,
+  annoy,
+  faiss,
+  usearch,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "vicinity";
+  version = "0.4.4";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "MinishLab";
+    repo = "vicinity";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-VRDCtPjuuEXeiJ2r4PqCDGnTyYlb3OVeemsN9VrS6Wc=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  env.SETUPTOOLS_SCM_PRETEND_VERSION = finalAttrs.version;
+
+  dependencies = [
+    numpy
+    orjson
+    tqdm
+  ];
+
+  pythonImportsCheck = [ "vicinity" ];
+
+  passthru.optional-dependencies = {
+    huggingface = [ datasets ];
+    hnsw = [ hnswlib ];
+    pynndescent = [ pynndescent ];
+    annoy = [ annoy ];
+    faiss = [ faiss ];
+    usearch = [ usearch ];
+  };
+
+  meta = {
+    description = "Lightweight Nearest Neighbors with Flexible Backends";
+    homepage = "https://github.com/MinishLab/vicinity";
+    changelog = "https://github.com/MinishLab/vicinity/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.gdifolco ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 07ba15628bb2..989c926efd82 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -21456,6 +21456,8 @@ self: super: with self; {
 
   viaggiatreno-ha = callPackage ../development/python-modules/viaggiatreno-ha { };
 
+  vicinity = callPackage ../development/python-modules/vicinity { };
+
   victron-ble = callPackage ../development/python-modules/victron-ble { };
 
   victron-ble-ha-parser = callPackage ../development/python-modules/victron-ble-ha-parser { };
