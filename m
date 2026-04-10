From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 42/59] octavePackages.octclip: migrate to by-name
Date: Fri, 10 Apr 2026 00:41:03 +0000
Message-ID: <508480.patch.51f6365d2325@nixpkgs.nixlore.dev>
In-Reply-To: <508480@nixpkgs.nixlore.dev>
References: <508480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508480/commits/51f6365d232593967cd99e68967f1fd257458345
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/oc/octclip/package.nix            | 32 +++++++++++++++++++
 .../octave-modules/octclip/default.nix        | 32 -------------------
 pkgs/top-level/octave-packages.nix            |  2 --
 3 files changed, 32 insertions(+), 34 deletions(-)
 create mode 100644 pkgs/development/octave-modules/by-name/oc/octclip/package.nix
 delete mode 100644 pkgs/development/octave-modules/octclip/default.nix

diff --git a/pkgs/development/octave-modules/by-name/oc/octclip/package.nix b/pkgs/development/octave-modules/by-name/oc/octclip/package.nix
new file mode 100644
index 000000000000..1b7f2b00e3ac
--- /dev/null
+++ b/pkgs/development/octave-modules/by-name/oc/octclip/package.nix
@@ -0,0 +1,32 @@
+{
+  buildOctavePackage,
+  lib,
+  fetchFromBitbucket,
+}:
+
+buildOctavePackage rec {
+  pname = "octclip";
+  version = "2.0.3";
+
+  src = fetchFromBitbucket {
+    owner = "jgpallero";
+    repo = pname;
+    rev = "OctCLIP-${version}";
+    sha256 = "sha256-gG2b8Ix6bzO6O7GRACE81JCVxfXW/+ZdfoniigAEq3g=";
+  };
+
+  # The only compilation problem is that no formatting specifier was provided
+  # for the error function. Because errorText is a string, I provide such a
+  # formatting specifier.
+  patchPhase = ''
+    sed -i s/"error(errorText)"/"error(\"%s\", errorText)"/g src/*.cc
+  '';
+
+  meta = {
+    name = "GNU Octave Clipping Polygons Tool";
+    homepage = "https://gnu-octave.github.io/packages/octclip/";
+    license = with lib.licenses; [ gpl3Plus ]; # modified BSD?
+    maintainers = with lib.maintainers; [ ravenjoad ];
+    description = "Perform boolean operations with polygons using the Greiner-Hormann algorithm";
+  };
+}
diff --git a/pkgs/development/octave-modules/octclip/default.nix b/pkgs/development/octave-modules/octclip/default.nix
deleted file mode 100644
index 1b7f2b00e3ac..000000000000
--- a/pkgs/development/octave-modules/octclip/default.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{
-  buildOctavePackage,
-  lib,
-  fetchFromBitbucket,
-}:
-
-buildOctavePackage rec {
-  pname = "octclip";
-  version = "2.0.3";
-
-  src = fetchFromBitbucket {
-    owner = "jgpallero";
-    repo = pname;
-    rev = "OctCLIP-${version}";
-    sha256 = "sha256-gG2b8Ix6bzO6O7GRACE81JCVxfXW/+ZdfoniigAEq3g=";
-  };
-
-  # The only compilation problem is that no formatting specifier was provided
-  # for the error function. Because errorText is a string, I provide such a
-  # formatting specifier.
-  patchPhase = ''
-    sed -i s/"error(errorText)"/"error(\"%s\", errorText)"/g src/*.cc
-  '';
-
-  meta = {
-    name = "GNU Octave Clipping Polygons Tool";
-    homepage = "https://gnu-octave.github.io/packages/octclip/";
-    license = with lib.licenses; [ gpl3Plus ]; # modified BSD?
-    maintainers = with lib.maintainers; [ ravenjoad ];
-    description = "Perform boolean operations with polygons using the Greiner-Hormann algorithm";
-  };
-}
diff --git a/pkgs/top-level/octave-packages.nix b/pkgs/top-level/octave-packages.nix
index 643c65ff6a45..1fc1f79478b8 100644
--- a/pkgs/top-level/octave-packages.nix
+++ b/pkgs/top-level/octave-packages.nix
@@ -73,8 +73,6 @@ makeScope newScope (
         inherit (pkgs) netcdf;
       };
 
-      octclip = callPackage ../development/octave-modules/octclip { };
-
       octproj = callPackage ../development/octave-modules/octproj { };
 
       optics = callPackage ../development/octave-modules/optics { };
