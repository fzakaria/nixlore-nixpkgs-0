From: "Tim Dortmann" <git@tdortman.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cudaPackages.nsight_compute: include necessary files
Date: Fri, 27 Mar 2026 13:50:45 +0000
Message-ID: <504109.patch.75b7fb44162c@nixpkgs.nixlore.dev>
In-Reply-To: <504109@nixpkgs.nixlore.dev>
References: <504109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504109/commits/75b7fb44162c58d44193e8216485db542a6f5835
X-GitHub-Login: tdortman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/cuda-modules/packages/nsight_compute.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/cuda-modules/packages/nsight_compute.nix b/pkgs/development/cuda-modules/packages/nsight_compute.nix
index 6f7f1d0772b2..a698bba65a8b 100644
--- a/pkgs/development/cuda-modules/packages/nsight_compute.nix
+++ b/pkgs/development/cuda-modules/packages/nsight_compute.nix
@@ -87,18 +87,19 @@ buildRedist (
     postInstall = ''
       moveToOutput 'ncu' "''${!outputBin}/bin"
       moveToOutput 'ncu-ui' "''${!outputBin}/bin"
-      moveToOutput 'host/${archDir}' "''${!outputBin}/bin"
-      moveToOutput 'target/${archDir}' "''${!outputBin}/bin"
+      moveToOutput 'host' "''${!outputBin}/bin"
+      moveToOutput 'target' "''${!outputBin}/bin"
+      moveToOutput 'sections' "''${!outputBin}/bin"
       wrapQtApp "''${!outputBin}/bin/host/${archDir}/ncu-ui.bin"
     ''
     # NOTE(@connorbaker): No idea what this platform is or how to patchelf for it.
     + lib.optionalString (flags.isJetsonBuild && cudaAtLeast "11.8" && cudaOlder "12.9") ''
       nixLog "Removing QNX 700 target directory for Jetson builds"
-      rm -rfv "''${!outputBin}/target/qnx-700-t210-a64"
+      rm -rfv "''${!outputBin}/bin/target/qnx-700-t210-a64"
     ''
     + lib.optionalString (flags.isJetsonBuild && cudaAtLeast "12.8") ''
       nixLog "Removing QNX 800 target directory for Jetson builds"
-      rm -rfv "''${!outputBin}/target/qnx-800-tegra-a64"
+      rm -rfv "''${!outputBin}/bin/target/qnx-800-tegra-a64"
     '';
 
     # lib needs libtiff.so.5, but nixpkgs provides libtiff.so.6
