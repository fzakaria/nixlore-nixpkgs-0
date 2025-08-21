From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/40] tetgen_1_4: move to by-name
Date: Thu, 21 Aug 2025 16:51:52 +0000
Message-ID: <435614.patch.f75522c6b9f0@nixpkgs.nixlore.dev>
In-Reply-To: <435614@nixpkgs.nixlore.dev>
References: <435614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435614/commits/f75522c6b9f06efe8da5d9fa896b94c923b70e94
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/geometry/tetgen/1.4.nix           | 28 -------------------
 pkgs/by-name/te/tetgen_1_4/package.nix        | 28 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 -
 3 files changed, 28 insertions(+), 29 deletions(-)
 delete mode 100644 pkgs/applications/science/geometry/tetgen/1.4.nix
 create mode 100644 pkgs/by-name/te/tetgen_1_4/package.nix

diff --git a/pkgs/applications/science/geometry/tetgen/1.4.nix b/pkgs/applications/science/geometry/tetgen/1.4.nix
deleted file mode 100644
index ab70e9b77e90..000000000000
--- a/pkgs/applications/science/geometry/tetgen/1.4.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "tetgen";
-  version = "1.4.3";
-
-  src = fetchurl {
-    url = "${meta.homepage}/files/tetgen${version}.tar.gz";
-    sha256 = "0d70vjqdapmy1ghlsxjlvl5z9yp310zw697bapc4zxmp0sxi29wm";
-  };
-
-  installPhase = ''
-    mkdir -p $out/bin
-    cp tetgen $out/bin
-  '';
-
-  meta = {
-    description = "Quality Tetrahedral Mesh Generator and 3D Delaunay Triangulator";
-    mainProgram = "tetgen";
-    homepage = "http://tetgen.org/";
-    license = lib.licenses.mit;
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/by-name/te/tetgen_1_4/package.nix b/pkgs/by-name/te/tetgen_1_4/package.nix
new file mode 100644
index 000000000000..ab70e9b77e90
--- /dev/null
+++ b/pkgs/by-name/te/tetgen_1_4/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "tetgen";
+  version = "1.4.3";
+
+  src = fetchurl {
+    url = "${meta.homepage}/files/tetgen${version}.tar.gz";
+    sha256 = "0d70vjqdapmy1ghlsxjlvl5z9yp310zw697bapc4zxmp0sxi29wm";
+  };
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp tetgen $out/bin
+  '';
+
+  meta = {
+    description = "Quality Tetrahedral Mesh Generator and 3D Delaunay Triangulator";
+    mainProgram = "tetgen";
+    homepage = "http://tetgen.org/";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 51bc88c8e523..423e99246a36 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14758,7 +14758,6 @@ with pkgs;
   ### SCIENCE/GEOMETRY
 
   tetgen = callPackage ../applications/science/geometry/tetgen { }; # AGPL3+
-  tetgen_1_4 = callPackage ../applications/science/geometry/tetgen/1.4.nix { }; # MIT
 
   ### SCIENCE/BENCHMARK
 
