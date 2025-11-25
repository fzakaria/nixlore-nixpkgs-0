From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] xpra: add cuda_cudart when building with NVENC
Date: Tue, 25 Nov 2025 20:12:12 +0000
Message-ID: <465047.patch.181478639f06@nixpkgs.nixlore.dev>
In-Reply-To: <465047@nixpkgs.nixlore.dev>
References: <465047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465047/commits/181478639f066716c035720a18a43c8973b6cfaf
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

xpra's build runs nvcc on its CUDA kernels, which needs cuda_runtime.h.
It only found the header because pycuda propagated cuda_cudart, which
pycuda is about to stop doing.

Assisted-by: Claude Code (Claude Opus 5.5)
Signed-off-by: Connor Baker <ConnorBaker01@gmail.com>
---
 pkgs/by-name/xp/xpra/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/xp/xpra/package.nix b/pkgs/by-name/xp/xpra/package.nix
index 91405c6efe36..cdfbb960045b 100644
--- a/pkgs/by-name/xp/xpra/package.nix
+++ b/pkgs/by-name/xp/xpra/package.nix
@@ -189,6 +189,8 @@ effectiveBuildPythonApplication (finalAttrs: {
     systemdLibs
   ]
   ++ lib.optionals withNvenc [
+    # nvcc needs cuda_runtime.h to build xpra's CUDA kernels.
+    cudaPackages.cuda_cudart
     nvencHeaders
     nvjpegHeaders
   ];
