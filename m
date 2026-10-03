From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.vllm-tt-plugin: init at 0.1.0-unstable-2026-10-09
Date: Sat, 03 Oct 2026 11:42:56 +0000
Message-ID: <569767.patch.94911f84bd65@nixpkgs.nixlore.dev>
In-Reply-To: <569767@nixpkgs.nixlore.dev>
References: <569767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569767/commits/94911f84bd652dc6f50d6ea779a61371dba89c74
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/vllm-tt-plugin/default.nix | 99 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 101 insertions(+)
 create mode 100644 pkgs/development/python-modules/vllm-tt-plugin/default.nix

diff --git a/pkgs/development/python-modules/vllm-tt-plugin/default.nix b/pkgs/development/python-modules/vllm-tt-plugin/default.nix
new file mode 100644
index 000000000000..fb0a2c157388
--- /dev/null
+++ b/pkgs/development/python-modules/vllm-tt-plugin/default.nix
@@ -0,0 +1,99 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  gnugrep,
+  python,
+  pythonAtLeast,
+  runCommand,
+  setuptools,
+  tblib,
+  pytestCheckHook,
+  vllm,
+}:
+
+let
+  supportedVllmVersions = [ "0.29.0" ];
+in
+
+buildPythonPackage (finalAttrs: {
+  pname = "vllm-tt-plugin";
+  version = "0.1.0-unstable-2026-10-09";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  disabled = pythonAtLeast "3.14";
+
+  src = fetchFromGitHub {
+    owner = "tenstorrent";
+    repo = "vllm-tt-plugin";
+    rev = "c62035d8f16eb591b258a7d5f2b329495829a74c";
+    hash = "sha256-Vq1RLb2+4XzxP9BGYrUaLlCo2JXH/RFL2DtNO1ndp18=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "setuptools>=77.0.3,<81.0.0" "setuptools"
+  '';
+
+  build-system = [ setuptools ];
+
+  dependencies = [ tblib ];
+
+  pythonImportsCheck = [ "vllm_tt_plugin" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    vllm
+  ];
+
+  preCheck = ''
+    export PYTHONPATH=$PWD/ci/host-stubs:$PYTHONPATH
+  '';
+
+  # Disable Hardware Tests
+  disabledTestPaths = [ "tests/tt" ];
+
+  passthru = {
+    tests = {
+      vllm-tt-plugin-can-be-loaded-by-vllm =
+        runCommand "vllm-tt-plugin-can-be-loaded-by-vllm"
+          {
+            nativeBuildInputs = [
+              gnugrep
+              (python.withPackages (ps: [
+                ps.vllm
+                finalAttrs.finalPackage
+              ]))
+            ];
+          }
+          # Note that grepping vllm's output directly
+          # would kill it prematurely when a match occurs,
+          # hence redirect to a file, then grep.
+          ''
+            (
+              set -x
+              vllm --version >/tmp/vllm.log
+              grep -qF -- '- tt -> vllm_tt_plugin.entrypoints:platform_plugin' /tmp/vllm.log
+              touch $out
+            )
+          '';
+    };
+  };
+
+  meta = {
+    description = "Tenstorrent backend plugin for vLLM";
+    homepage = "https://github.com/tenstorrent/vllm-tt-plugin";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ liberodark ];
+    platforms = lib.platforms.linux;
+    problems = lib.optionalAttrs (!lib.elem vllm.version supportedVllmVersions) {
+      broken = {
+        message = ''
+          This version of vllm (${vllm.version}) is incompatible with vllm-tt-plugin.
+          Supported versions: ${lib.concatStringsSep " " supportedVllmVersions}
+        '';
+      };
+    };
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d28e5268a347..9508dcd6b317 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -22362,6 +22362,8 @@ self: super: with self; {
 
   vllm = callPackage ../development/python-modules/vllm { };
 
+  vllm-tt-plugin = callPackage ../development/python-modules/vllm-tt-plugin { };
+
   vmas = callPackage ../development/python-modules/vmas { };
 
   vmprof = callPackage ../development/python-modules/vmprof { };
