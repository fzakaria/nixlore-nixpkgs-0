From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.torch.tests.tester-compileCuda.gpuCheck: fix by setting HOME to tmpdir
Date: Mon, 06 Oct 2025 08:57:49 +0000
Message-ID: <449057.patch.7e72e8ab03d6@nixpkgs.nixlore.dev>
In-Reply-To: <449057@nixpkgs.nixlore.dev>
References: <449057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449057/commits/7e72e8ab03d600565f1769a800eab49b6bf6c365
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/torch/tests/mk-torch-compile-check.nix  | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/torch/tests/mk-torch-compile-check.nix b/pkgs/development/python-modules/torch/tests/mk-torch-compile-check.nix
index 9741902dab2a..2082877ef628 100644
--- a/pkgs/development/python-modules/torch/tests/mk-torch-compile-check.nix
+++ b/pkgs/development/python-modules/torch/tests/mk-torch-compile-check.nix
@@ -5,6 +5,7 @@
   libraries,
   name ? if feature == null then "torch-compile-cpu" else "torch-compile-${feature}",
   stdenv,
+  writableTmpDirAsHomeHook,
 }:
 let
   deviceStr = if feature == null then "" else '', device="cuda"'';
@@ -12,6 +13,12 @@ in
 cudaPackages.writeGpuTestPython
   {
     inherit name feature libraries;
+
+    # This could be accomplished with propagatedBuildInputs instead of introducing
+    gpuCheckArgs.nativeBuildInputs = [
+      # torch._inductor.exc.InductorError: PermissionError: [Errno 13] Permission denied: '/homeless-shelter'
+      writableTmpDirAsHomeHook
+    ];
     makeWrapperArgs = [
       "--suffix"
       "PATH"
