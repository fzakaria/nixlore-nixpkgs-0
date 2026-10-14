From: "randomizedcoder dave.seddon.ca@gmail.com" <dave.seddon.ca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/36] torchcodec: add libdrm for ROCm 10
Date: Wed, 14 Oct 2026 04:44:16 +0000
Message-ID: <573885.patch.f088acc651e3@nixpkgs.nixlore.dev>
In-Reply-To: <573885@nixpkgs.nixlore.dev>
References: <573885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573885/commits/f088acc651e3951691458bb5a50e682137ae56f7
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Like opensplat, torchcodec's find_package(Torch) pulls in ROCm 10's
rocm_smi-config.cmake, which runs pkg_check_modules(libdrm). pkg-config
was already a nativeBuildInput; add libdrm so libdrm.pc is found on
PKG_CONFIG_PATH.

Assisted-by: Claude Code (Claude Opus 4.8, Claude Fable 5.1)
---
 pkgs/development/python-modules/torchcodec/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/torchcodec/default.nix b/pkgs/development/python-modules/torchcodec/default.nix
index cd8934ea9992..65c3624fdb48 100644
--- a/pkgs/development/python-modules/torchcodec/default.nix
+++ b/pkgs/development/python-modules/torchcodec/default.nix
@@ -15,6 +15,7 @@
   libjpeg,
   libpng,
   libwebp,
+  libdrm,
 
   # build-system
   cmake,
@@ -113,7 +114,12 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
       libnpp # nppicc
       libnvjpeg # nvjpeg.h
     ]
-  );
+  )
+  ++ lib.optionals rocmSupport [
+    # find_package(Torch) -> Caffe2 LoadHIP -> find_package(rocm_smi), whose ROCm 10
+    # rocm_smi-config.cmake runs pkg_check_modules(libdrm), so libdrm.pc must be present.
+    libdrm
+  ];
 
   build-system = [
     cmake
