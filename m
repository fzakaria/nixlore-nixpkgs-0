From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnucash: 5.13 -> 5.14
Date: Tue, 30 Dec 2025 10:42:44 +0000
Message-ID: <475274.patch.dbef56f605f3@nixpkgs.nixlore.dev>
In-Reply-To: <475274@nixpkgs.nixlore.dev>
References: <475274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475274/commits/dbef56f605f34fa9f15bb4cfea5f99936f7fdb8e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Gnucash/gnucash/releases/tag/5.14
Diff: https://github.com/Gnucash/gnucash/compare/5.13...5.14
(cherry picked from commit 6e5e5d9b8f248b2c1e1152cbd5c8cac303866066)
---
 pkgs/by-name/gn/gnucash/package.nix | 67 ++++++++++++++++-------------
 1 file changed, 38 insertions(+), 29 deletions(-)

diff --git a/pkgs/by-name/gn/gnucash/package.nix b/pkgs/by-name/gn/gnucash/package.nix
index f615bf6a1936..5fb43dfdf35e 100644
--- a/pkgs/by-name/gn/gnucash/package.nix
+++ b/pkgs/by-name/gn/gnucash/package.nix
@@ -37,12 +37,12 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "gnucash";
-  version = "5.13";
+  version = "5.14";
 
   # raw source code doesn't work out of box; fetchFromGitHub not usable
   src = fetchurl {
     url = "https://github.com/Gnucash/gnucash/releases/download/${finalAttrs.version}/gnucash-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-CC7swzK3IvIj0/JRJibr5e9j+UqvXECeh1JsZURkrvU=";
+    hash = "sha256-DG/SAhTahqmgRDNZ97YtmivU7YAv1oCFPaS3V6NxrJE=";
   };
 
   nativeBuildInputs = [
@@ -59,6 +59,22 @@ stdenv.mkDerivation (finalAttrs: {
     "-DPYTHON_SYSCONFIG_BUILD=\"$out\""
   ];
 
+  env = {
+    # https://github.com/Gnucash/gnucash/commit/e680a87a66b8ec17132f186e222cbc94ad52b3d0
+    GNC_DBD_DIR = "${libdbiDrivers}/lib/dbd";
+
+    # this needs to be an environment variable and not a cmake flag to suppress
+    # guile warning
+    GUILE_AUTO_COMPILE = "0";
+
+    NIX_CFLAGS_COMPILE = toString (
+      lib.optionals (stdenv.cc.isGNU && lib.versionAtLeast stdenv.cc.version "12") [
+        # Needed with GCC 12 but breaks on darwin (with clang) or older gcc
+        "-Wno-error=use-after-free"
+      ]
+    );
+  };
+
   buildInputs = [
     aqbanking
     boost
@@ -98,42 +114,37 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   postPatch = ''
+    find . -name '._*' -type f -delete
+
     substituteInPlace bindings/python/__init__.py \
       --subst-var-by gnc_dbd_dir "${libdbiDrivers}/lib/dbd" \
       --subst-var-by gsettings_schema_dir ${glib.makeSchemaPath "$out" "gnucash-${finalAttrs.version}"};
   '';
 
-  # this needs to be an environment variable and not a cmake flag to suppress
-  # guile warning
-  env.GUILE_AUTO_COMPILE = "0";
-
-  env.NIX_CFLAGS_COMPILE = toString (
-    lib.optionals (stdenv.cc.isGNU && lib.versionAtLeast stdenv.cc.version "12") [
-      # Needed with GCC 12 but breaks on darwin (with clang) or older gcc
-      "-Wno-error=use-after-free"
-    ]
-  );
-
   doCheck = true;
   enableParallelChecking = true;
   checkTarget = "check";
 
-  passthru.docs = stdenv.mkDerivation {
-    pname = "gnucash-docs";
-    inherit (finalAttrs) version;
-
-    src = fetchFromGitHub {
-      owner = "Gnucash";
-      repo = "gnucash-docs";
-      tag = finalAttrs.version;
-      hash = "sha256-EVK36JzK8BPe6St4FhhZEqdc07oaiePJ/EH2NHm3r1U=";
+  passthru = {
+    docs = stdenv.mkDerivation {
+      pname = "gnucash-docs";
+      inherit (finalAttrs) version;
+
+      src = fetchFromGitHub {
+        owner = "Gnucash";
+        repo = "gnucash-docs";
+        tag = finalAttrs.version;
+        hash = "sha256-KaUkpqBSQnrWR/ynZC6DuUUnbCURxwFBVg+f4HVwy3Q=";
+      };
+
+      nativeBuildInputs = [ cmake ];
+      buildInputs = [
+        libxml2
+        libxslt
+      ];
     };
 
-    nativeBuildInputs = [ cmake ];
-    buildInputs = [
-      libxml2
-      libxslt
-    ];
+    updateScript = ./update.sh;
   };
 
   preFixup = ''
@@ -175,8 +186,6 @@ stdenv.mkDerivation (finalAttrs: {
     patchShebangs $out/share/gnucash/python/pycons/*.py
   '';
 
-  passthru.updateScript = ./update.sh;
-
   meta = {
     homepage = "https://www.gnucash.org/";
     description = "Free software for double entry accounting";
