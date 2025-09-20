From: "Tristan Ross" <tristan.ross@determinate.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pythonPackages.tt-smi: init at 3.0.30
Date: Sat, 20 Sep 2025 17:40:05 +0000
Message-ID: <444714.patch.3ff4483aa309@nixpkgs.nixlore.dev>
In-Reply-To: <444714@nixpkgs.nixlore.dev>
References: <444714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444714/commits/3ff4483aa309ce85fd1809abfc7f38e611bc2b92
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tt-smi/default.nix         | 59 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/development/python-modules/tt-smi/default.nix

diff --git a/pkgs/development/python-modules/tt-smi/default.nix b/pkgs/development/python-modules/tt-smi/default.nix
new file mode 100644
index 000000000000..c58ae346e466
--- /dev/null
+++ b/pkgs/development/python-modules/tt-smi/default.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pythonOlder,
+  setuptools,
+  distro,
+  elasticsearch,
+  pydantic,
+  pyluwen,
+  rich,
+  textual,
+  pre-commit,
+  importlib-resources,
+  tt-tools-common,
+  tomli,
+}:
+buildPythonPackage rec {
+  pname = "tt-smi";
+  version = "3.0.30";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "tenstorrent";
+    repo = "tt-smi";
+    tag = "v${version}";
+    hash = "sha256-C6CfcS0H3rFew/Y1uhmzICdFp1UYU7H9h3YPeAKlcbE=";
+  };
+
+  disabled = pythonOlder "3.13";
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    distro
+    elasticsearch
+    pydantic
+    pyluwen
+    rich
+    textual
+    pre-commit
+    importlib-resources
+    tt-tools-common
+    setuptools
+    tomli
+  ];
+
+  # Fails due to having no tests
+  dontUsePytestCheck = true;
+
+  meta = {
+    description = "Tenstorrent console based hardware information program";
+    homepage = "https://github.com/tenstorrent/tt-smi";
+    maintainers = with lib.maintainers; [ RossComputerGuy ];
+    license = with lib.licenses; [ asl20 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f2747156e712..2534be2f00cd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18768,6 +18768,8 @@ self: super: with self; {
 
   tt-flash = callPackage ../development/python-modules/tt-flash { };
 
+  tt-smi = callPackage ../development/python-modules/tt-smi { };
+
   tt-tools-common = callPackage ../development/python-modules/tt-tools-common { };
 
   ttach = callPackage ../development/python-modules/ttach { };
