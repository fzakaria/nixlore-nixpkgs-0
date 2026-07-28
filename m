From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apriltag: fix cuda build
Date: Tue, 28 Jul 2026 20:54:55 +0000
Message-ID: <546825.patch.ae44949c64e0@nixpkgs.nixlore.dev>
In-Reply-To: <546825@nixpkgs.nixlore.dev>
References: <546825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546825/commits/ae44949c64e03b8d49ca43142ca00b4938fb9cbd
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should these just go in the opencv4 propagated inputs instead? Unsure.

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ap/apriltag/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ap/apriltag/package.nix b/pkgs/by-name/ap/apriltag/package.nix
index b8f302fe1d56..1313b61889e1 100644
--- a/pkgs/by-name/ap/apriltag/package.nix
+++ b/pkgs/by-name/ap/apriltag/package.nix
@@ -1,9 +1,12 @@
 {
+  config,
   lib,
   stdenv,
   fetchFromGitHub,
   cmake,
   python3Packages,
+  cudaSupport ? config.cudaSupport,
+  cudaPackages,
   nix-update-script,
 }:
 
@@ -25,9 +28,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     cmake
-  ];
+  ]
+  ++ lib.optionals cudaSupport [ cudaPackages.cuda_nvcc ];
 
-  buildInputs = [ opencv4WithGtk ];
+  buildInputs = [ opencv4WithGtk ] ++ lib.optionals cudaSupport [ cudaPackages.cuda_cudart ];
 
   cmakeFlags = [ (lib.cmakeBool "BUILD_EXAMPLES" true) ];
 
