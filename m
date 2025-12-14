From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python3Packages.graph-tool: enable GCC's link-time optimizer
Date: Sun, 14 Dec 2025 11:37:26 +0000
Message-ID: <470704.patch.f22dda918e81@nixpkgs.nixlore.dev>
In-Reply-To: <470704@nixpkgs.nixlore.dev>
References: <470704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470704/commits/f22dda918e8195fc71b5133764e77b03c038e36a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 04168995a12fae329946545583db648ae59171e9)
---
 .../python-modules/graph-tool/default.nix       | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/graph-tool/default.nix b/pkgs/development/python-modules/graph-tool/default.nix
index 48b5682e6c96..948522337165 100644
--- a/pkgs/development/python-modules/graph-tool/default.nix
+++ b/pkgs/development/python-modules/graph-tool/default.nix
@@ -59,11 +59,18 @@ buildPythonPackage rec {
         --replace-fail 'tput sgr0' :
     '';
 
-  configureFlags = lib.mapAttrsToList (lib.withFeatureAs true) {
-    boost-libdir = "${lib.getLib boost'}/lib";
-    cgal = lib.getDev cgal;
-    python-module-path = "$(out)/${python.sitePackages}";
-  };
+  configureFlags =
+    lib.mapAttrsToList (lib.withFeatureAs true) {
+      boost-libdir = "${lib.getLib boost'}/lib";
+      cgal = lib.getDev cgal;
+      python-module-path = "$(out)/${python.sitePackages}";
+    }
+    ++
+      lib.optionals stdenv.cc.isGNU
+        # enable GCC's link-time optimizer in order to reduce compilation time and memory usage during compilation
+        # https://graph-tool.skewed.de/installation.html#memory-requirements-for-compilation
+        # https://git.skewed.de/count0/graph-tool/-/issues/798#note_5626
+        [ "MOD_CXXFLAGS=-flto" ];
 
   enableParallelBuilding = true;
 
