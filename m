From: "agentelement" <agentelement@agentelement.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] rocmPackages: add gfx1151 to gpuTargets
Date: Fri, 05 Sep 2025 08:36:18 +0000
Message-ID: <440359.patch.8873d34b3bba@nixpkgs.nixlore.dev>
In-Reply-To: <440359@nixpkgs.nixlore.dev>
References: <440359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440359/commits/8873d34b3bbafde6f42f1068060604968ff05d92
X-GitHub-Login: AgentElement
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add support for the Strix Halo platform.
---
 pkgs/development/rocm-modules/6/clr/default.nix            | 1 +
 pkgs/development/rocm-modules/6/composable_kernel/base.nix | 1 +
 pkgs/development/rocm-modules/6/default.nix                | 1 +
 pkgs/development/rocm-modules/6/rocblas/default.nix        | 1 +
 pkgs/development/rocm-modules/6/rocsolver/default.nix      | 1 +
 5 files changed, 5 insertions(+)

diff --git a/pkgs/development/rocm-modules/6/clr/default.nix b/pkgs/development/rocm-modules/6/clr/default.nix
index 566863dec35c..11a8cd244743 100644
--- a/pkgs/development/rocm-modules/6/clr/default.nix
+++ b/pkgs/development/rocm-modules/6/clr/default.nix
@@ -236,6 +236,7 @@ stdenv.mkDerivation (finalAttrs: {
       "1100"
       "1101"
       "1102"
+      "1151" # Strix Halo
       "1200" # RX 9070
       "1201" # RX 9070 XT
     ] (target: "gfx${target}");
diff --git a/pkgs/development/rocm-modules/6/composable_kernel/base.nix b/pkgs/development/rocm-modules/6/composable_kernel/base.nix
index 251efb63946d..4964e4b02604 100644
--- a/pkgs/development/rocm-modules/6/composable_kernel/base.nix
+++ b/pkgs/development/rocm-modules/6/composable_kernel/base.nix
@@ -25,6 +25,7 @@
       "gfx1100"
       "gfx1101"
       "gfx1102"
+      "gfx1151"
       "gfx1200"
       "gfx1201"
     ]
diff --git a/pkgs/development/rocm-modules/6/default.nix b/pkgs/development/rocm-modules/6/default.nix
index a113ce0925ac..8f6893fc1823 100644
--- a/pkgs/development/rocm-modules/6/default.nix
+++ b/pkgs/development/rocm-modules/6/default.nix
@@ -497,6 +497,7 @@ outer
     "gfx1100"
     "gfx1101"
     "gfx1102"
+    "gfx1151"
   ];
   gfx12 = scopeForArches [
     "gfx1200"
diff --git a/pkgs/development/rocm-modules/6/rocblas/default.nix b/pkgs/development/rocm-modules/6/rocblas/default.nix
index 350e8bfc3fcf..b155bfebcc86 100644
--- a/pkgs/development/rocm-modules/6/rocblas/default.nix
+++ b/pkgs/development/rocm-modules/6/rocblas/default.nix
@@ -52,6 +52,7 @@
       "gfx1100"
       "gfx1101"
       "gfx1102"
+      "gfx1151"
       "gfx1200"
       "gfx1201"
     ]
diff --git a/pkgs/development/rocm-modules/6/rocsolver/default.nix b/pkgs/development/rocm-modules/6/rocsolver/default.nix
index b2f3764d2e0b..f5daea4de5db 100644
--- a/pkgs/development/rocm-modules/6/rocsolver/default.nix
+++ b/pkgs/development/rocm-modules/6/rocsolver/default.nix
@@ -27,6 +27,7 @@
       "gfx1100"
       "gfx1101"
       "gfx1102"
+      "gfx1151"
       "gfx1200"
       "gfx1201"
     ]
