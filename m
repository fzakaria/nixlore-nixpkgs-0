From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/40] gp2c: move to by-name
Date: Thu, 21 Aug 2025 16:51:30 +0000
Message-ID: <435614.patch.7848b51567e9@nixpkgs.nixlore.dev>
In-Reply-To: <435614@nixpkgs.nixlore.dev>
References: <435614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435614/commits/7848b51567e942391306484271ad193731266679
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/math/pari/gp2c.nix | 40 --------------------
 pkgs/by-name/gp/gp2c/package.nix             | 40 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  1 -
 3 files changed, 40 insertions(+), 41 deletions(-)
 delete mode 100644 pkgs/applications/science/math/pari/gp2c.nix
 create mode 100644 pkgs/by-name/gp/gp2c/package.nix

diff --git a/pkgs/applications/science/math/pari/gp2c.nix b/pkgs/applications/science/math/pari/gp2c.nix
deleted file mode 100644
index 2dbd5df4c123..000000000000
--- a/pkgs/applications/science/math/pari/gp2c.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pari,
-  perl,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "gp2c";
-  version = "0.0.14";
-
-  src = fetchurl {
-    url = "https://pari.math.u-bordeaux.fr/pub/pari/GP2C/${pname}-${version}.tar.gz";
-    hash = "sha256-r2ESzAKUBFfiOdpEM9Gg2Npg7u8p98xyL2TNSsALezA=";
-  };
-
-  buildInputs = [
-    pari
-    perl
-  ];
-
-  configureFlags = [
-    "--with-paricfg=${pari}/lib/pari/pari.cfg"
-    "--with-perl=${perl}/bin/perl"
-  ];
-
-  meta = with lib; {
-    homepage = "http://pari.math.u-bordeaux.fr/";
-    description = "Compiler to translate GP scripts to PARI programs";
-    downloadPage = "http://pari.math.u-bordeaux.fr/download.html";
-    inherit (pari.meta)
-      license
-      maintainers
-      teams
-      platforms
-      broken
-      ;
-  };
-}
diff --git a/pkgs/by-name/gp/gp2c/package.nix b/pkgs/by-name/gp/gp2c/package.nix
new file mode 100644
index 000000000000..2dbd5df4c123
--- /dev/null
+++ b/pkgs/by-name/gp/gp2c/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  pari,
+  perl,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "gp2c";
+  version = "0.0.14";
+
+  src = fetchurl {
+    url = "https://pari.math.u-bordeaux.fr/pub/pari/GP2C/${pname}-${version}.tar.gz";
+    hash = "sha256-r2ESzAKUBFfiOdpEM9Gg2Npg7u8p98xyL2TNSsALezA=";
+  };
+
+  buildInputs = [
+    pari
+    perl
+  ];
+
+  configureFlags = [
+    "--with-paricfg=${pari}/lib/pari/pari.cfg"
+    "--with-perl=${perl}/bin/perl"
+  ];
+
+  meta = with lib; {
+    homepage = "http://pari.math.u-bordeaux.fr/";
+    description = "Compiler to translate GP scripts to PARI programs";
+    downloadPage = "http://pari.math.u-bordeaux.fr/download.html";
+    inherit (pari.meta)
+      license
+      maintainers
+      teams
+      platforms
+      broken
+      ;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7a4c2a655d83..9fa5ae7a5043 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15223,7 +15223,6 @@ with pkgs;
   };
 
   pari = callPackage ../applications/science/math/pari { };
-  gp2c = callPackage ../applications/science/math/pari/gp2c.nix { };
 
   yacas = libsForQt5.callPackage ../applications/science/math/yacas { };
 
