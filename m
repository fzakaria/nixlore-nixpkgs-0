From: "randomizedcoder" <dave.seddon.ca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 75/78] torch: add hipfile for ROCm 10
Date: Tue, 27 Oct 2026 04:27:19 +0000
Message-ID: <579527.patch.c1fefece3226@nixpkgs.nixlore.dev>
In-Reply-To: <579527@nixpkgs.nixlore.dev>
References: <579527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579527/commits/c1fefece32267f7ac0f284d98de687af71409e97
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

torch 2.14's cmake/public/LoadHIP.cmake runs find_package(hipfile
REQUIRED) when ROCM_VERSION_DEV is 7.14 or later ("hipFile is Linux-only
and ships with ROCm 7.14 and later, where it is required"), so
configuring against ROCm 10.1 failed. Add rocmPackages.hipfile to
rocmtoolkit_joined, which torch's CMake searches and cxxdev propagates
to C++ consumers (OpenSplat, torchcodec), whose find_package(Torch) runs
the same LoadHIP. With hipfile found, USE_CUFILE stays on
(Dependencies.cmake turns it off only when hipfile is missing).

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/python-modules/torch/source/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/torch/source/default.nix b/pkgs/development/python-modules/torch/source/default.nix
index a2847430166f..a5892eedd6a5 100644
--- a/pkgs/development/python-modules/torch/source/default.nix
+++ b/pkgs/development/python-modules/torch/source/default.nix
@@ -245,6 +245,8 @@ let
         rocprofiler-sdk
         rocprofiler-sdk.dev
         amdsmi
+        # LoadHIP requires hipfile from ROCm 7.14 on
+        hipfile
       ]
       ++ lib.optionals (!vendorComposableKernel) [
         composable_kernel
