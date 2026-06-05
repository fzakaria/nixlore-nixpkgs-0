From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.tilelang: fix build on darwin
Date: Fri, 05 Jun 2026 09:06:41 +0000
Message-ID: <528303.patch.a539b20570be@nixpkgs.nixlore.dev>
In-Reply-To: <528303@nixpkgs.nixlore.dev>
References: <528303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528303/commits/a539b20570beeeec95ff45fd1d8e3a0cba35a8b8
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tilelang/default.nix       | 27 ++++++++++++++-----
 1 file changed, 21 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/tilelang/default.nix b/pkgs/development/python-modules/tilelang/default.nix
index 5c4e512954bd..b08b91d7bf40 100644
--- a/pkgs/development/python-modules/tilelang/default.nix
+++ b/pkgs/development/python-modules/tilelang/default.nix
@@ -66,6 +66,15 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
     # don't call git
     + ''
       sed -i '/def get_git_commit_id()/a\\    return None' version_provider.py
+    ''
+    # fix permissions for install_name_tool -id
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      substituteInPlace cmake/pypi-z3/FindZ3.cmake \
+        --replace-fail COPYONLY 'FILE_PERMISSIONS
+          OWNER_READ OWNER_WRITE OWNER_EXECUTE
+          GROUP_READ GROUP_WRITE GROUP_EXECUTE
+          WORLD_READ WORLD_WRITE WORLD_EXECUTE
+          COPYONLY'
     '';
 
   nativeBuildInputs = [
@@ -123,12 +132,18 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
     ];
   };
 
-  preFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
-    # libtvm_ffi.so
-    addAutoPatchelfSearchPath "${finalAttrs.passthru.apache-tvm-ffi}/${python.sitePackages}/tvm_ffi/lib"
-    # libz3.so.4.16
-    addAutoPatchelfSearchPath "${z3-solver.lib}/lib"
-  '';
+  preFixup =
+    lib.optionalString stdenv.hostPlatform.isLinux ''
+      # libtvm_ffi.so
+      addAutoPatchelfSearchPath "${finalAttrs.passthru.apache-tvm-ffi}/${python.sitePackages}/tvm_ffi/lib"
+      # libz3.so.4.16
+      addAutoPatchelfSearchPath "${z3-solver.lib}/lib"
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      # @rpath/libz3.dylib
+      install_name_tool -add_rpath "${z3-solver.lib}/lib" \
+        "$out/${python.sitePackages}/tilelang/lib/libtvm_compiler.dylib"
+    '';
 
   pythonImportsCheck = [ "tilelang" ];
 
