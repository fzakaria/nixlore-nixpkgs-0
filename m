From: "81reap" <prayag.bhakar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gpu-burn: fix build for Jetson with GCC 16
Date: Sun, 18 Oct 2026 02:52:33 +0000
Message-ID: <575472.patch.1fde2e8dab88@nixpkgs.nixlore.dev>
In-Reply-To: <575472@nixpkgs.nixlore.dev>
References: <575472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575472/commits/1fde2e8dab8878ba555ca947b35bb370ae89f628
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Jetson-only code path uses `std::stringstream` without including `<sstream>`. GCC 16 no longer includes it through other headers, so Jetson builds (like `cudaCapabilities = [ "8.7" ]` fail to compile.

Assisted-By: Claude Opus 5.5
---
 pkgs/by-name/gp/gpu-burn/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/gp/gpu-burn/package.nix b/pkgs/by-name/gp/gpu-burn/package.nix
index 5bd0b81d1878..f2bd1edc5209 100644
--- a/pkgs/by-name/gp/gpu-burn/package.nix
+++ b/pkgs/by-name/gp/gpu-burn/package.nix
@@ -37,6 +37,9 @@ backendStdenv.mkDerivation {
       --replace-fail \
         '#define COMPARE_KERNEL "compare.fatbin"' \
         '#define COMPARE_KERNEL "${placeholder "out"}/share/compare.fatbin"'
+    # The Jetson-only code path uses std::stringstream, which GCC 16 no longer pulls in through other headers.
+    substituteInPlace gpu_burn-drv.cpp \
+      --replace-fail '#include <regex>' $'#include <regex>\n#include <sstream>'
     substituteInPlace Makefile \
       --replace-fail \
         '${"\${CUDAPATH}/bin/nvcc"}' \
