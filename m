From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] opencl-clang: adopt, remove darwin from platforms
Date: Fri, 05 Sep 2025 22:33:28 +0000
Message-ID: <440534.patch.026eb0d2518c@nixpkgs.nixlore.dev>
In-Reply-To: <440534@nixpkgs.nixlore.dev>
References: <440534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440534/commits/026eb0d2518ca1d2150e7e99e86ab6dcf4128928
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin was broken for a long time and I do not plan to support it in the
future.
---
 pkgs/by-name/op/opencl-clang/package.nix | 16 ++++------------
 1 file changed, 4 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/op/opencl-clang/package.nix b/pkgs/by-name/op/opencl-clang/package.nix
index 3b9157221eca..265d1c38d8dc 100644
--- a/pkgs/by-name/op/opencl-clang/package.nix
+++ b/pkgs/by-name/op/opencl-clang/package.nix
@@ -75,12 +75,6 @@ let
       # fix not be able to find clang from PATH
       substituteInPlace cl_headers/CMakeLists.txt \
         --replace-fail " NO_DEFAULT_PATH" ""
-    ''
-    + lib.optionalString stdenv.hostPlatform.isDarwin ''
-      # Uses linker flags that are not supported on Darwin.
-      sed -i -e '/SET_LINUX_EXPORTS_FILE/d' CMakeLists.txt
-      substituteInPlace CMakeLists.txt \
-        --replace-fail '-Wl,--no-undefined' ""
     '';
   };
 in
@@ -111,13 +105,11 @@ stdenv.mkDerivation {
 
   inherit passthru;
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/intel/opencl-clang/";
     description = "Clang wrapper library with an OpenCL-oriented API and the ability to compile OpenCL C kernels to SPIR-V modules";
-    license = licenses.ncsa;
-    maintainers = [ ];
-    platforms = platforms.all;
-    # error: invalid value 'CL3.0' in '-cl-std=CL3.0'
-    broken = stdenv.hostPlatform.isDarwin;
+    license = lib.licenses.ncsa;
+    maintainers = [ lib.maintainers.SuperSandro2000 ];
+    platforms = lib.platforms.linux;
   };
 }
