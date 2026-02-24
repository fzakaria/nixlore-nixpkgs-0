From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.gpytorch: fix build
Date: Tue, 24 Feb 2026 23:41:44 +0000
Message-ID: <493846.patch.ba5d38a69c61@nixpkgs.nixlore.dev>
In-Reply-To: <493846@nixpkgs.nixlore.dev>
References: <493846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493846/commits/ba5d38a69c6133e46917d3e9bb1777c7de3e1e0e
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/gpytorch/default.nix          | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/gpytorch/default.nix b/pkgs/development/python-modules/gpytorch/default.nix
index 1e2eb55fe82b..41df6ade307c 100644
--- a/pkgs/development/python-modules/gpytorch/default.nix
+++ b/pkgs/development/python-modules/gpytorch/default.nix
@@ -20,7 +20,7 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "gpytorch";
   version = "1.15.1";
   pyproject = true;
@@ -28,10 +28,18 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "cornellius-gp";
     repo = "gpytorch";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-ftiAY02K0EwVQZufk8xR+/21A+2ONWchuWPF3a5lRW0=";
   };
 
+  # AttributeError: module 'numpy' has no attribute 'trapz'
+  postPatch = ''
+    substituteInPlace gpytorch/kernels/spectral_mixture_kernel.py \
+      --replace-fail \
+        "np.trapz(emp_spect, freq)" \
+        "np.trapezoid(emp_spect, freq)"
+  '';
+
   build-system = [
     setuptools
     setuptools-scm
@@ -73,8 +81,8 @@ buildPythonPackage rec {
     description = "Highly efficient and modular implementation of Gaussian Processes, with GPU acceleration";
     homepage = "https://gpytorch.ai";
     downloadPage = "https://github.com/cornellius-gp/gpytorch";
-    changelog = "https://github.com/cornellius-gp/gpytorch/releases/tag/${src.tag}";
+    changelog = "https://github.com/cornellius-gp/gpytorch/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ veprbl ];
   };
-}
+})
