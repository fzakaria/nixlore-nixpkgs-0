From: "Jacek Galowicz" <jacek@applicative.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] obs-studio-plugins.advanced-scene-switcher: fix build with cudaSupport
Date: Thu, 08 Oct 2026 17:27:35 +0000
Message-ID: <571804.patch.d3fa8d40e391@nixpkgs.nixlore.dev>
In-Reply-To: <571804@nixpkgs.nixlore.dev>
References: <571804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571804/commits/d3fa8d40e391d3d4291098d090cf3694e75ee6b5
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../obs-studio/plugins/advanced-scene-switcher/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/video/obs-studio/plugins/advanced-scene-switcher/package.nix b/pkgs/applications/video/obs-studio/plugins/advanced-scene-switcher/package.nix
index a0255e3fc909..707f9316d157 100644
--- a/pkgs/applications/video/obs-studio/plugins/advanced-scene-switcher/package.nix
+++ b/pkgs/applications/video/obs-studio/plugins/advanced-scene-switcher/package.nix
@@ -4,6 +4,7 @@
   nix-update-script,
 
   cmake,
+  cudaPackages,
   ninja,
 
   alsa-lib,
@@ -49,7 +50,8 @@ stdenv.mkDerivation rec {
     cmake
     ninja
     pkg-config
-  ];
+  ]
+  ++ lib.optionals opencv.cudaSupport [ cudaPackages.cuda_nvcc ];
 
   buildInputs = [
     alsa-lib
@@ -66,7 +68,8 @@ stdenv.mkDerivation rec {
     websocketpp
     libxscrnsaver
     libusb1
-  ];
+  ]
+  ++ lib.optionals opencv.cudaSupport [ cudaPackages.cuda_cudart ];
 
   dontWrapQtApps = true;
 
