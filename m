From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 068/100] cudaPackages.nsight_compute: fixup for SBSA aarch64-linux
Date: Sun, 10 Aug 2025 11:52:49 +0000
Message-ID: <432504.patch.ae8258de8aea@nixpkgs.nixlore.dev>
In-Reply-To: <432504@nixpkgs.nixlore.dev>
References: <432504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432504/commits/ae8258de8aeac116e1db798d2099833ee5778953
X-GitHub-Login: Sean-on-Git
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Connor Baker <ConnorBaker01@gmail.com>
(cherry picked from commit 542236f51bdad76be62081e77add577da29f4e8e)
---
 .../development/cuda-modules/_cuda/fixups/nsight_compute.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/cuda-modules/_cuda/fixups/nsight_compute.nix b/pkgs/development/cuda-modules/_cuda/fixups/nsight_compute.nix
index eb800b47da0d..2a1620daea8a 100644
--- a/pkgs/development/cuda-modules/_cuda/fixups/nsight_compute.nix
+++ b/pkgs/development/cuda-modules/_cuda/fixups/nsight_compute.nix
@@ -27,8 +27,7 @@ let
   inherit (qt) wrapQtAppsHook qtwebview;
   archDir =
     {
-      aarch64-linux =
-        "linux-" + (if flags.isJetsonBuild then "v4l_l4t" else "linux-desktop") + "-t210-a64";
+      aarch64-linux = "linux-" + (if flags.isJetsonBuild then "v4l_l4t" else "desktop") + "-t210-a64";
       x86_64-linux = "linux-desktop-glibc_2_11_3-x64";
     }
     .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
@@ -44,7 +43,7 @@ in
       (qt6.qtwebengine or qt6.full)
       rdma-core
     ]
-    ++ lib.optionals (cudaMajorMinorVersion == "12.0" && flags.isJetsonBuild) [
+    ++ lib.optionals (cudaMajorMinorVersion == "12.0" && stdenv.hostPlatform.isAarch64) [
       libjpeg8
     ]
     ++ lib.optionals (cudaAtLeast "12.1" && cudaOlder "12.4") [
