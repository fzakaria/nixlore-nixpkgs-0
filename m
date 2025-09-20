From: "Tristan Ross" <tristan.ross@determinate.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.tt-burnin: init at 0.2.4
Date: Sat, 20 Sep 2025 19:37:35 +0000
Message-ID: <444750.patch.c71ea32e11c3@nixpkgs.nixlore.dev>
In-Reply-To: <444750@nixpkgs.nixlore.dev>
References: <444750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444750/commits/c71ea32e11c325a64af0c9c59046c4c94184d44c
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tt/tt-burnin/package.nix | 49 +++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/tt/tt-burnin/package.nix

diff --git a/pkgs/by-name/tt/tt-burnin/package.nix b/pkgs/by-name/tt/tt-burnin/package.nix
new file mode 100644
index 000000000000..fff3cb24c36e
--- /dev/null
+++ b/pkgs/by-name/tt/tt-burnin/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+  versionCheckHook,
+}:
+python3Packages.buildPythonApplication rec {
+  pname = "tt-burnin";
+  version = "0.2.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "tenstorrent";
+    repo = "tt-burnin";
+    tag = "v${version}";
+    hash = "sha256-/tnCLhA6zeUkVYhDtdohrZODwHxNTZbnsWgY2Gt16DQ=";
+  };
+
+  # Remove when https://github.com/NixOS/nixpkgs/pull/444714 is merged
+  pythonRelaxDeps = [
+    "pyluwen"
+  ];
+
+  build-system = with python3Packages; [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = with python3Packages; [
+    pyluwen
+    tt-tools-common
+    jsons
+  ];
+
+  nativeCheckInputs = [
+    versionCheckHook
+  ];
+
+  versionCheckProgramArg = "--version";
+
+  meta = {
+    mainProgram = "tt-burnin";
+    description = "Command line utility to run a high power consumption workload on TT devices";
+    homepage = "https://github.com/tenstorrent/tt-burnin";
+    changelog = "https://github.com/tenstorrent/tt-burnin/blob/${src.tag}/CHANGELOG.md";
+    maintainers = with lib.maintainers; [ RossComputerGuy ];
+    license = with lib.licenses; [ asl20 ];
+  };
+}
