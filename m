From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python313Packages.neurite: init at 0.3-unstable-2025-12-09
Date: Tue, 09 Dec 2025 17:11:11 +0000
Message-ID: <469354.patch.64b24471496f@nixpkgs.nixlore.dev>
In-Reply-To: <469354@nixpkgs.nixlore.dev>
References: <469354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469354/commits/64b24471496f1239be799f757b26d51bbb4115c1
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/neurite/default.nix        | 53 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/python-modules/neurite/default.nix

diff --git a/pkgs/development/python-modules/neurite/default.nix b/pkgs/development/python-modules/neurite/default.nix
new file mode 100644
index 000000000000..527e036c1f89
--- /dev/null
+++ b/pkgs/development/python-modules/neurite/default.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pythonOlder,
+  setuptools,
+  einops,
+  matplotlib,
+  nibabel,
+  numpy,
+  pystrum,
+  scipy,
+  torch,
+  tqdm,
+  pytestCheckHook,
+}:
+
+buildPythonPackage {
+  pname = "neurite";
+  version = "0.3-unstable-2025-12-09";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "adalca";
+    repo = "neurite";
+    rev = "bd8f4153382f043b11887840ceff8ae0db3a83e6";
+    hash = "sha256-KFNuT1RYXgIQWz56eyK55yDA8JqucSviJChUO9/JSLY=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    einops
+    matplotlib
+    nibabel
+    numpy
+    pystrum
+    scipy
+    torch
+    tqdm
+  ];
+
+  pythonImportsCheck = [ "neurite" ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  meta = {
+    description = "Neural networks toolbox focused on medical image analysis";
+    homepage = "https://github.com/adalca/neurite";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ bcdarwin ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c10b4e255961..bf0aeeeba5fb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10688,6 +10688,8 @@ self: super: with self; {
 
   neurio = callPackage ../development/python-modules/neurio { };
 
+  neurite = callPackage ../development/python-modules/neurite { };
+
   neurokit2 = callPackage ../development/python-modules/neurokit2 { };
 
   neuron-full = pkgs.neuron-full.override { python3 = python; };
