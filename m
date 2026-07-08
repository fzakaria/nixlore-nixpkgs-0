From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/17] python3Packages.eigenpy: use jrl-cmakemodules docs helper
Date: Wed, 08 Jul 2026 09:35:28 +0000
Message-ID: <539525.patch.c6c59baed922@nixpkgs.nixlore.dev>
In-Reply-To: <539525@nixpkgs.nixlore.dev>
References: <539525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539525/commits/c6c59baed92292155ab67a35da4b9f92b134bf44
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/eigenpy/default.nix        | 22 ++++++-------------
 pkgs/top-level/python-packages.nix            |  4 +---
 2 files changed, 8 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/python-modules/eigenpy/default.nix b/pkgs/development/python-modules/eigenpy/default.nix
index 6d518ff7e734..b3eb184358af 100644
--- a/pkgs/development/python-modules/eigenpy/default.nix
+++ b/pkgs/development/python-modules/eigenpy/default.nix
@@ -3,22 +3,17 @@
 
   buildPythonPackage,
   fetchFromGitHub,
-  writableTmpDirAsHomeHook,
   fontconfig,
 
   # nativeBuildInputs
-  cmake,
-  doxygen,
-  graphviz,
-  pkg-config,
   scipy,
 
   # buildInputs
   boost,
+  jrl-cmakemodules,
 
   # propagatedBuildInputs
   eigen,
-  jrl-cmakemodules,
   numpy,
 }:
 
@@ -40,7 +35,7 @@ buildPythonPackage rec {
     "out"
   ];
 
-  cmakeFlags = [
+  cmakeFlags = jrl-cmakemodules.docsCmakeFlags ++ [
     "-DINSTALL_DOCUMENTATION=ON"
     "-DBUILD_TESTING=ON"
     "-DBUILD_TESTING_SCIPY=ON"
@@ -51,20 +46,17 @@ buildPythonPackage rec {
   # Fontconfig error: Cannot load default config file: No such file: (null)
   env.FONTCONFIG_FILE = "${fontconfig.out}/etc/fonts/fonts.conf";
 
-  nativeBuildInputs = [
-    cmake
-    doxygen
-    graphviz
-    pkg-config
+  nativeBuildInputs = jrl-cmakemodules.docsNativeBuildInputs ++ [
     scipy
-    writableTmpDirAsHomeHook
   ];
 
-  buildInputs = [ boost ];
+  buildInputs = [
+    boost
+    jrl-cmakemodules
+  ];
 
   propagatedBuildInputs = [
     eigen
-    jrl-cmakemodules
     numpy
   ];
 
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0eb091aac18b..3dfda489c1eb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5343,9 +5343,7 @@ self: super: with self; {
 
   eheimdigital = callPackage ../development/python-modules/eheimdigital { };
 
-  eigenpy = callPackage ../development/python-modules/eigenpy {
-    inherit (pkgs) graphviz; # need the `dot` program, not the python module
-  };
+  eigenpy = callPackage ../development/python-modules/eigenpy { };
 
   einops = callPackage ../development/python-modules/einops { };
 
