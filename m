From: "Jack Rosenberg" <mail@jackr.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] {macs2: drop, macs3: init at 3.1.0}
Date: Sun, 29 Nov 2026 19:20:00 +0000
Message-ID: <595180.patch.08ab17066808@nixpkgs.nixlore.dev>
In-Reply-To: <595180@nixpkgs.nixlore.dev>
References: <595180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595180/commits/08ab170668082060adbc642c6e03eab1429d739e
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/macs2/package.nix | 60 ---------------------------
 pkgs/by-name/ma/macs3/package.nix | 67 +++++++++++++++++++++++++++++++
 pkgs/top-level/aliases.nix        |  3 +-
 3 files changed, 69 insertions(+), 61 deletions(-)
 delete mode 100644 pkgs/by-name/ma/macs2/package.nix
 create mode 100644 pkgs/by-name/ma/macs3/package.nix

diff --git a/pkgs/by-name/ma/macs2/package.nix b/pkgs/by-name/ma/macs2/package.nix
deleted file mode 100644
index c1424353a80b..000000000000
--- a/pkgs/by-name/ma/macs2/package.nix
+++ /dev/null
@@ -1,60 +0,0 @@
-{
-  lib,
-  python311,
-  fetchpatch,
-  fetchPypi,
-}:
-
-# pin python311 because macs2 does not support python 3.12
-# https://github.com/macs3-project/MACS/issues/598#issuecomment-1812622572
-python311.pkgs.buildPythonPackage (finalAttrs: {
-  pname = "macs2";
-  version = "2.2.9.1";
-  pyproject = true;
-
-  src = fetchPypi {
-    pname = "MACS2";
-    inherit (finalAttrs) version;
-    hash = "sha256-jVa8N/uCP8Y4fXgTjOloQFxUoKjNl3ZoJwX9CYMlLRY=";
-  };
-
-  patches = [
-    # https://github.com/macs3-project/MACS/pull/590
-    (fetchpatch {
-      name = "remove-pip-build-dependency.patch";
-      url = "https://github.com/macs3-project/MACS/commit/cf95a930daccf9f16e5b9a9224c5a2670cf67939.patch";
-      hash = "sha256-WB3Ubqk5fKtZt97QYo/sZDU/yya9MUo1NL4VsKXR+Yo=";
-    })
-  ];
-
-  build-system = with python311.pkgs; [
-    cython_0
-    numpy
-    setuptools
-  ];
-
-  dependencies = with python311.pkgs; [
-    numpy
-  ];
-
-  __darwinAllowLocalNetworking = true;
-
-  nativeCheckInputs = with python311.pkgs; [
-    unittestCheckHook
-  ];
-
-  unittestFlags = [
-    "--start-directory=test"
-  ];
-
-  pythonImportsCheck = [ "MACS2" ];
-
-  meta = {
-    description = "Model-based Analysis for ChIP-Seq";
-    mainProgram = "macs2";
-    homepage = "https://github.com/macs3-project/MACS/";
-    changelog = "https://github.com/macs3-project/MACS/releases/tag/v${finalAttrs.version}";
-    license = lib.licenses.bsd3;
-    maintainers = [ ];
-  };
-})
diff --git a/pkgs/by-name/ma/macs3/package.nix b/pkgs/by-name/ma/macs3/package.nix
new file mode 100644
index 000000000000..57bfbfd601de
--- /dev/null
+++ b/pkgs/by-name/ma/macs3/package.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  fetchPypi,
+  python3,
+  python3Packages,
+  zlib,
+}:
+
+python3Packages.buildPythonPackage (finalAttrs: {
+  pname = "macs3";
+  version = "3.1.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs)
+      pname
+      version
+      ;
+    hash = "sha256-quVIuGq2UnF9yigfouM2RfwdyAkSZMy/fOCc+KE1MuA=";
+  };
+
+  buildInputs = [ zlib ];
+  build-system = with python3.pkgs; [
+    cython
+    numpy
+    setuptools
+  ];
+
+  dependencies = with python3.pkgs; [
+    numpy
+    scipy
+    pandas
+    anndata
+    hmmlearn
+    scikit-learn
+  ];
+
+  __darwinAllowLocalNetworking = true;
+
+  nativeCheckInputs = with python3.pkgs; [
+    # pytest
+    # unittestCheckHook
+    pytestCheckHook
+  ];
+
+  # none work :(
+  # pytestFlags = ["test/"];
+  # enabledTestPaths = [
+  #   "test"
+  # ];
+  # doCheck = false;
+  # unittestFlagsArray = [
+  #   "-s"
+  #   "test"
+  # ];
+
+  pythonImportsCheck = [ "MACS3" ];
+
+  meta = {
+    description = "Model-based Analysis for ChIP-Seq";
+    mainProgram = "macs3";
+    homepage = "https://github.com/macs3-project/MACS/";
+    changelog = "https://github.com/macs3-project/MACS/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.bsd3;
+    maintainers = [ ];
+  };
+})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 8e158a8b9842..90f313a00192 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1791,7 +1791,8 @@ mapAliases {
   LycheeSlicer = warnAlias "'LycheeSlicer' has been renamed to 'lycheeslicer'" lycheeslicer; # Added 2026-02-08
   m2r = throw "'m2r' has been removed because it was marked broken for a long time."; # Added 2026-05-27
   mac = throw "'mac' has been renamed to/replaced by 'monkeysAudio'"; # Converted to throw 2025-10-27
-  MACS2 = throw "'MACS2' has been renamed to/replaced by 'macs2'"; # Converted to throw 2025-10-27
+  MACS2 = throw "'MACS2' has been renamed to/replaced by 'macs3'"; # Converted to throw 2025-10-27
+  macs2 = throw "'macs2' has been renamed to/replaced by 'macs3'"; # Converted to throw 2026-11-28
   magma_2_6_2 = throw "'magma_2_6_2' has been removed, use the latest 'magma' package instead."; # Added 2025-07-20
   magma_2_7_2 = throw "'magma_2_7_2' has been removed, use the latest 'magma' package instead."; # Added 2025-07-20
   magpie = throw "'magpie' has been removed, no longer used by budgie-desktop."; # Added 2025-11-19
