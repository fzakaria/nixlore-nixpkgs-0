From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unifont: build from src
Date: Fri, 07 Aug 2026 00:57:46 +0000
Message-ID: <550059.patch.286e3e2195a8@nixpkgs.nixlore.dev>
In-Reply-To: <550059@nixpkgs.nixlore.dev>
References: <550059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550059/commits/286e3e2195a8e8a3c5b6b6e3f45c41e6680ba228
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also build tools and include documentation
---
 pkgs/by-name/un/unifont/package.nix | 75 +++++++++++++----------------
 pkgs/by-name/un/unifont/update.sh   |  4 +-
 2 files changed, 35 insertions(+), 44 deletions(-)

diff --git a/pkgs/by-name/un/unifont/package.nix b/pkgs/by-name/un/unifont/package.nix
index 804f326281cf..04323ca1cb29 100644
--- a/pkgs/by-name/un/unifont/package.nix
+++ b/pkgs/by-name/un/unifont/package.nix
@@ -2,65 +2,58 @@
   lib,
   stdenv,
   fetchurl,
-  mkfontscale,
-  fonttosfnt,
-  libfaketime,
+  perl,
+  bdftopcf,
+  bdf2psf,
+  imagemagick,
 }:
 
+let
+  perlenv = perl.withPackages (ps: [ ps.GD ]);
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "unifont";
   version = "17.0.05";
 
-  otf = fetchurl {
-    url = "mirror://gnu/unifont/unifont-${finalAttrs.version}/unifont-${finalAttrs.version}.otf";
-    hash = "sha256-hXAaubHiUe4W9N8AsT8i6sMR1yt9q0J6fZdf5/UGRwI=";
-  };
+  strictDeps = true;
 
-  pcf = fetchurl {
-    url = "mirror://gnu/unifont/unifont-${finalAttrs.version}/unifont-${finalAttrs.version}.pcf.gz";
-    hash = "sha256-kld9gZ/QPhsu7IcqtFghB4qed4B6+Gp9IbbaOP72HNw=";
+  src = fetchurl {
+    url = "mirror://gnu/unifont/unifont-${finalAttrs.version}/unifont-${finalAttrs.version}.tar.gz";
+    hash = "sha256-8ofP+ybiJyOqNuZoSGmw8/87+4IsSwEAi9hHkR7BtjE=";
   };
 
-  bdf = fetchurl {
-    url = "mirror://gnu/unifont/unifont-${finalAttrs.version}/unifont-${finalAttrs.version}.bdf.gz";
-    hash = "sha256-2wERwGbt/nWD8Nd62+y7pGPwBkOjfcO5ZRrpNJVDSH8=";
-  };
+  postPatch = ''
+    rm -r font/precompiled
+    patchShebangs ./src
+  '';
 
   nativeBuildInputs = [
-    libfaketime
-    fonttosfnt
-    mkfontscale
+    perlenv
+    bdftopcf
+    bdf2psf
+    imagemagick
   ];
 
-  dontUnpack = true;
+  buildInputs = [
+    perlenv
+  ];
 
-  buildPhase = ''
-    runHook preBuild
+  makeFlags = [ "PREFIX=${placeholder "out"}" ];
 
-    # convert pcf font to otb
-    faketime -f "1970-01-01 00:00:01" \
-    fonttosfnt -g 2 -m 2 -v -o "unifont.otb" "${finalAttrs.pcf}"
+  buildFlags = [ "BUILDFONT=1" ];
 
-    runHook postBuild
+  postInstall = ''
+    moveToOutput bin "$bin"
+    moveToOutput share/unifont "$doc"
   '';
 
-  installPhase = ''
-    runHook preInstall
-
-    # install otb fonts
-    install -m 644 -D unifont.otb "$out/share/fonts/unifont.otb"
-    mkfontdir "$out/share/fonts"
-
-    # install pcf, otf, and bdf fonts
-    install -m 644 -D ${finalAttrs.pcf} $out/share/fonts/unifont.pcf.gz
-    install -m 644 -D ${finalAttrs.otf} $out/share/fonts/opentype/unifont.otf
-    gunzip -c ${finalAttrs.bdf} > $out/share/fonts/unifont.bdf
-    cd "$out/share/fonts"
-    mkfontdir
-    mkfontscale
-
-    runHook postInstall
-  '';
+  outputs = [
+    "out"
+    "bin"
+    "doc"
+    "man"
+    "info"
+  ];
 
   passthru.updateScript = ./update.sh;
 
diff --git a/pkgs/by-name/un/unifont/update.sh b/pkgs/by-name/un/unifont/update.sh
index 86ab374c8d40..4326a0a4a332 100755
--- a/pkgs/by-name/un/unifont/update.sh
+++ b/pkgs/by-name/un/unifont/update.sh
@@ -5,6 +5,4 @@ set -euo pipefail
 
 latest=$(curl -sL "https://ftp.gnu.org/gnu/unifont/" | grep -oP 'unifont-\K\d+\.\d+\.\d+' | sort -V | tail -1)
 
-update-source-version unifont "$latest" --ignore-same-version --source-key=otf
-update-source-version unifont "$latest" --ignore-same-version --source-key=pcf
-update-source-version unifont "$latest" --ignore-same-version --source-key=bdf
+update-source-version unifont "$latest" --ignore-same-version --source-key=src
