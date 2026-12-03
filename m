From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mlx{,-bin}: 0.32.4 -> 0.32.5
Date: Thu, 03 Dec 2026 03:06:34 +0000
Message-ID: <596898.patch.63ec9a6d0b1f@nixpkgs.nixlore.dev>
In-Reply-To: <596898@nixpkgs.nixlore.dev>
References: <596898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596898/commits/63ec9a6d0b1ff7d8f863265fcf6a90e071091f0c
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/ml-explore/mlx/releases/tag/v0.32.5
---
 pkgs/development/python-modules/mlx/default.nix    |  7 +++++--
 .../python-modules/mlx/wheel-sources.nix           | 14 +++++++-------
 2 files changed, 12 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/mlx/default.nix b/pkgs/development/python-modules/mlx/default.nix
index 75a67f8ea0b0..4028472aaa36 100644
--- a/pkgs/development/python-modules/mlx/default.nix
+++ b/pkgs/development/python-modules/mlx/default.nix
@@ -42,14 +42,14 @@ let
 in
 buildPythonPackage (finalAttrs: {
   pname = "mlx";
-  version = "0.32.4";
+  version = "0.32.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ml-explore";
     repo = "mlx";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Bs8c1+GvJuUsrB/KrW6Sjfe8noS8P+M7dwBQY0XJtaU=";
+    hash = "sha256-ZctjMSntAeeQlmwyd8h63exfNAL0yfJOSNqdtb/bC3Y=";
   };
 
   patches = [
@@ -120,6 +120,9 @@ buildPythonPackage (finalAttrs: {
       # https://github.com/ml-explore/mlx/issues/3200
       # https://github.com/ml-explore/mlx/pull/3563#issuecomment-4784288696
       "test_gather_qmm_sorted"
+      # macOS 14 deployment target disables float64 FP8 conversion:
+      # https://github.com/ml-explore/mlx/pull/4960
+      "test_to_from_fp8_float64"
     ]
     ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86_64) [
       # AssertionError: 1.049041748046875e-05 not less than 1e-05
diff --git a/pkgs/development/python-modules/mlx/wheel-sources.nix b/pkgs/development/python-modules/mlx/wheel-sources.nix
index 7d5aa21e30a3..2dab329d4b7a 100644
--- a/pkgs/development/python-modules/mlx/wheel-sources.nix
+++ b/pkgs/development/python-modules/mlx/wheel-sources.nix
@@ -1,34 +1,34 @@
 {
-  version = "0.32.4";
+  version = "0.32.5";
   # Hash of the upstream source used for examples and benchmarks matching the wheel version.
-  testSourceHash = "sha256-Bs8c1+GvJuUsrB/KrW6Sjfe8noS8P+M7dwBQY0XJtaU=";
+  testSourceHash = "sha256-ZctjMSntAeeQlmwyd8h63exfNAL0yfJOSNqdtb/bC3Y=";
 
   mlx = {
     "3.13-aarch64-darwin" = {
       platform = "macosx_14_0_arm64";
       dist = "cp313";
-      hash = "sha256-xzdfLWrNjHL0E9AYJmrgY4fLnKqzH0dfP/HFYAp8tMU=";
+      hash = "sha256-Tgc+ilZou5V9vugqVx58g3m8118KJKmGIo1mGrkLzQU=";
     };
     "3.14-aarch64-darwin" = {
       platform = "macosx_14_0_arm64";
       dist = "cp314";
-      hash = "sha256-8ebvRB4eLOVBWQIqj6VZf46k96zyeHUgScT3dLvQUB0=";
+      hash = "sha256-T7737aKfVojn3xI3jr9cFCjUAonYNI+Tq/Sbvurfy9k=";
     };
   };
 
   mlx-metal = {
     "14" = {
       platform = "macosx_14_0_arm64";
-      hash = "sha256-gBmy22IlmSZ9ZswWiy8Nv1r5KXkKbDs5E+AOq8QqeUc=";
+      hash = "sha256-xmLDVDucXaLL4SEmnN8JnRREekjawtTT6Wll3zYpx4c=";
     };
     "15" = {
       platform = "macosx_15_0_arm64";
-      hash = "sha256-nwo8wm2JckQ02WhJMvxvPk6DZp0qiV2FjtLIpV64Tos=";
+      hash = "sha256-TRgDCD0dBAkuuw/bweIEu8bEwd3ONzKiQJsz/zsE4mw=";
     };
     # Includes NAX kernels for supported GPUs running macOS 26.2 or newer.
     "26" = {
       platform = "macosx_26_0_arm64";
-      hash = "sha256-UU35LUGiholdJWS0sY9NpFCWvXpKDEfhBC80WtWn+TY=";
+      hash = "sha256-tjZXyGvNzmNFNnF7JBVGTae5RO8JE0y5bpCz3IrQQ+s=";
     };
   };
 }
