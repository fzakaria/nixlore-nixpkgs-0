From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.apex: rename local lerp to avoid ambiguity with std::lerp
Date: Fri, 29 May 2026 09:32:12 +0000
Message-ID: <525504.patch.68b325de92b5@nixpkgs.nixlore.dev>
In-Reply-To: <525504@nixpkgs.nixlore.dev>
References: <525504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525504/commits/68b325de92b55b9c7c9ae392d25bccc442b0df98
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/apex/default.nix           | 29 ++++++++++++-------
 1 file changed, 19 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/apex/default.nix b/pkgs/development/python-modules/apex/default.nix
index cabaffcd23a3..75dc021a58f1 100644
--- a/pkgs/development/python-modules/apex/default.nix
+++ b/pkgs/development/python-modules/apex/default.nix
@@ -57,16 +57,25 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
     ./fix-cuda-capabilities-selection.patch
   ];
 
-  # Don't use git submodules for cuda dependencies
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace-fail \
-        'subprocess.run(["git", "submodule", "update", "--init", "apex/contrib/csrc/multihead_attn/cutlass"])' \
-        "" \
-      --replace-fail \
-        'subprocess.run(["git", "submodule", "update", "--init", "apex/contrib/csrc/cudnn-frontend/"])' \
-        ""
-  '';
+  postPatch =
+    # Don't use git submodules for cuda dependencies
+    ''
+      substituteInPlace setup.py \
+        --replace-fail \
+          'subprocess.run(["git", "submodule", "update", "--init", "apex/contrib/csrc/multihead_attn/cutlass"])' \
+          "" \
+        --replace-fail \
+          'subprocess.run(["git", "submodule", "update", "--init", "apex/contrib/csrc/cudnn-frontend/"])' \
+          ""
+    ''
+    # Disambiguate apex's local `lerp` from `std::lerp`, which is now reachable through ATen/torch
+    # headers with CUDA 13's C++20 standard and gcc 15's <cmath>.
+    + ''
+      substituteInPlace apex/contrib/csrc/optimizers/multi_tensor_distopt_adam_kernel.cu \
+        --replace-fail \
+          "lerp(" \
+          "apex_lerp("
+    '';
 
   env = {
     APEX_CPP_EXT = 1;
