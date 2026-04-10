From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] tclPackages: mark packages that are broken on Tcl9
Date: Fri, 10 Apr 2026 11:56:37 +0000
Message-ID: <508586.patch.3d39447275c9@nixpkgs.nixlore.dev>
In-Reply-To: <508586@nixpkgs.nixlore.dev>
References: <508586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508586/commits/3d39447275c9a83a850c1271937198940871ddc7
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tcl-modules/by-name/ex/expect/package.nix    | 1 +
 pkgs/development/tcl-modules/by-name/in/incrtcl/package.nix   | 1 +
 pkgs/development/tcl-modules/by-name/le/lexec/package.nix     | 2 ++
 pkgs/development/tcl-modules/by-name/tc/tcl-fcgi/package.nix  | 2 ++
 pkgs/development/tcl-modules/by-name/tc/tclcurl/package.nix   | 2 ++
 pkgs/development/tcl-modules/by-name/tc/tclmagick/package.nix | 2 ++
 pkgs/development/tcl-modules/by-name/tc/tcltls/package.nix    | 2 ++
 pkgs/development/tcl-modules/by-name/tc/tcludp/package.nix    | 2 ++
 pkgs/development/tcl-modules/by-name/ti/tix/package.nix       | 1 +
 pkgs/development/tcl-modules/by-name/ve/vectcl/package.nix    | 2 ++
 10 files changed, 17 insertions(+)

diff --git a/pkgs/development/tcl-modules/by-name/ex/expect/package.nix b/pkgs/development/tcl-modules/by-name/ex/expect/package.nix
index fcb23f407da7..8e4b2b0caa54 100644
--- a/pkgs/development/tcl-modules/by-name/ex/expect/package.nix
+++ b/pkgs/development/tcl-modules/by-name/ex/expect/package.nix
@@ -81,5 +81,6 @@ tcl.mkTclDerivation rec {
     platforms = lib.platforms.unix;
     mainProgram = "expect";
     maintainers = with lib.maintainers; [ SuperSandro2000 ];
+    broken = tcl.isTcl9;
   };
 }
diff --git a/pkgs/development/tcl-modules/by-name/in/incrtcl/package.nix b/pkgs/development/tcl-modules/by-name/in/incrtcl/package.nix
index 2aa3248f531d..9ea98c23381f 100644
--- a/pkgs/development/tcl-modules/by-name/in/incrtcl/package.nix
+++ b/pkgs/development/tcl-modules/by-name/in/incrtcl/package.nix
@@ -46,5 +46,6 @@ mkTclDerivation rec {
     license = lib.licenses.tcltk;
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ thoughtpolice ];
+    broken = tcl.isTcl9;
   };
 }
diff --git a/pkgs/development/tcl-modules/by-name/le/lexec/package.nix b/pkgs/development/tcl-modules/by-name/le/lexec/package.nix
index 047676ba4cde..753ef8de6829 100644
--- a/pkgs/development/tcl-modules/by-name/le/lexec/package.nix
+++ b/pkgs/development/tcl-modules/by-name/le/lexec/package.nix
@@ -3,6 +3,7 @@
   mkTclDerivation,
   fetchzip,
   autoreconfHook,
+  tcl,
 }:
 
 mkTclDerivation {
@@ -24,5 +25,6 @@ mkTclDerivation {
     license = lib.licenses.tcltk;
     maintainers = with lib.maintainers; [ fgaz ];
     platforms = lib.platforms.all;
+    broken = tcl.isTcl9;
   };
 }
diff --git a/pkgs/development/tcl-modules/by-name/tc/tcl-fcgi/package.nix b/pkgs/development/tcl-modules/by-name/tc/tcl-fcgi/package.nix
index b53b6d1281f0..f3e7fd0a7157 100644
--- a/pkgs/development/tcl-modules/by-name/tc/tcl-fcgi/package.nix
+++ b/pkgs/development/tcl-modules/by-name/tc/tcl-fcgi/package.nix
@@ -3,6 +3,7 @@
   fetchFromGitHub,
   mkTclDerivation,
   tclx,
+  tcl,
 }:
 
 mkTclDerivation {
@@ -31,5 +32,6 @@ mkTclDerivation {
     license = lib.licenses.bsd2;
     platforms = tclx.meta.platforms;
     maintainers = with lib.maintainers; [ nat-418 ];
+    broken = tcl.isTcl9;
   };
 }
diff --git a/pkgs/development/tcl-modules/by-name/tc/tclcurl/package.nix b/pkgs/development/tcl-modules/by-name/tc/tclcurl/package.nix
index a843734b69b6..952c0201bb32 100644
--- a/pkgs/development/tcl-modules/by-name/tc/tclcurl/package.nix
+++ b/pkgs/development/tcl-modules/by-name/tc/tclcurl/package.nix
@@ -3,6 +3,7 @@
   mkTclDerivation,
   fetchFromGitHub,
   curl,
+  tcl,
 }:
 
 mkTclDerivation rec {
@@ -29,5 +30,6 @@ mkTclDerivation rec {
     changelog = "https://github.com/flightaware/tclcurl-fa/blob/master/ChangeLog.txt";
     license = lib.licenses.tcltk;
     maintainers = with lib.maintainers; [ fgaz ];
+    broken = tcl.isTcl9;
   };
 }
diff --git a/pkgs/development/tcl-modules/by-name/tc/tclmagick/package.nix b/pkgs/development/tcl-modules/by-name/tc/tclmagick/package.nix
index ad688ec56de4..cbfe979ac79a 100644
--- a/pkgs/development/tcl-modules/by-name/tc/tclmagick/package.nix
+++ b/pkgs/development/tcl-modules/by-name/tc/tclmagick/package.nix
@@ -3,6 +3,7 @@
   mkTclDerivation,
   fetchzip,
   graphicsmagick,
+  tcl,
   tk,
 }:
 
@@ -34,5 +35,6 @@ mkTclDerivation rec {
     homepage = "http://www.graphicsmagick.org/TclMagick/doc/";
     license = lib.licenses.tcltk;
     maintainers = with lib.maintainers; [ fgaz ];
+    broken = tcl.isTcl9;
   };
 }
diff --git a/pkgs/development/tcl-modules/by-name/tc/tcltls/package.nix b/pkgs/development/tcl-modules/by-name/tc/tcltls/package.nix
index 02621ea9a8c3..d927b037f0c4 100644
--- a/pkgs/development/tcl-modules/by-name/tc/tcltls/package.nix
+++ b/pkgs/development/tcl-modules/by-name/tc/tcltls/package.nix
@@ -3,6 +3,7 @@
   fetchurl,
   mkTclDerivation,
   openssl,
+  tcl,
 }:
 
 mkTclDerivation rec {
@@ -28,5 +29,6 @@ mkTclDerivation rec {
     maintainers = [ lib.maintainers.agbrooks ];
     license = lib.licenses.tcltk;
     platforms = lib.platforms.unix;
+    broken = tcl.isTcl9;
   };
 }
diff --git a/pkgs/development/tcl-modules/by-name/tc/tcludp/package.nix b/pkgs/development/tcl-modules/by-name/tc/tcludp/package.nix
index 073a93432fda..58052bf4079f 100644
--- a/pkgs/development/tcl-modules/by-name/tc/tcludp/package.nix
+++ b/pkgs/development/tcl-modules/by-name/tc/tcludp/package.nix
@@ -2,6 +2,7 @@
   lib,
   mkTclDerivation,
   fetchfossil,
+  tcl,
 }:
 
 mkTclDerivation rec {
@@ -35,5 +36,6 @@ mkTclDerivation rec {
     homepage = "https://core.tcl-lang.org/tcludp";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fgaz ];
+    broken = tcl.isTcl9;
   };
 }
diff --git a/pkgs/development/tcl-modules/by-name/ti/tix/package.nix b/pkgs/development/tcl-modules/by-name/ti/tix/package.nix
index a27e45a711aa..b972d2dbf594 100644
--- a/pkgs/development/tcl-modules/by-name/ti/tix/package.nix
+++ b/pkgs/development/tcl-modules/by-name/ti/tix/package.nix
@@ -60,5 +60,6 @@ tcl.mkTclDerivation {
       bsd2 # tix
       gpl2 # patches from portage
     ];
+    broken = tcl.isTcl9;
   };
 }
diff --git a/pkgs/development/tcl-modules/by-name/ve/vectcl/package.nix b/pkgs/development/tcl-modules/by-name/ve/vectcl/package.nix
index 9c4bdf2143d6..fbfde044f789 100644
--- a/pkgs/development/tcl-modules/by-name/ve/vectcl/package.nix
+++ b/pkgs/development/tcl-modules/by-name/ve/vectcl/package.nix
@@ -2,6 +2,7 @@
   lib,
   mkTclDerivation,
   fetchFromGitHub,
+  tcl,
 }:
 
 mkTclDerivation rec {
@@ -22,5 +23,6 @@ mkTclDerivation rec {
     description = "Numeric array and linear algebra extension for Tcl";
     maintainers = with lib.maintainers; [ fgaz ];
     license = lib.licenses.tcltk;
+    broken = tcl.isTcl9;
   };
 }
