From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cvc5: move override into package.nix, modernize
Date: Sat, 31 Jan 2026 18:58:23 +0000
Message-ID: <485691.patch.0ee834e65514@nixpkgs.nixlore.dev>
In-Reply-To: <485691@nixpkgs.nixlore.dev>
References: <485691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485691/commits/0ee834e65514d0e171b65e343defb969efad79ae
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cv/cvc5/package.nix | 18 +++++++++++-------
 pkgs/top-level/all-packages.nix  |  4 ----
 2 files changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/cv/cvc5/package.nix b/pkgs/by-name/cv/cvc5/package.nix
index 93a36acc5bbc..34c960f16558 100644
--- a/pkgs/by-name/cv/cvc5/package.nix
+++ b/pkgs/by-name/cv/cvc5/package.nix
@@ -6,6 +6,7 @@
   cmake,
   flex,
   cadical,
+  cadical' ? cadical.override { version = "2.1.3"; },
   symfpu,
   gmp,
   python3,
@@ -26,25 +27,28 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-Um1x+XgQ5yWSoqtx1ZWbVAnNET2C4GVasIbn0eNfico=";
   };
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   nativeBuildInputs = [
     pkg-config
     cmake
     flex
+    (python3.withPackages (
+      ps: with ps; [
+        pyparsing
+        tomli
+      ]
+    ))
   ];
   buildInputs = [
-    cadical.dev
+    cadical'.dev
     symfpu
     gmp
     gtest
     boost
     jdk
     libpoly
-    (python3.withPackages (
-      ps: with ps; [
-        pyparsing
-        tomli
-      ]
-    ))
   ];
 
   preConfigure = ''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 734fce603364..515cc11ce439 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12611,10 +12611,6 @@ with pkgs;
     stdenv = gccStdenv;
   };
 
-  cvc5 = callPackage ../by-name/cv/cvc5/package.nix {
-    cadical = cadical.override { version = "2.1.3"; };
-  };
-
   ekrhyper = callPackage ../applications/science/logic/ekrhyper {
     ocaml = ocaml-ng.ocamlPackages_4_14_unsafe_string.ocaml;
   };
