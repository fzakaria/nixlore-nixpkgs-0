From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.torch-bin: apply mkl root patch from source variant
Date: Sat, 26 Sep 2026 10:51:10 +0000
Message-ID: <567144.patch.c475fba93cd1@nixpkgs.nixlore.dev>
In-Reply-To: <567144@nixpkgs.nixlore.dev>
References: <567144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567144/commits/c475fba93cd1eb5b703283d82d159916388a0bf7
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes building torchcodec with torch-bin
---
 pkgs/development/python-modules/torch/bin/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/torch/bin/default.nix b/pkgs/development/python-modules/torch/bin/default.nix
index 2cf391ce2f24..a12c853714b0 100644
--- a/pkgs/development/python-modules/torch/bin/default.nix
+++ b/pkgs/development/python-modules/torch/bin/default.nix
@@ -134,6 +134,13 @@ buildPythonPackage {
   postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
     addAutoPatchelfSearchPath "$out/${python.sitePackages}/torch/lib"
 
+    # Any consumer that doesn't set MKL_ROOT (e.g. torchcodec) would fail RPATH_CHANGE at install time,
+    # as those paths collapse to /lib, /lib/intel64
+    (
+      cd $out/${python.sitePackages}/torch/share/cmake/Caffe2
+      patch -p2 < ${../source/disable-cmake-mkl-rpath.patch}
+    )
+
     mkdir -p "$cxxdev"
   '';
 
