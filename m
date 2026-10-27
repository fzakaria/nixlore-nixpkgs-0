From: "randomizedcoder" <dave.seddon.ca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] torchcodec: add libdrm for ROCm 10
Date: Tue, 27 Oct 2026 04:25:16 +0000
Message-ID: <579512.patch.37dd0ce00e0f@nixpkgs.nixlore.dev>
In-Reply-To: <579512@nixpkgs.nixlore.dev>
References: <579512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579512/commits/37dd0ce00e0fa9388389149e3b3a6a1b9565f581
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Like opensplat, torchcodec's find_package(Torch) pulls in ROCm 10's
rocm_smi-config.cmake, which runs pkg_check_modules(libdrm). pkg-config
was already a nativeBuildInput; add libdrm so libdrm.pc is found on
PKG_CONFIG_PATH.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/python-modules/torchcodec/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/torchcodec/default.nix b/pkgs/development/python-modules/torchcodec/default.nix
index 6519b2802cb1..62e3db3868d7 100644
--- a/pkgs/development/python-modules/torchcodec/default.nix
+++ b/pkgs/development/python-modules/torchcodec/default.nix
@@ -15,6 +15,7 @@
   libjpeg,
   libpng,
   libwebp,
+  libdrm,
 
   # build-system
   cmake,
@@ -112,7 +113,8 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
       libnpp # nppicc
       libnvjpeg # nvjpeg.h
     ]
-  );
+  )
+  ++ lib.optionals rocmSupport [ libdrm ];
 
   build-system = [
     cmake
