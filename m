From: "Herwig Hochleitner" <herwig@bendlas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gerbera: 3.0.0 -> 3.2.1
Date: Sun, 23 Aug 2026 22:33:00 +0000
Message-ID: <555878.patch.1f8fd82845e0@nixpkgs.nixlore.dev>
In-Reply-To: <555878@nixpkgs.nixlore.dev>
References: <555878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555878/commits/1f8fd82845e0b51a8dab6728dbefbe183a2f6f20
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

patched with cherry-picked build fixes, same as gentoo
---
 pkgs/by-name/ge/gerbera/package.nix | 20 ++++++++++++++++++--
 1 file changed, 18 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ge/gerbera/package.nix b/pkgs/by-name/ge/gerbera/package.nix
index 95d214060029..2c67c4193515 100644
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
@@ -16,6 +17,8 @@
   fmt,
   jsoncpp,
   icu77,
+  libzippp,
+  libzip,
   # options
   enableMysql ? false,
   libmysqlclient,
@@ -123,15 +126,26 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "gerbera";
-  version = "3.0.0";
+  version = "3.2.1";
 
   src = fetchFromGitHub {
     repo = "gerbera";
     owner = "gerbera";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-dszd4WSTjOWwLNha0yq1gtC5kxCrJMhnnhKYaor8JyU=";
+    sha256 = "sha256-6GEJjX0wDjwXHGgn5d0UOdAyPXS5jekDuI2SY82vOtM=";
   };
 
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/gerbera/gerbera/pull/3889.patch";
+      hash = "sha256-2pR1l+Ss9CHZmdFDtso1vDv4yz9RhteOPS9wmycmUfs=";
+    })
+    (fetchpatch {
+      url = "https://github.com/gerbera/gerbera/pull/3841.patch";
+      hash = "sha256-R43VBw9imoy8HJpjmtBzPgPQyHH5gLaDUymqhWrSj+w=";
+    })
+  ];
+
   postPatch =
     let
       mysqlPatch = lib.optionalString enableMysql ''
@@ -167,6 +181,8 @@ stdenv.mkDerivation (finalAttrs: {
     fmt
     jsoncpp
     icu77
+    libzippp
+    libzip
   ]
   ++ flatten (builtins.catAttrs "packages" (builtins.filter (e: e.enable) options));
 
