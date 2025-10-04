From: "mksafavi" <mksafavi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] blender: set openvdb python module path
Date: Sat, 04 Oct 2025 10:51:48 +0000
Message-ID: <448512.patch.b76d65cfec1b@nixpkgs.nixlore.dev>
In-Reply-To: <448512@nixpkgs.nixlore.dev>
References: <448512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448512/commits/b76d65cfec1bd570d8d86b5ba7c68f0100277183
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/blender/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/bl/blender/package.nix b/pkgs/by-name/bl/blender/package.nix
index dc4f903ade7f..f64e891609d1 100644
--- a/pkgs/by-name/bl/blender/package.nix
+++ b/pkgs/by-name/bl/blender/package.nix
@@ -125,6 +125,12 @@ stdenv'.mkDerivation (finalAttrs: {
   };
 
   postPatch =
+    ''
+      substituteInPlace source/creator/CMakeLists.txt \
+        --replace-fail '${"$"}{LIBDIR}/python/lib/python${"$"}{PYTHON_VERSION}/site-packages/${"$"}{_openvdb_filename}' \
+        '${openvdb}/${python3Packages.python.sitePackages}/${"$"}{_openvdb_filename}'
+      cat source/creator/CMakeLists.txt
+    '' +
     (lib.optionalString stdenv.hostPlatform.isDarwin ''
       : > build_files/cmake/platform/platform_apple_xcode.cmake
       substituteInPlace source/creator/CMakeLists.txt \
