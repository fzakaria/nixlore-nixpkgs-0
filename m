From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.warp-lang: correct hashes for CUDA 13
Date: Sat, 06 Sep 2025 20:18:24 +0000
Message-ID: <440762.patch.73ab573a4121@nixpkgs.nixlore.dev>
In-Reply-To: <440762@nixpkgs.nixlore.dev>
References: <440762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440762/commits/73ab573a41210ade0e933be7c1181c911fb76685
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Connor Baker <ConnorBaker01@gmail.com>
---
 .../python-modules/warp-lang/default.nix           | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/warp-lang/default.nix b/pkgs/development/python-modules/warp-lang/default.nix
index 44e418a13aaa..8740e7ec96c1 100644
--- a/pkgs/development/python-modules/warp-lang/default.nix
+++ b/pkgs/development/python-modules/warp-lang/default.nix
@@ -52,7 +52,7 @@ let
 
     src =
       let
-        baseURL = "https://developer.download.nvidia.com/compute/cublasdx/redist/cublasdx";
+        baseURL = "https://developer.nvidia.com/downloads/compute/cublasdx/redist/cublasdx";
         cudaMajorVersion = cudaPackages.cudaMajorVersion; # only 12, 13 supported
         cudaVersion = "${cudaMajorVersion}.0"; # URL example: ${baseURL}/cuda12/${name}-${version}-cuda12.0.zip
         name = lib.concatStringsSep "-" [
@@ -65,8 +65,14 @@ let
 
         # nix-hash --type sha256 --to-sri $(nix-prefetch-url "https://...")
         hashes = {
-          aarch64-linux = "sha256-d/aBC+zU2ciaw3isv33iuviXYaLGLdVDdzynGk9SFck=";
-          x86_64-linux = "sha256-CHIH0s4SnA67COtHBkwVCajW/3f0VxNBmuDLXy4LFIg=";
+          "12" = {
+            aarch64-linux = "sha256-d/aBC+zU2ciaw3isv33iuviXYaLGLdVDdzynGk9SFck=";
+            x86_64-linux = "sha256-CHIH0s4SnA67COtHBkwVCajW/3f0VxNBmuDLXy4LFIg=";
+          };
+          "13" = {
+            aarch64-linux = "sha256-TetJbMts8tpmj5PV4+jpnUHMcooDrXUEKL3aGWqilKI=";
+            x86_64-linux = "sha256-wLJLbRpQWa6QEm8ibm1gxt3mXvkWvu0vEzpnqTIvE1M=";
+          };
         };
       in
       lib.mapNullable (
@@ -75,7 +81,7 @@ let
           inherit hash name;
           url = "${baseURL}/cuda${cudaMajorVersion}/${name}.tar.gz";
         }
-      ) (hashes.${effectiveStdenv.hostPlatform.system} or null);
+      ) (hashes.${cudaMajorVersion}.${effectiveStdenv.hostPlatform.system} or null);
 
     dontUnpack = true;
     dontConfigure = true;
