From: "Tristan Ross" <tristan.ross@determinate.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.tt-topology: init at 1.2.13
Date: Sat, 20 Sep 2025 19:24:13 +0000
Message-ID: <444742.patch.94ea2ddb016a@nixpkgs.nixlore.dev>
In-Reply-To: <444742@nixpkgs.nixlore.dev>
References: <444742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444742/commits/94ea2ddb016adef8bc46cbd40ebd76cac3f0ea55
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tt/tt-topology/package.nix | 67 +++++++++++++++++++++++++
 1 file changed, 67 insertions(+)
 create mode 100644 pkgs/by-name/tt/tt-topology/package.nix

diff --git a/pkgs/by-name/tt/tt-topology/package.nix b/pkgs/by-name/tt/tt-topology/package.nix
new file mode 100644
index 000000000000..0ae7af8deccb
--- /dev/null
+++ b/pkgs/by-name/tt/tt-topology/package.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  fetchpatch,
+  versionCheckHook,
+}:
+python3Packages.buildPythonApplication rec {
+  pname = "tt-topology";
+  version = "1.2.13";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "tenstorrent";
+    repo = "tt-topology";
+    tag = "v${version}";
+    hash = "sha256-hjUQMBTShdbl/tRlFF55P3kQDHi5gsGQVcGZSDgA0as=";
+  };
+
+  build-system = with python3Packages; [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = with python3Packages; [
+    elasticsearch
+    pydantic
+    pyluwen
+    tt-tools-common
+    networkx
+    matplotlib
+
+    # Needed for "pkg_resources"
+    setuptools
+  ];
+
+  nativeCheckInputs = [
+    versionCheckHook
+  ];
+
+  pythonRemoveDeps = [
+    "black"
+    "pre-commit"
+  ];
+
+  # Remove when https://github.com/tenstorrent/tt-topology/pull/51 is merged
+  pythonRelaxDeps = [
+    "elasticsearch"
+    "networkx"
+    "matplotlib"
+    "setuptools"
+  ];
+
+  # Tests are broken
+  dontUsePytestCheck = true;
+
+  versionCheckProgramArg = "--version";
+
+  meta = {
+    mainProgram = "tt-topology";
+    description = "Command line utility used to flash multiple NB cards on a system to use specific eth routing configurations";
+    homepage = "https://github.com/tenstorrent/tt-topology";
+    changelog = "https://github.com/tenstorrent/tt-topology/blob/${src.tag}/CHANGELOG.md";
+    maintainers = with lib.maintainers; [ RossComputerGuy ];
+    license = with lib.licenses; [ asl20 ];
+  };
+}
