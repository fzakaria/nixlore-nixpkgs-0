From: "Edoardo Morandi" <morandidodo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] php: fix gd fn detection in cross-compilation
Date: Tue, 05 May 2026 14:12:12 +0000
Message-ID: <516877.patch.a0c3d4cd74ac@nixpkgs.nixlore.dev>
In-Reply-To: <516877@nixpkgs.nixlore.dev>
References: <516877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516877/commits/a0c3d4cd74ac373c892da83c1550ebe964844022
X-GitHub-Login: dodomorandi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case the extension is compiled in cross-compilation, the autoconf
script are not correctly handling the detection of the features for the
external libgd.

The workaround, documented in https://github.com/php/php-src/pull/14901,
relies on manually setting the variables involved in the detection of
the features.
---
 pkgs/top-level/php-packages.nix | 58 ++++++++++++++++++++++++++++++---
 1 file changed, 53 insertions(+), 5 deletions(-)

diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
index d5dd6929b4e1..a10dcc9582c9 100644
--- a/pkgs/top-level/php-packages.nix
+++ b/pkgs/top-level/php-packages.nix
@@ -19,11 +19,16 @@
   html-tidy,
   icu73,
   libffi,
+  libavif,
   libiconv,
+  libjpeg,
   libkrb5,
+  libpng,
   libpq,
   libsodium,
+  libwebp,
   libxml2,
+  libxpm,
   libxslt,
   libzip,
   net-snmp,
@@ -486,11 +491,54 @@ lib.makeScope pkgs.newScope (
                 zlib
                 gd
               ];
-              configureFlags = [
-                "--enable-gd"
-                "--with-external-gd=${gd.dev}"
-                "--enable-gd-jis-conv"
-              ];
+              configureFlags =
+                let
+                  createGdImageVariable = format: "php_cv_lib_gd_gdImageCreateFrom${format}=yes";
+                  gdImageVariableIfBuildInputs =
+                    { gdLib, variableSuffix }@args:
+                    let
+                      hasSameLibName = with lib; dep: getName dep == getName gdLib;
+                      dependsOnLib = builtins.any hasSameLibName gd.buildInputs;
+                    in
+                    # See https://github.com/php/php-src/pull/14901
+                    lib.optional dependsOnLib (createGdImageVariable variableSuffix);
+
+                  defaultGdImageVariables = builtins.map createGdImageVariable [
+                    "Bmp"
+                    "Tga"
+                  ];
+
+                  gdImageVariablesLists = builtins.map gdImageVariableIfBuildInputs [
+                    {
+                      gdLib = libpng;
+                      variableSuffix = "Png";
+                    }
+                    {
+                      gdLib = libavif;
+                      variableSuffix = "Avif";
+                    }
+                    {
+                      gdLib = libwebp;
+                      variableSuffix = "Webp";
+                    }
+                    {
+                      gdLib = libjpeg;
+                      variableSuffix = "Jpeg";
+                    }
+                    {
+                      gdLib = libxpm;
+                      variableSuffix = "Xpm";
+                    }
+                  ];
+
+                  gdImageVariables = defaultGdImageVariables ++ (builtins.concatLists gdImageVariablesLists);
+                in
+                [
+                  "--enable-gd"
+                  "--with-external-gd=${gd.dev}"
+                  "--enable-gd-jis-conv"
+                ]
+                ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) gdImageVariables;
               doCheck = false;
             }
             {
