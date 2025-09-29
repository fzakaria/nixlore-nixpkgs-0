From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gnucash: `rec` -> `finalAttrs`
Date: Mon, 29 Sep 2025 06:28:49 +0000
Message-ID: <447086.patch.6c6f11aa0312@nixpkgs.nixlore.dev>
In-Reply-To: <447086@nixpkgs.nixlore.dev>
References: <447086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447086/commits/6c6f11aa03121bee338e262e98fa8d433ad1adef
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnucash/package.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/gn/gnucash/package.nix b/pkgs/by-name/gn/gnucash/package.nix
index 34143f76310d..82d7d6cac38d 100644
--- a/pkgs/by-name/gn/gnucash/package.nix
+++ b/pkgs/by-name/gn/gnucash/package.nix
@@ -35,13 +35,13 @@ let
     ]
   );
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "gnucash";
   version = "5.13";
 
   # raw source code doesn't work out of box; fetchFromGitHub not usable
   src = fetchurl {
-    url = "https://github.com/Gnucash/gnucash/releases/download/${version}/gnucash-${version}.tar.bz2";
+    url = "https://github.com/Gnucash/gnucash/releases/download/${finalAttrs.version}/gnucash-${finalAttrs.version}.tar.bz2";
     hash = "sha256-CC7swzK3IvIj0/JRJibr5e9j+UqvXECeh1JsZURkrvU=";
   };
 
@@ -100,7 +100,7 @@ stdenv.mkDerivation rec {
   postPatch = ''
     substituteInPlace bindings/python/__init__.py \
       --subst-var-by gnc_dbd_dir "${libdbiDrivers}/lib/dbd" \
-      --subst-var-by gsettings_schema_dir ${glib.makeSchemaPath "$out" "gnucash-${version}"};
+      --subst-var-by gsettings_schema_dir ${glib.makeSchemaPath "$out" "gnucash-${finalAttrs.version}"};
   '';
 
   # this needs to be an environment variable and not a cmake flag to suppress
@@ -120,12 +120,12 @@ stdenv.mkDerivation rec {
 
   passthru.docs = stdenv.mkDerivation {
     pname = "gnucash-docs";
-    inherit version;
+    inherit (finalAttrs) version;
 
     src = fetchFromGitHub {
       owner = "Gnucash";
       repo = "gnucash-docs";
-      tag = version;
+      tag = finalAttrs.version;
       hash = "sha256-EVK36JzK8BPe6St4FhhZEqdc07oaiePJ/EH2NHm3r1U=";
     };
 
@@ -139,11 +139,11 @@ stdenv.mkDerivation rec {
   preFixup = ''
     gappsWrapperArgs+=(
       # documentation
-      --prefix XDG_DATA_DIRS : ${passthru.docs}/share
+      --prefix XDG_DATA_DIRS : ${finalAttrs.passthru.docs}/share
       # db drivers location
       --set GNC_DBD_DIR ${libdbiDrivers}/lib/dbd
       # gsettings schema location on Nix
-      --set GSETTINGS_SCHEMA_DIR ${glib.makeSchemaPath "$out" "gnucash-${version}"}
+      --set GSETTINGS_SCHEMA_DIR ${glib.makeSchemaPath "$out" "gnucash-${finalAttrs.version}"}
     )
   '';
 
@@ -208,5 +208,5 @@ stdenv.mkDerivation rec {
     platforms = platforms.unix;
     mainProgram = "gnucash";
   };
-}
+})
 # TODO: investigate Darwin support
