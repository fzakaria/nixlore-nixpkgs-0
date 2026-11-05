From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] blender: move OptiX license to itself
Date: Thu, 05 Nov 2026 03:48:44 +0000
Message-ID: <583448.patch.c2d948d2d973@nixpkgs.nixlore.dev>
In-Reply-To: <583448@nixpkgs.nixlore.dev>
References: <583448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583448/commits/c2d948d2d973b5dd4758371f98f8349bbb96ba1b
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rather than overloading the Blender license with the NVIDIA license, put
the actual correct license on the OptiX headers; all other CUDA
dependencies already have the correct headers.

This, IMO, better matches reality and how other derivations with unfree
dependencies become unfree.

Change the `name` to something non-generic to ease unfree allow-listing
by package name in Nixpkgs config.
---
 pkgs/by-name/bl/blender/package.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bl/blender/package.nix b/pkgs/by-name/bl/blender/package.nix
index b58895ff4098..18011aa1771b 100644
--- a/pkgs/by-name/bl/blender/package.nix
+++ b/pkgs/by-name/bl/blender/package.nix
@@ -123,10 +123,19 @@ let
 
   # See build_files/config/pipeline_config.yaml in upstream source for version
   optix = fetchFromGitHub {
+    name = "optix-dev-source";
     owner = "NVIDIA";
     repo = "optix-dev";
     tag = "v8.0.0";
     hash = "sha256-SXkXZHzQH8JOkXypjjxNvT/lUlWZkCuhh6hNCHE7FkY=";
+
+    meta.license = {
+      shortName = "NVIDIA SDK EULA";
+      fullName = "SOFTWARE DEVELOPER KITS, SAMPLES AND TOOLS LICENSE AGREEMENT";
+      url = "https://developer.download.nvidia.com/designworks/DesignWorks_SDKs_Samples_Tools_License_distrib_use_rights_2017_06_13.pdf";
+      free = false;
+      redistributable = true;
+    };
   };
 in
 
@@ -549,8 +558,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "3D Creation/Animation/Publishing System";
     homepage = "https://www.blender.org";
-    # OptiX, enabled with cudaSupport, is non-free.
-    license = with lib.licenses; [ gpl2Plus ] ++ lib.optional cudaSupport nvidiaCudaRedist;
+    license = with lib.licenses; [ gpl2Plus ];
     donationPage = "https://fund.blender.org/";
 
     platforms = [
