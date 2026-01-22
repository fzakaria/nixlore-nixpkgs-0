From: "Jeff Shelton" <jeff@shelton.one>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.lpips: init at 0.1.4
Date: Thu, 22 Jan 2026 21:26:36 +0000
Message-ID: <482810.patch.d05b736694cb@nixpkgs.nixlore.dev>
In-Reply-To: <482810@nixpkgs.nixlore.dev>
References: <482810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482810/commits/d05b736694cb276364bcc562ad3e386c3c41eac7
X-GitHub-Login: jeffcshelton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/lpips/default.nix          | 49 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/lpips/default.nix

diff --git a/pkgs/development/python-modules/lpips/default.nix b/pkgs/development/python-modules/lpips/default.nix
new file mode 100644
index 000000000000..5e52af91d503
--- /dev/null
+++ b/pkgs/development/python-modules/lpips/default.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  numpy,
+  scipy,
+  setuptools,
+  torch,
+  torchvision,
+  tqdm,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "lpips";
+  version = "0.1.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "richzhang";
+    repo = "PerceptualSimilarity";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-dIQ9B/HV/2kUnXLXNxAZKHmv/Xv37kl2n6+8IfwIALE=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    numpy
+    scipy
+    torch
+    torchvision
+    tqdm
+  ];
+
+  # Tests require network access to download pretrained models.
+  doCheck = false;
+
+  pythonImportsCheck = [ "lpips" ];
+
+  meta = {
+    description = "Learned Perceptual Image Patch Similarity metric";
+    homepage = "https://github.com/richzhang/PerceptualSimilarity";
+    changelog = "https://github.com/richzhang/PerceptualSimilarity/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ jeffcshelton ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c95665f430a5..4f81a73c6d9f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9176,6 +9176,8 @@ self: super: with self; {
 
   lpc-checksum = callPackage ../development/python-modules/lpc-checksum { };
 
+  lpips = callPackage ../development/python-modules/lpips { };
+
   lrcalc-python = callPackage ../development/python-modules/lrcalc-python { };
 
   lrclibapi = callPackage ../development/python-modules/lrclibapi { };
