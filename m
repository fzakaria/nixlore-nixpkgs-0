From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] opensubdiv: backport fix for CUDA 13 build
Date: Tue, 22 Sep 2026 15:24:30 +0000
Message-ID: <565893.patch.504b1b019aef@nixpkgs.nixlore.dev>
In-Reply-To: <565893@nixpkgs.nixlore.dev>
References: <565893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565893/commits/504b1b019aef8af68dd45ade2c3872006aa65e2a
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/PixarAnimationStudios/OpenSubdiv/pull/1378
---
 pkgs/by-name/op/opensubdiv/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/op/opensubdiv/package.nix b/pkgs/by-name/op/opensubdiv/package.nix
index 4d0b97fa3b2d..384f32508399 100644
--- a/pkgs/by-name/op/opensubdiv/package.nix
+++ b/pkgs/by-name/op/opensubdiv/package.nix
@@ -3,6 +3,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch2,
   cmake,
   pkg-config,
   libxxf86vm,
@@ -70,6 +71,12 @@ stdenv.mkDerivation (finalAttrs: {
   patches = [
     # Prevent CMake from generating a redundant nested path like /nix/store/.../nix/store/...
     ./cmake-config.patch
+
+    (fetchpatch2 {
+      # https://github.com/PixarAnimationStudios/OpenSubdiv/pull/1378
+      url = "https://github.com/PixarAnimationStudios/OpenSubdiv/commit/cb1b2378c8fb370b4cc9b71079473145fed6ae35.patch?full_index=1";
+      hash = "sha256-i3dJnAVBctwqAUPB2Qu9xB+Ehjj7r3kT8KPL75KiwFY=";
+    })
   ];
 
   # It's important to set OSD_CUDA_NVCC_FLAGS,
