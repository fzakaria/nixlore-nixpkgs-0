From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/40] tetgen: move to by-name
Date: Thu, 21 Aug 2025 16:51:53 +0000
Message-ID: <435614.patch.5226c75abcbe@nixpkgs.nixlore.dev>
In-Reply-To: <435614@nixpkgs.nixlore.dev>
References: <435614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435614/commits/5226c75abcbea4acd0567b72a64a58169f53c92e
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/geometry/tetgen/default.nix       | 37 -------------------
 pkgs/by-name/te/tetgen/package.nix            | 37 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 37 insertions(+), 39 deletions(-)
 delete mode 100644 pkgs/applications/science/geometry/tetgen/default.nix
 create mode 100644 pkgs/by-name/te/tetgen/package.nix

diff --git a/pkgs/applications/science/geometry/tetgen/default.nix b/pkgs/applications/science/geometry/tetgen/default.nix
deleted file mode 100644
index 56b6bcbe9297..000000000000
--- a/pkgs/applications/science/geometry/tetgen/default.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  cmake,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "tetgen";
-  version = "1.6.0";
-
-  src = fetchurl {
-    url = "http://wias-berlin.de/software/tetgen/1.5/src/tetgen${version}.tar.gz";
-    sha256 = "sha256-h7XmHr06Rx/E8s3XEkwrEd1mOfT+sflBpdL1EQ0Fzjk=";
-  };
-
-  nativeBuildInputs = [ cmake ];
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/{bin,lib,include}
-    cp tetgen $out/bin
-    cp libtet.a $out/lib
-    cp ../tetgen.{cxx,h} $out/include
-
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "Quality Tetrahedral Mesh Generator and 3D Delaunay Triangulator";
-    mainProgram = "tetgen";
-    homepage = "http://tetgen.org/";
-    license = lib.licenses.agpl3Plus;
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/by-name/te/tetgen/package.nix b/pkgs/by-name/te/tetgen/package.nix
new file mode 100644
index 000000000000..56b6bcbe9297
--- /dev/null
+++ b/pkgs/by-name/te/tetgen/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  cmake,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "tetgen";
+  version = "1.6.0";
+
+  src = fetchurl {
+    url = "http://wias-berlin.de/software/tetgen/1.5/src/tetgen${version}.tar.gz";
+    sha256 = "sha256-h7XmHr06Rx/E8s3XEkwrEd1mOfT+sflBpdL1EQ0Fzjk=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/{bin,lib,include}
+    cp tetgen $out/bin
+    cp libtet.a $out/lib
+    cp ../tetgen.{cxx,h} $out/include
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Quality Tetrahedral Mesh Generator and 3D Delaunay Triangulator";
+    mainProgram = "tetgen";
+    homepage = "http://tetgen.org/";
+    license = lib.licenses.agpl3Plus;
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 423e99246a36..28e8636f4dbf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14757,8 +14757,6 @@ with pkgs;
 
   ### SCIENCE/GEOMETRY
 
-  tetgen = callPackage ../applications/science/geometry/tetgen { }; # AGPL3+
-
   ### SCIENCE/BENCHMARK
 
   ### SCIENCE/BIOLOGY
