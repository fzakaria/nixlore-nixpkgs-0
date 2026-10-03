From: "Anund" <anundm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] intel-llvm: update to accept clr.localGpuTargets alongside clr.gpuTargets
Date: Sat, 03 Oct 2026 13:39:28 +0000
Message-ID: <569803.patch.b2cafebd3f0d@nixpkgs.nixlore.dev>
In-Reply-To: <569803@nixpkgs.nixlore.dev>
References: <569803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569803/commits/b2cafebd3f0d9821240973e062e02a38646e355b
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/intel-llvm/unified-runtime.nix | 4 ++--
 pkgs/by-name/in/intel-llvm/unwrapped.nix       | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/in/intel-llvm/unified-runtime.nix b/pkgs/by-name/in/intel-llvm/unified-runtime.nix
index 155cbd0073a0..2dc0fb4d6401 100644
--- a/pkgs/by-name/in/intel-llvm/unified-runtime.nix
+++ b/pkgs/by-name/in/intel-llvm/unified-runtime.nix
@@ -20,8 +20,8 @@
   filecheck,
   buildPackages,
   rocmPackages ? { },
-  rocmGpuTargets ? lib.optionalString (rocmPackages ? clr.gpuTargets) (
-    builtins.concatStringsSep ";" rocmPackages.clr.gpuTargets
+  rocmGpuTargets ? builtins.concatStringsSep ";" (
+    rocmPackages.clr.localGpuTargets or rocmPackages.clr.gpuTargets or [ ]
   ),
   cudaPackages ? { },
   intel-llvm-src,
diff --git a/pkgs/by-name/in/intel-llvm/unwrapped.nix b/pkgs/by-name/in/intel-llvm/unwrapped.nix
index 1278a29ac1d7..7ac0e4eded52 100644
--- a/pkgs/by-name/in/intel-llvm/unwrapped.nix
+++ b/pkgs/by-name/in/intel-llvm/unwrapped.nix
@@ -29,8 +29,8 @@
   wrapCC,
   graphviz-nox,
   rocmPackages ? { },
-  rocmGpuTargets ? lib.optionalString (rocmPackages ? clr.gpuTargets) (
-    builtins.concatStringsSep ";" rocmPackages.clr.gpuTargets
+  rocmGpuTargets ? builtins.concatStringsSep ";" (
+    rocmPackages.clr.localGpuTargets or rocmPackages.clr.gpuTargets or [ ]
   ),
   config,
   cudaSupport ? config.cudaSupport,
