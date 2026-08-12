From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/30] rPackages: clean up installFlags and NIX_CFLAGS_COMPILE
Date: Wed, 12 Aug 2026 22:46:25 +0000
Message-ID: <552051.patch.91d8de0e1b95@nixpkgs.nixlore.dev>
In-Reply-To: <552051@nixpkgs.nixlore.dev>
References: <552051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552051/commits/91d8de0e1b959f40b13bc1f580aac0511699f23c
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix        | 29 ++++++++++---------
 .../development/r-modules/generic-builder.nix | 16 +++++-----
 2 files changed, 24 insertions(+), 21 deletions(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 2241eb2cb837..6c637f0988d5 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -2019,7 +2019,7 @@ let
     ACME = old.ACME.overrideAttrs (attrs: {
       env = (attrs.env or { }) // {
         # Avoid incompatible pointer type error
-        NIX_CFLAGS_COMPILE = attrs.env.NIX_CFLAGS_COMPILE + " -Wno-incompatible-pointer-types";
+        NIX_CFLAGS_COMPILE = attrs.env.NIX_CFLAGS_COMPILE or "" + " -Wno-incompatible-pointer-types";
       };
     });
 
@@ -2034,7 +2034,7 @@ let
     BiocParallel = old.BiocParallel.overrideAttrs (attrs: {
       env = (attrs.env or { }) // {
         NIX_CFLAGS_COMPILE =
-          attrs.env.NIX_CFLAGS_COMPILE
+          attrs.env.NIX_CFLAGS_COMPILE or ""
           + lib.optionalString stdenv.hostPlatform.isDarwin " -Wno-error=missing-template-arg-list-after-template-kw";
       };
     });
@@ -2072,7 +2072,7 @@ let
     FlexReg = old.FlexReg.overrideAttrs (attrs: {
       env = (attrs.env or { }) // {
         # needed to avoid "log limit exceeded" on Hydra
-        NIX_CFLAGS_COMPILE = attrs.env.NIX_CFLAGS_COMPILE + " -Wno-ignored-attributes";
+        NIX_CFLAGS_COMPILE = attrs.env.NIX_CFLAGS_COMPILE or "" + " -Wno-ignored-attributes";
       };
 
       # consumes a lot of resources in parallel
@@ -2101,7 +2101,7 @@ let
     ModelMetrics = old.ModelMetrics.overrideAttrs (attrs: {
       env = (attrs.env or { }) // {
         NIX_CFLAGS_COMPILE =
-          attrs.env.NIX_CFLAGS_COMPILE + lib.optionalString stdenv.hostPlatform.isDarwin " -fopenmp";
+          attrs.env.NIX_CFLAGS_COMPILE or "" + lib.optionalString stdenv.hostPlatform.isDarwin " -fopenmp";
       };
     });
 
@@ -2116,7 +2116,7 @@ let
     OpenMx = old.OpenMx.overrideAttrs (attrs: {
       env = (attrs.env or { }) // {
         # needed to avoid "log limit exceeded" on Hydra
-        NIX_CFLAGS_COMPILE = attrs.env.NIX_CFLAGS_COMPILE + " -Wno-ignored-attributes";
+        NIX_CFLAGS_COMPILE = attrs.env.NIX_CFLAGS_COMPILE or "" + " -Wno-ignored-attributes";
       };
     });
 
@@ -2250,7 +2250,7 @@ let
 
     SAIGEgds = old.SAIGEgds.overrideAttrs (attrs: {
       env = (attrs.env or { }) // {
-        NIX_CFLAGS_COMPILE = attrs.env.NIX_CFLAGS_COMPILE + " -fpermissive";
+        NIX_CFLAGS_COMPILE = attrs.env.NIX_CFLAGS_COMPILE or "" + " -fpermissive";
       };
     });
 
@@ -2410,7 +2410,7 @@ let
 
     data_table = old.data_table.overrideAttrs (attrs: {
       env = (attrs.env or { }) // {
-        NIX_CFLAGS_COMPILE = attrs.env.NIX_CFLAGS_COMPILE + " -fopenmp";
+        NIX_CFLAGS_COMPILE = attrs.env.NIX_CFLAGS_COMPILE or "" + " -fopenmp";
       };
     });
 
@@ -2475,7 +2475,7 @@ let
       env = (attrs.env or { }) // {
         # Avoid incompatible pointer type error
         NIX_CFLAGS_COMPILE =
-          attrs.env.NIX_CFLAGS_COMPILE
+          attrs.env.NIX_CFLAGS_COMPILE or ""
           + " -Wno-implicit-function-declaration -Wno-incompatible-pointer-types";
       };
     });
@@ -2581,7 +2581,7 @@ let
     metahdep = old.metahdep.overrideAttrs (attrs: {
       env = (attrs.env or { }) // {
         # Avoid incompatible pointer type error
-        NIX_CFLAGS_COMPILE = attrs.env.NIX_CFLAGS_COMPILE + " -Wno-int-conversion";
+        NIX_CFLAGS_COMPILE = attrs.env.NIX_CFLAGS_COMPILE or "" + " -Wno-int-conversion";
       };
     });
 
@@ -2608,7 +2608,7 @@ let
     networkscaleup = old.networkscaleup.overrideAttrs (attrs: {
       env = (attrs.env or { }) // {
         # needed to avoid "log limit exceeded" on Hydra
-        NIX_CFLAGS_COMPILE = attrs.env.NIX_CFLAGS_COMPILE + " -Wno-ignored-attributes";
+        NIX_CFLAGS_COMPILE = attrs.env.NIX_CFLAGS_COMPILE or "" + " -Wno-ignored-attributes";
       };
 
       # consumes a lot of resources in parallel
@@ -2766,7 +2766,8 @@ let
 
     rhdf5 = old.rhdf5.overrideAttrs (attrs: {
       patches = [ ./patches/rhdf5.patch ];
-      env.NIX_CFLAGS_COMPILE = "-Wno-error=implicit-function-declaration";
+      env.NIX_CFLAGS_COMPILE =
+        attrs.env.NIX_CFLAGS_COMPILE or "" + " -Wno-error=implicit-function-declaration";
     });
 
     rhdf5filters = old.rhdf5filters.overrideAttrs (attrs: {
@@ -2804,14 +2805,14 @@ let
 
     rstan = old.rstan.overrideAttrs (attrs: {
       env = (attrs.env or { }) // {
-        NIX_CFLAGS_COMPILE = attrs.env.NIX_CFLAGS_COMPILE + " -DBOOST_PHOENIX_NO_VARIADIC_EXPRESSION";
+        NIX_CFLAGS_COMPILE = attrs.env.NIX_CFLAGS_COMPILE or "" + " -DBOOST_PHOENIX_NO_VARIADIC_EXPRESSION";
       };
     });
 
     rstanarm = old.rstanarm.overrideAttrs (attrs: {
       env = (attrs.env or { }) // {
         # needed to avoid "log limit exceeded" on Hydra
-        NIX_CFLAGS_COMPILE = attrs.env.NIX_CFLAGS_COMPILE + " -Wno-ignored-attributes";
+        NIX_CFLAGS_COMPILE = attrs.env.NIX_CFLAGS_COMPILE or "" + " -Wno-ignored-attributes";
       };
     });
 
@@ -2938,7 +2939,7 @@ let
 
     xslt = old.xslt.overrideAttrs (attrs: {
       env = (attrs.env or { }) // {
-        NIX_CFLAGS_COMPILE = attrs.env.NIX_CFLAGS_COMPILE + " -fpermissive";
+        NIX_CFLAGS_COMPILE = attrs.env.NIX_CFLAGS_COMPILE or "" + " -fpermissive";
       };
     });
     # keep-sorted end
diff --git a/pkgs/development/r-modules/generic-builder.nix b/pkgs/development/r-modules/generic-builder.nix
index 24dccc07eb32..e05b735d7901 100644
--- a/pkgs/development/r-modules/generic-builder.nix
+++ b/pkgs/development/r-modules/generic-builder.nix
@@ -37,11 +37,14 @@ stdenv.mkDerivation (
 
     enableParallelBuilding = true;
 
-    env = (attrs.env or { }) // {
-      NIX_CFLAGS_COMPILE =
-        (attrs.env.NIX_CFLAGS_COMPILE or "")
-        + lib.optionalString stdenv.hostPlatform.isDarwin " -I${lib.getInclude stdenv.cc.libcxx}/include/c++/v1";
-    };
+    env =
+      (attrs.env or { })
+      // (lib.optionalAttrs (stdenv.hostPlatform.isDarwin) {
+        NIX_CFLAGS_COMPILE = "${
+          attrs.env.NIX_CFLAGS_COMPILE or ""
+        } -I${lib.getInclude stdenv.cc.libcxx}/include/c++/v1";
+
+      });
 
     configurePhase = ''
       runHook preConfigure
@@ -75,8 +78,7 @@ stdenv.mkDerivation (
       else
         "R";
 
-    installFlags =
-      (attrs.installFlags or [ ]) ++ (if finalAttrs.doCheck then [ ] else [ "--no-test-load" ]);
+    installFlags = (attrs.installFlags or [ ]) ++ (lib.optional (!finalAttrs.doCheck) "--no-test-load");
 
     installPhase = ''
       runHook preInstall
