From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] openscad-unstable: use cmake functions
Date: Thu, 26 Nov 2026 19:48:22 +0000
Message-ID: <593792.patch.4d6d71745a71@nixpkgs.nixlore.dev>
In-Reply-To: <593792@nixpkgs.nixlore.dev>
References: <593792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593792/commits/4d6d71745a71392498a28bad29f2e9a6d3b42ab1
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openscad-unstable/package.nix | 25 +++++++++++--------
 1 file changed, 14 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/op/openscad-unstable/package.nix b/pkgs/by-name/op/openscad-unstable/package.nix
index 3aa56cc7c373..a9d31e52f073 100644
--- a/pkgs/by-name/op/openscad-unstable/package.nix
+++ b/pkgs/by-name/op/openscad-unstable/package.nix
@@ -119,25 +119,28 @@ clangStdenv.mkDerivation rec {
     libGLU
   ]
   ++ lib.optional clangStdenv.hostPlatform.isDarwin libsForQt5.qtmacextras;
+
   cmakeFlags = [
-    "-DEXPERIMENTAL=ON" # enable experimental options
-    "-DSNAPSHOT=ON" # nightly icons
-    "-DUSE_BUILTIN_OPENCSG=OFF"
-    "-DUSE_BUILTIN_MANIFOLD=OFF"
-    "-DUSE_BUILTIN_CLIPPER2=OFF"
+    (lib.cmakeBool "EXPERIMENTAL" true) # enable experimental options
+    (lib.cmakeBool "SNAPSHOT" true) # nightly icons
+    (lib.cmakeBool "USE_BUILTIN_OPENCSG" false)
+    (lib.cmakeBool "USE_BUILTIN_MANIFOLD" false)
+    (lib.cmakeBool "USE_BUILTIN_CLIPPER2" false)
     # Derive version from our unstable date
-    "-DOPENSCAD_VERSION='${builtins.replaceStrings [ "-" ] [ "." ] unstable_date}-unstable'"
-    "-DCMAKE_UNITY_BUILD=OFF" # broken compile with unity
+    (lib.cmakeFeature "OPENSCAD_VERSION" "${
+      builtins.replaceStrings [ "-" ] [ "." ] unstable_date
+    }-unstable")
+    (lib.cmakeBool "CMAKE_UNITY_BUILD" false) # broken compile with unity
     # IPO
-    "-DCMAKE_INTERPROCEDURAL_OPTIMIZATION=ON"
+    (lib.cmakeBool "CMAKE_INTERPROCEDURAL_OPTIMIZATION" true)
 
     # The sources enable this for only apple. We turn it off globally anyway to stay
     # consistent.
-    "-DUSE_QT6=OFF"
+    (lib.cmakeBool "USE_QT6" false)
 
     # For tests
-    "-DVENV_DIR=${python3withPackages}"
-    "-DVENV_BIN_PATH=${python3withPackages}/bin"
+    (lib.cmakeFeature "VENV_DIR" "${python3withPackages}")
+    (lib.cmakeFeature "VENV_BIN_PATH" "${python3withPackages}/bin")
   ];
 
   # tests rely on sysprof which is not available on darwin
