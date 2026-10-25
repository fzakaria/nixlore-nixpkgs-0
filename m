From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocmModule.miopen: disable composable_kernel when it is marked broken
Date: Sun, 25 Oct 2026 21:13:28 +0000
Message-ID: <578981.patch.2cea65cf0fb7@nixpkgs.nixlore.dev>
In-Reply-To: <578981@nixpkgs.nixlore.dev>
References: <578981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578981/commits/2cea65cf0fb71074a2dcbd95d0301e1a682c9e67
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested with gfx1102/gfx1103
---
 pkgs/development/rocm-modules/miopen/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/rocm-modules/miopen/default.nix b/pkgs/development/rocm-modules/miopen/default.nix
index 881b0a2bbbdf..f9e25ea64a0d 100644
--- a/pkgs/development/rocm-modules/miopen/default.nix
+++ b/pkgs/development/rocm-modules/miopen/default.nix
@@ -38,7 +38,8 @@
   gpuTargets ? clr.localGpuTargets or clr.gpuTargets,
   buildDocs ? false, # Needs internet because of rocm-docs-core
   buildTests ? false,
-  withComposableKernel ? true,
+  # composable_kernel only works with gfx9* targets
+  withComposableKernel ? !composable_kernel.meta.broken,
 }:
 
 let
