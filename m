From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python3Packages.graph-tool: modernize
Date: Sun, 14 Dec 2025 11:37:25 +0000
Message-ID: <470704.patch.beffdb9dc695@nixpkgs.nixlore.dev>
In-Reply-To: <470704@nixpkgs.nixlore.dev>
References: <470704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470704/commits/beffdb9dc695f7251aa6fdb040f025b6c2eb34ca
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b88811668f3b3b658f7ad10134b22ceb24795b74)
---
 .../python-modules/graph-tool/default.nix     | 23 ++++++++++---------
 1 file changed, 12 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/graph-tool/default.nix b/pkgs/development/python-modules/graph-tool/default.nix
index 533a927ac410..48b5682e6c96 100644
--- a/pkgs/development/python-modules/graph-tool/default.nix
+++ b/pkgs/development/python-modules/graph-tool/default.nix
@@ -44,25 +44,26 @@ in
 buildPythonPackage rec {
   pname = "graph-tool";
   version = "2.98";
-  format = "other";
+  pyproject = false;
 
   src = fetchurl {
     url = "https://downloads.skewed.de/graph-tool/graph-tool-${version}.tar.bz2";
     hash = "sha256-7vGUi5N/XwQ3Se7nX+DG1+jwNlUdlF6dVeN4cLBsxSc=";
   };
 
-  postPatch = ''
+  postPatch =
     # remove error messages about tput during build process without adding ncurses
-    substituteInPlace configure \
-      --replace-fail 'tput setaf $1' : \
-      --replace-fail 'tput sgr0' :
-  '';
+    ''
+      substituteInPlace configure \
+        --replace-fail 'tput setaf $1' : \
+        --replace-fail 'tput sgr0' :
+    '';
 
-  configureFlags = [
-    "--with-python-module-path=$(out)/${python.sitePackages}"
-    "--with-boost-libdir=${boost'}/lib"
-    "--with-cgal=${cgal}"
-  ];
+  configureFlags = lib.mapAttrsToList (lib.withFeatureAs true) {
+    boost-libdir = "${lib.getLib boost'}/lib";
+    cgal = lib.getDev cgal;
+    python-module-path = "$(out)/${python.sitePackages}";
+  };
 
   enableParallelBuilding = true;
 
