From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nvtopPackages.nvidia: honor config.cudaSupport
Date: Sun, 30 Aug 2026 23:56:28 +0000
Message-ID: <558199.patch.88f736316d03@nixpkgs.nixlore.dev>
In-Reply-To: <558199@nixpkgs.nixlore.dev>
References: <558199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558199/commits/88f736316d03eedbdbf4fcfafddfd9757265996d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/nvtop/build-nvtop.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/system/nvtop/build-nvtop.nix b/pkgs/tools/system/nvtop/build-nvtop.nix
index 86f194d97c55..3fadea5767ca 100644
--- a/pkgs/tools/system/nvtop/build-nvtop.nix
+++ b/pkgs/tools/system/nvtop/build-nvtop.nix
@@ -4,7 +4,9 @@
   fetchFromGitHub,
   cmake,
   gtest,
+  config,
   cudaPackages,
+  cudaSupport ? config.cudaSupport,
   libdrm,
   ncurses,
   versionCheckHook,
@@ -85,7 +87,7 @@ stdenv.mkDerivation (finalAttrs: {
     ncurses
   ]
   ++ lib.optional stdenv.hostPlatform.isLinux udev
-  ++ lib.optional nvidia cudaPackages.cuda_nvml_dev
+  ++ lib.optional (nvidia && cudaSupport) cudaPackages.cuda_nvml_dev
   ++ lib.optional needDrm libdrm;
 
   # this helps cmake to find <drm.h>
