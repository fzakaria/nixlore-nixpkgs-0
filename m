From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.hdf5plugin: cleanup
Date: Fri, 26 Jun 2026 14:08:46 +0000
Message-ID: <535689.patch.6bcd43b07b1e@nixpkgs.nixlore.dev>
In-Reply-To: <535689@nixpkgs.nixlore.dev>
References: <535689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535689/commits/6bcd43b07b1eec7c8d1d5486e2fa76de1fff5dcd
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/hdf5plugin/default.nix     | 21 +++++++++++--------
 1 file changed, 12 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/hdf5plugin/default.nix b/pkgs/development/python-modules/hdf5plugin/default.nix
index a52e339e0630..9ca355a34d2c 100644
--- a/pkgs/development/python-modules/hdf5plugin/default.nix
+++ b/pkgs/development/python-modules/hdf5plugin/default.nix
@@ -90,17 +90,20 @@ buildPythonPackage (finalAttrs: {
     mkdir src/hdf5plugin/plugins
 
     mkdir -p pkg-config
+    export PKG_CONFIG_PATH="$PWD/pkg-config''${PKG_CONFIG_PATH:+:$PKG_CONFIG_PATH}"
+
+    # add expected alias for bzip2
     ln -s ${lib.getDev bzip2}/lib/pkgconfig/bzip2.pc pkg-config/bz2.pc
+
     # zfp ships only a CMake config; synthesise the pkg-config module hdf5plugin probes for
-    {
-      echo "includedir=${lib.getDev zfp'}/include"
-      echo "Name: zfp"
-      echo "Version: ${zfp'.version}"
-      echo "Description: zfp"
-      echo "Libs: -L${lib.getLib zfp'}/lib -lzfp"
-      echo "Cflags: -I${lib.getDev zfp'}/include"
-    } > pkg-config/zfp.pc
-    export PKG_CONFIG_PATH="$PWD/pkg-config''${PKG_CONFIG_PATH:+:$PKG_CONFIG_PATH}"
+    cat >pkg-config/zfp.pc <<EOF
+    includedir=${lib.getDev zfp'}/include
+    Name: zfp
+    Version: ${zfp'.version}
+    Description: zfp
+    Libs: -L${lib.getLib zfp'}/lib -lzfp
+    Cflags: -I${lib.getDev zfp'}/include
+    EOF
   '';
 
   meta = {
