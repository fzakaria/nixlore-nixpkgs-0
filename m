From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python3Packages.loky: init at 3.5.6
Date: Mon, 15 Dec 2025 21:18:45 +0000
Message-ID: <471154.patch.6f23d8e48fd1@nixpkgs.nixlore.dev>
In-Reply-To: <471154@nixpkgs.nixlore.dev>
References: <471154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471154/commits/6f23d8e48fd118c3ed9c0a8c21e928b8d1ddbf71
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/loky/default.nix           | 78 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 80 insertions(+)
 create mode 100644 pkgs/development/python-modules/loky/default.nix

diff --git a/pkgs/development/python-modules/loky/default.nix b/pkgs/development/python-modules/loky/default.nix
new file mode 100644
index 000000000000..896a33055df3
--- /dev/null
+++ b/pkgs/development/python-modules/loky/default.nix
@@ -0,0 +1,78 @@
+{
+  lib,
+  stdenv,
+  buildPythonPackage,
+  fetchFromGitHub,
+  procps,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  cloudpickle,
+
+  # tests
+  packaging,
+  psutil,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "loky";
+  version = "3.6.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "joblib";
+    repo = "loky";
+    tag = finalAttrs.version;
+    hash = "sha256-z5LVm+lRPbLn3m7vyAJqAEu90rERFpF108KSCEZ4d3k=";
+  };
+
+  postPatch =
+    # `pgrep` is only packaged for Linux: on darwin, `procps` is the `unixtools` stub which merely
+    # provides `ps`, `sysctl`, `top` and `watch`.
+    # There, leave the lookup to PATH so that the system `/usr/bin/pgrep` is used.
+    lib.optionalString stdenv.hostPlatform.isLinux ''
+      substituteInPlace loky/backend/utils.py \
+        --replace-fail \
+          '"pgrep"' \
+          '"${lib.getExe' procps "pgrep"}"'
+    '';
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    cloudpickle
+  ];
+
+  pythonImportsCheck = [ "loky" ];
+
+  nativeCheckInputs = [
+    packaging
+    psutil
+    pytestCheckHook
+  ];
+
+  disabledTests = [
+    # FileNotFoundError: [Errno 2] No such file or directory: ''
+    "test_resource_tracker"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # Exercises the `pgrep` fallback, which is unavailable in the darwin sandbox
+    "test_kill_process_tree"
+    # PermissionError: [Errno 13] Permission denied: '/tmp/foobar'
+    "test_sync_object_handling"
+  ];
+
+  meta = {
+    description = "Robust and reusable Executor for joblib";
+    homepage = "https://github.com/joblib/loky";
+    changelog = "https://github.com/joblib/loky/blob/${finalAttrs.src.tag}/CHANGES.md";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f09f35370450..e7717aa096d5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10264,6 +10264,8 @@ self: super: with self; {
 
   lojack-api = callPackage ../development/python-modules/lojack-api { };
 
+  loky = callPackage ../development/python-modules/loky { };
+
   lomond = callPackage ../development/python-modules/lomond { };
 
   london-tube-status = callPackage ../development/python-modules/london-tube-status { };
