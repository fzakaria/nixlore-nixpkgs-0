From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 44/99] python3Packages.warp-lang: correct mathdx license
Date: Thu, 28 Aug 2025 00:24:04 +0000
Message-ID: <437723.patch.4d392118ea7e@nixpkgs.nixlore.dev>
In-Reply-To: <437723@nixpkgs.nixlore.dev>
References: <437723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437723/commits/4d392118ea7e00abe19993f7a2e95843f125db74
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Connor Baker <ConnorBaker01@gmail.com>
---
 pkgs/development/python-modules/warp-lang/default.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/warp-lang/default.nix b/pkgs/development/python-modules/warp-lang/default.nix
index cd521021b7f8..9de805812305 100644
--- a/pkgs/development/python-modules/warp-lang/default.nix
+++ b/pkgs/development/python-modules/warp-lang/default.nix
@@ -1,4 +1,5 @@
 {
+  _cuda,
   autoAddDriverRunpath,
   buildPythonPackage,
   config,
@@ -107,12 +108,7 @@ let
         # By downloading and using the software, you agree to fully
         # comply with the terms and conditions of the NVIDIA Software
         # License Agreement.
-        (
-          nvidiaCudaRedist
-          // {
-            url = "https://developer.download.nvidia.cn/compute/mathdx/License.txt";
-          }
-        )
+        _cuda.lib.licenses.math_sdk_sla
 
         # Some of the libmathdx routines were written by or derived
         # from code written by Meta Platforms, Inc. and affiliates and
