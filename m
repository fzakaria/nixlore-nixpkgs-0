From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cudaPackages.tensorrt: don't remove win libs for 10.2
Date: Sat, 10 Jan 2026 03:25:41 +0000
Message-ID: <478619.patch.1f931d0673ec@nixpkgs.nixlore.dev>
In-Reply-To: <478619@nixpkgs.nixlore.dev>
References: <478619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478619/commits/1f931d0673ec312993904a06369f7770c80f4e46
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Connor Baker <ConnorBaker01@gmail.com>
---
 pkgs/development/cuda-modules/packages/tensorrt.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/cuda-modules/packages/tensorrt.nix b/pkgs/development/cuda-modules/packages/tensorrt.nix
index 745d590c03a5..4bb18b625afc 100644
--- a/pkgs/development/cuda-modules/packages/tensorrt.nix
+++ b/pkgs/development/cuda-modules/packages/tensorrt.nix
@@ -12,7 +12,7 @@
 let
   inherit (backendStdenv) cudaCapabilities hostRedistSystem;
   inherit (lib.lists) optionals;
-  inherit (lib.strings) concatStringsSep;
+  inherit (lib.strings) concatStringsSep optionalString;
 in
 buildRedist (
   finalAttrs:
@@ -133,7 +133,8 @@ buildRedist (
       moveToOutput data "''${!outputSamples:?}"
     ''
     # Remove the Windows library used for cross-compilation if it exists.
-    + ''
+    # NOTE: These are not removed for TensorRT 10.2 since the samples (and presumably others) try to load them.
+    + optionalString (lib.versions.majorMinor finalAttrs.version != "10.2") ''
       nixLog "removing any Windows libraries"
       for winLib in "''${!outputLib:?}/lib/"*_win*; do
         rm --verbose "$winLib"
