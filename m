From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/30] rPackages: add more empty list default logic
Date: Wed, 12 Aug 2026 22:46:10 +0000
Message-ID: <552051.patch.16eadf108d62@nixpkgs.nixlore.dev>
In-Reply-To: <552051@nixpkgs.nixlore.dev>
References: <552051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552051/commits/16eadf108d624aec5153e451ebd0ec91a138b3ae
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 28 ++++++++++++--------------
 1 file changed, 13 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index fdbbec213fce..92262c74d37f 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -140,7 +140,7 @@ let
   #
   # {
   #   foo = old.foo.overrideAttrs (attrs: {
-  #     nativeBuildInputs = attrs.nativeBuildInputs ++ [ pkgs.bar ];
+  #     nativeBuildInputs = (attrs.nativeBuildInputs or [ ]) ++ [ pkgs.bar ];
   #   });
   # }
   overrideNativeBuildInputs =
@@ -148,7 +148,7 @@ let
     lib.mapAttrs (
       name: value:
       (builtins.getAttr name old).overrideAttrs (attrs: {
-        nativeBuildInputs = attrs.nativeBuildInputs ++ value;
+        nativeBuildInputs = (attrs.nativeBuildInputs or [ ]) ++ value;
       })
     ) overrides;
 
@@ -163,7 +163,7 @@ let
   #
   # {
   #   foo = old.foo.overrideAttrs (attrs: {
-  #     buildInputs = attrs.buildInputs ++ [ pkgs.bar ];
+  #     buildInputs = (attrs.buildInputs or [ ]) ++ [ pkgs.bar ];
   #   });
   # }
   overrideBuildInputs =
@@ -171,7 +171,7 @@ let
     lib.mapAttrs (
       name: value:
       (builtins.getAttr name old).overrideAttrs (attrs: {
-        buildInputs = attrs.buildInputs ++ value;
+        buildInputs = (attrs.buildInputs or [ ]) ++ value;
       })
     ) overrides;
 
@@ -209,7 +209,6 @@ let
   #
   # {
   #   foo = old.foo.overrideAttrs (attrs: {
-  #     nativeBuildInputs = attrs.nativeBuildInputs ++ [ self.bar ];
   #     propagatedBuildInputs = attrs.propagatedBuildInputs ++ [ self.bar ];
   #   });
   # }
@@ -218,7 +217,6 @@ let
     lib.mapAttrs (
       name: value:
       (builtins.getAttr name old).overrideAttrs (attrs: {
-        nativeBuildInputs = (attrs.nativeBuildInputs or [ ]) ++ value;
         propagatedBuildInputs = (attrs.propagatedBuildInputs or [ ]) ++ value;
       })
     ) overrides;
@@ -2191,15 +2189,15 @@ let
     Rhdf5lib =
       let
         hdf5 = pkgs.hdf5.overrideAttrs (attrs: {
-          cmakeFlags = attrs.cmakeFlags ++ [ "-DHDF5_ENABLE_ROS3_VFD:BOOL=TRUE" ];
-          buildInputs = attrs.buildInputs ++ [ pkgs.curl ];
-          postInstall = attrs.postInstall or "" + ''
+          cmakeFlags = (attrs.cmakeFlags or [ ]) ++ [ "-DHDF5_ENABLE_ROS3_VFD:BOOL=TRUE" ];
+          buildInputs = (attrs.buildInputs or [ ]) ++ [ pkgs.curl ];
+          postInstall = (attrs.postInstall or "") + ''
             cp src/libhdf5.settings $dev/lib
           '';
         });
       in
       old.Rhdf5lib.overrideAttrs (attrs: {
-        propagatedBuildInputs = attrs.propagatedBuildInputs ++ [
+        propagatedBuildInputs = (attrs.propagatedBuildInputs or [ ]) ++ [
           hdf5
           pkgs.libaec
         ];
@@ -2370,7 +2368,7 @@ let
       src = pkgs.arrow-cpp.src;
       name = "r-arrow-${pkgs.arrow-cpp.version}";
       prePatch = "cd r";
-      buildInputs = attrs.buildInputs ++ [
+      buildInputs = (attrs.buildInputs or [ ]) ++ [
         pkgs.arrow-cpp
       ];
     });
@@ -2441,7 +2439,7 @@ let
     });
 
     geojsonio = old.geojsonio.overrideAttrs (attrs: {
-      buildInputs = [ cacert ] ++ attrs.buildInputs;
+      buildInputs = (attrs.buildInputs or [ ]) ++ [ cacert ];
     });
 
     geomorph = old.geomorph.overrideAttrs (attrs: {
@@ -2483,8 +2481,8 @@ let
     });
 
     hdf5r = old.hdf5r.overrideAttrs (attrs: {
-      nativeBuildInputs = attrs.nativeBuildInputs ++ [ new.Rhdf5lib.hdf5 ];
-      buildInputs = attrs.buildInputs ++ [ new.Rhdf5lib.hdf5 ];
+      nativeBuildInputs = (attrs.nativeBuildInputs or [ ]) ++ [ new.Rhdf5lib.hdf5 ];
+      buildInputs = (attrs.buildInputs or [ ]) ++ [ new.Rhdf5lib.hdf5 ];
     });
 
     immunotation =
@@ -2616,7 +2614,7 @@ let
         });
       in
       old.opencv.overrideAttrs (attrs: {
-        buildInputs = attrs.buildInputs ++ [ opencvGtk ];
+        buildInputs = (attrs.buildInputs or [ ]) ++ [ opencvGtk ];
       });
 
     openssl = old.openssl.overrideAttrs (attrs: {
