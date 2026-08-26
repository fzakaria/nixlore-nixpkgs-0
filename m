From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] gerbera: 3.0.0 -> 3.2.1
Date: Wed, 26 Aug 2026 13:40:19 +0000
Message-ID: <556738.patch.53f1a8af7d44@nixpkgs.nixlore.dev>
In-Reply-To: <556738@nixpkgs.nixlore.dev>
References: <556738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556738/commits/53f1a8af7d445b058d047018e2eec603d65f7a57
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- fixes hydra build
- does some minor refactoring (e.g. homepage links to homepage instead of deps)
- adds some optional dependencies
---
 pkgs/by-name/ge/gerbera/package.nix | 60 ++++++++++++++++++++++++-----
 1 file changed, 51 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ge/gerbera/package.nix b/pkgs/by-name/ge/gerbera/package.nix
index b69b08ceb63e..5babae92e776 100644
--- a/pkgs/by-name/ge/gerbera/package.nix
+++ b/pkgs/by-name/ge/gerbera/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   cmake,
   pkg-config,
   nixosTests,
@@ -53,11 +54,19 @@
   enableMysql ? false,
   libmysqlclient,
 
+  enablePgsql ? false,
+  libpqxx,
+  libpq,
+
   enableTaglib ? true,
   taglib,
 
   enableWavPack ? false,
   wavpack,
+
+  enableZip ? true,
+  libzippp,
+  libzip,
   # keep-sorted end
 }:
 
@@ -124,6 +133,14 @@ let
       enable = enableMysql;
       packages = [ libmysqlclient ];
     }
+    {
+      name = "PGSQL";
+      enable = enablePgsql;
+      packages = [
+        libpqxx
+        libpq
+      ];
+    }
     {
       name = "TAGLIB";
       enable = enableTaglib;
@@ -134,6 +151,14 @@ let
       enable = enableWavPack;
       packages = [ wavpack ];
     }
+    {
+      name = "ZIP";
+      enable = enableZip;
+      packages = [
+        libzippp
+        libzip
+      ];
+    }
     # keep-sorted end
   ];
 
@@ -142,26 +167,42 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "gerbera";
-  version = "3.0.0";
+  version = "3.2.1";
 
   src = fetchFromGitHub {
     repo = "gerbera";
     owner = "gerbera";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-dszd4WSTjOWwLNha0yq1gtC5kxCrJMhnnhKYaor8JyU=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-6GEJjX0wDjwXHGgn5d0UOdAyPXS5jekDuI2SY82vOtM=";
   };
 
+  patches = [
+    # https://github.com/gerbera/gerbera/pull/3841
+    # fixes build with newer gcc versions
+    (fetchpatch {
+      url = "https://patch-diff.githubusercontent.com/raw/gerbera/gerbera/pull/3841.patch";
+      hash = "sha256-R43VBw9imoy8HJpjmtBzPgPQyHH5gLaDUymqhWrSj+w=";
+    })
+    # https://github.com/gerbera/gerbera/pull/3889
+    # fixes build with newer gcc versions
+    (fetchpatch {
+      url = "https://github.com/gerbera/gerbera/commit/772a538e16d9585d3e5dd71cffa9953710f1ae9e.patch";
+      hash = "sha256-2pR1l+Ss9CHZmdFDtso1vDv4yz9RhteOPS9wmycmUfs=";
+    })
+  ];
+
   postPatch =
     let
       mysqlPatch = lib.optionalString enableMysql ''
         substituteInPlace cmake/FindMySQL.cmake \
-          --replace /usr/include/mysql ${lib.getDev libmysqlclient}/include/mariadb \
-          --replace /usr/lib/mysql     ${lib.getLib libmysqlclient}/lib/mariadb
+          --replace-fail /usr/include/mysql ${lib.getDev libmysqlclient}/include/mariadb \
+          --replace-fail /usr/lib/mysql     ${lib.getLib libmysqlclient}/lib/mariadb
       '';
     in
     ''
       ${mysqlPatch}
-      substituteInPlace CMakeLists.txt --replace-fail /usr/share/bash-completion/completions $out/share/bash-completion/completions
+      substituteInPlace CMakeLists.txt \
+        --replace-fail /usr/share/bash-completion/completions ${placeholder "out"}/share/bash-completion/completions
     '';
 
   cmakeFlags = [
@@ -179,7 +220,6 @@ stdenv.mkDerivation (finalAttrs: {
     # keep-sorted start case=no numeric=no block=yes
     libiconv
     libupnp'
-    libuuid
     pugixml
     spdlog
     sqlite
@@ -189,14 +229,16 @@ stdenv.mkDerivation (finalAttrs: {
     icu77
     # keep-sorted end
   ]
+  # "not required on *BSD"
+  ++ lib.optional (!stdenv.hostPlatform.isBSD) libuuid
   ++ flatten (builtins.catAttrs "packages" (builtins.filter (e: e.enable) options));
 
   passthru.tests = { inherit (nixosTests) mediatomb; };
 
   meta = {
-    homepage = "https://docs.gerbera.io/";
+    homepage = "https://gerbera.io/";
     changelog = "https://github.com/gerbera/gerbera/releases/tag/v${finalAttrs.version}";
-    description = "UPnP Media Server for 2024";
+    description = "UPnP media server";
     longDescription = ''
       Gerbera is a Mediatomb fork.
       It allows to stream your digital media through your home network and consume it on all kinds
