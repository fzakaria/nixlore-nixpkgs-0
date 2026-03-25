From: "lassulus" <git@lassul.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] openmodelica: fix library discovery, wrap omc
Date: Wed, 25 Mar 2026 18:50:50 +0000
Message-ID: <503463.patch.bc93370c3e0a@nixpkgs.nixlore.dev>
In-Reply-To: <503463@nixpkgs.nixlore.dev>
References: <503463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503463/commits/bc93370c3e0ad4f8e4c6a8cfeb5365a9b1080762
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/openmodelica/combined/default.nix    | 31 ++++++++++---------
 .../openmodelica/mkderivation/default.nix     | 27 ++++++++--------
 2 files changed, 30 insertions(+), 28 deletions(-)

diff --git a/pkgs/applications/science/misc/openmodelica/combined/default.nix b/pkgs/applications/science/misc/openmodelica/combined/default.nix
index 57dfa173cf59..f6a3540a656e 100644
--- a/pkgs/applications/science/misc/openmodelica/combined/default.nix
+++ b/pkgs/applications/science/misc/openmodelica/combined/default.nix
@@ -23,20 +23,23 @@ symlinkJoin {
   nativeBuildInputs = [ makeWrapper ];
 
   postBuild = ''
-    wrapProgram $out/bin/OMEdit \
-      --prefix PATH : ${
-        lib.makeBinPath [
-          gnumake
-          stdenv.cc
-        ]
-      } \
-      --prefix LIBRARY_PATH : "${
-        lib.makeLibraryPath [
-          blas
-          lapack
-        ]
-      }" \
-      --set-default OPENMODELICALIBRARY "${openmodelica.omlibrary}/lib/omlibrary"
+    for prog in $out/bin/omc $out/bin/OMEdit; do
+      test -e "$prog" || continue
+      wrapProgram "$prog" \
+        --prefix PATH : ${
+          lib.makeBinPath [
+            gnumake
+            stdenv.cc
+          ]
+        } \
+        --prefix LIBRARY_PATH : "${
+          lib.makeLibraryPath [
+            blas
+            lapack
+          ]
+        }" \
+        --set-default OPENMODELICALIBRARY "${openmodelica.omlibrary}/.openmodelica/libraries"
+    done
   '';
 
   meta = {
diff --git a/pkgs/applications/science/misc/openmodelica/mkderivation/default.nix b/pkgs/applications/science/misc/openmodelica/mkderivation/default.nix
index e9e4d05d793c..0ea3836936bf 100644
--- a/pkgs/applications/science/misc/openmodelica/mkderivation/default.nix
+++ b/pkgs/applications/science/misc/openmodelica/mkderivation/default.nix
@@ -60,20 +60,19 @@ let
   omdir = getAttrDef "omdir" pkg.pname pkg;
 
   # Simple to to m4 configuration scripts
-  postPatch =
-    ''
-      sed -i '/OM_USE_CCACHE/s|ON|OFF|g' CMakeLists.txt
-      #patch refs to $HOME and patch out the check against MODELICAPATH
-      #these must be done in omc rather than omlibrary since omc contains PackageManagement.mo
-      sed -i OMCompiler/Compiler/Script/PackageManagement.mo -e '
-        s|listMember(userLibraries.*|true then|g
-        s|getInstallationCachePath()|getCachePath()|g
-      '
-    ''
-    + lib.optionalString ifDeps ''
-      sed -i ''$(find -name omhome.m4) -e 's|if test ! -z "$USINGPRESETBUILDDIR"|if test ! -z "$USINGPRESETBUILDDIR" -a -z "$OMHOME"|'
-    ''
-    + appendByAttr "postPatch" "\n" pkg;
+  postPatch = ''
+    sed -i '/OM_USE_CCACHE/s|ON|OFF|g' CMakeLists.txt
+    #patch refs to $HOME and patch out the check against MODELICAPATH
+    #these must be done in omc rather than omlibrary since omc contains PackageManagement.mo
+    sed -i OMCompiler/Compiler/Script/PackageManagement.mo -e '
+      s|listMember(userLibraries.*|true then|g
+      s|getInstallationCachePath()|getCachePath()|g
+    '
+  ''
+  + lib.optionalString ifDeps ''
+    sed -i ''$(find -name omhome.m4) -e 's|if test ! -z "$USINGPRESETBUILDDIR"|if test ! -z "$USINGPRESETBUILDDIR" -a -z "$OMHOME"|'
+  ''
+  + appendByAttr "postPatch" "\n" pkg;
 
   # Update shebangs in the scripts before running configuration.
   preAutoreconf = "patchShebangs --build common" + appendByAttr "preAutoreconf" "\n" pkg;
