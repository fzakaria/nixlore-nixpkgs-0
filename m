From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] p7zip{,-rar}: swap build with symlinks to _7zz{,-rar}
Date: Tue, 12 Aug 2025 17:09:54 +0000
Message-ID: <433137.patch.fbea41182dd5@nixpkgs.nixlore.dev>
In-Reply-To: <433137@nixpkgs.nixlore.dev>
References: <433137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433137/commits/fbea41182dd5a1f129ecbabfd27f703f6cff61c2
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As part of dropping p7zip we'll symlink to _7zz then migrate
across dependent packages.
---
 pkgs/tools/archivers/p7zip/default.nix | 105 +++++++------------------
 pkgs/tools/archivers/p7zip/update.sh   |  47 -----------
 2 files changed, 30 insertions(+), 122 deletions(-)
 delete mode 100755 pkgs/tools/archivers/p7zip/update.sh

diff --git a/pkgs/tools/archivers/p7zip/default.nix b/pkgs/tools/archivers/p7zip/default.nix
index 0c7578b441df..5385ff6835d7 100644
--- a/pkgs/tools/archivers/p7zip/default.nix
+++ b/pkgs/tools/archivers/p7zip/default.nix
@@ -1,67 +1,26 @@
 {
   lib,
-  stdenv,
-  fetchFromGitHub,
+  stdenvNoCC,
+  linkFarm,
+  _7zz,
   enableUnfree ? false,
 }:
 
-stdenv.mkDerivation (finalAttrs: {
-  pname = "p7zip";
+let
+  _7zz' = _7zz.override { enableUnfree = enableUnfree; };
+  outBin = linkFarm "p7zip-to-7zz-bin" (
+    lib.forEach [ "7z" "7za" "7zr" ] (name: {
+      inherit name;
+      path = lib.getExe _7zz';
+    })
+  );
+in
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "p7zip-7zz-shim";
   version = "17.06";
 
-  src = fetchFromGitHub {
-    owner = "p7zip-project";
-    repo = "p7zip";
-    rev = "v${finalAttrs.version}";
-    sha256 =
-      {
-        free = "sha256-NHlacZFal4xMYyFMshibeAw86cS1RXXyXweXKFHQAT8=";
-        unfree = "sha256-kSJHgnuUxO9DJwSOE1hffp9PfU39V+VE87I3CpeRGiY=";
-      }
-      .${if enableUnfree then "unfree" else "free"};
-    # remove the unRAR related code from the src drv
-    # > the license requires that you agree to these use restrictions,
-    # > or you must remove the software (source and binary) from your hard disks
-    # https://fedoraproject.org/wiki/Licensing:Unrar
-    postFetch = lib.optionalString (!enableUnfree) ''
-      rm -r $out/CPP/7zip/Compress/Rar*
-      find $out -name makefile'*' -exec sed -i '/Rar/d' {} +
-    '';
-  };
-
-  # Default makefile is full of impurities on Darwin. The patch doesn't hurt Linux so I'm leaving it unconditional
-  postPatch = ''
-    sed -i '/CC=\/usr/d' makefile.macosx_llvm_64bits
-    # Avoid writing timestamps into compressed manpages
-    # to maintain determinism.
-    substituteInPlace install.sh --replace 'gzip' 'gzip -n'
-    chmod +x install.sh
-
-    # I think this is a typo and should be CXX? Either way let's kill it
-    sed -i '/XX=\/usr/d' makefile.macosx_llvm_64bits
-  ''
-  + lib.optionalString (stdenv.buildPlatform != stdenv.hostPlatform) ''
-    substituteInPlace makefile.machine \
-      --replace 'CC=gcc'  'CC=${stdenv.cc.targetPrefix}gcc' \
-      --replace 'CXX=g++' 'CXX=${stdenv.cc.targetPrefix}g++'
-  '';
-
-  preConfigure = ''
-    buildFlags=all3
-  ''
-  + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    cp makefile.macosx_llvm_64bits makefile.machine
-  '';
-
-  enableParallelBuilding = true;
-  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-Wno-error=c++11-narrowing";
-
-  makeFlags = [
-    "DEST_BIN=${placeholder "out"}/bin"
-    "DEST_SHARE=${placeholder "lib"}/lib/p7zip"
-    "DEST_MAN=${placeholder "man"}/share/man"
-    "DEST_SHARE_DOC=${placeholder "doc"}/share/doc/p7zip"
-  ];
+  src = null;
+  dontUnpack = true;
 
   outputs = [
     "out"
@@ -71,28 +30,24 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   setupHook = ./setup-hook.sh;
-  passthru.updateScript = ./update.sh;
 
-  meta = with lib; {
-    homepage = "https://github.com/p7zip-project/p7zip";
-    description = "New p7zip fork with additional codecs and improvements (forked from https://sourceforge.net/projects/p7zip/)";
-    license =
-      with licenses;
-      # p7zip code is largely lgpl2Plus
-      # CPP/7zip/Compress/LzfseDecoder.cpp is bsd3
-      [
-        lgpl2Plus # and
-        bsd3
-      ]
-      ++
-        # and CPP/7zip/Compress/Rar* are unfree with the unRAR license restriction
-        # the unRAR compression code is disabled by default
-        lib.optionals enableUnfree [ unfree ];
-    maintainers = with maintainers; [
+  installPhase = ''
+    runHook preInstall
+
+    mkdir $out $lib $doc $man
+    ln -s ${outBin} $out/bin
+
+    runHook postInstall
+  '';
+
+  meta = {
+    inherit (_7zz'.meta) homepage license;
+    description = "Symlinks to the _7zz package to maintain compatibility";
+    maintainers = with lib.maintainers; [
       raskin
       jk
     ];
-    platforms = platforms.unix;
+    platforms = lib.platforms.unix;
     mainProgram = "7z";
   };
 })
diff --git a/pkgs/tools/archivers/p7zip/update.sh b/pkgs/tools/archivers/p7zip/update.sh
deleted file mode 100755
index 9ba67894b806..000000000000
--- a/pkgs/tools/archivers/p7zip/update.sh
+++ /dev/null
@@ -1,47 +0,0 @@
-#! /usr/bin/env nix-shell
-#! nix-shell -i bash -p coreutils gnused curl jq
-set -euo pipefail
-cd "$(dirname "${BASH_SOURCE[0]}")"
-
-DRV_DIR="$PWD"
-
-OLD_VERSION="$(sed -nE 's/\s*version = "(.*)".*/\1/p' ./default.nix)"
-
-NEW_VERSION="$(curl https://api.github.com/repos/p7zip-project/p7zip/releases/latest | jq .tag_name -r | tr -d 'v')"
-
-echo "comparing versions $OLD_VERSION => $NEW_VERSION"
-if [[ "$OLD_VERSION" == "$NEW_VERSION" ]]; then
-    echo "Already up to date! Doing nothing"
-    exit 0
-fi
-
-NIXPKGS_ROOT="$(realpath "$DRV_DIR/../../../..")"
-
-echo "getting free source hash"
-OLD_FREE_HASH="$(nix-instantiate --eval --strict -E "with import $NIXPKGS_ROOT {}; p7zip.src.drvAttrs.outputHash" | tr -d '"')"
-echo "getting unfree source hash"
-OLD_UNFREE_HASH="$(nix-instantiate --eval --strict -E "with import $NIXPKGS_ROOT {}; (p7zip.override { enableUnfree = true; }).src.drvAttrs.outputHash" | tr -d '"')"
-
-
-NEW_FREE_HASH=$(nix-prefetch -f "$NIXPKGS_ROOT" -E "p7zip.src" --rev "v$NEW_VERSION")
-
-NEW_UNFREE_OUT=$(nix-prefetch -f "$NIXPKGS_ROOT" -E "(p7zip.override { enableUnfree = true; }).src" --rev "v$NEW_VERSION" --output raw --print-path)
-# first line of raw output is the hash
-NEW_UNFREE_HASH="$(echo "$NEW_UNFREE_OUT" | sed -n 1p)"
-# second line of raw output is the src path
-NEW_UNFREE_SRC="$(echo "$NEW_UNFREE_OUT" | sed -n 2p)"
-# make sure to nuke the unfree src from the updater's machine
-# > the license requires that you agree to these use restrictions, or you must remove the software (source and binary) from your hard disks
-# https://fedoraproject.org/wiki/Licensing:Unrar
-nix-store --delete "$NEW_UNFREE_SRC"
-
-
-echo "updating version"
-sed -i "s/version = \"$OLD_VERSION\";/version = \"$NEW_VERSION\";/" "$DRV_DIR/default.nix"
-
-echo "updating free hash"
-sed -i "s@free = \"$OLD_FREE_HASH\";@free = \"$NEW_FREE_HASH\";@" "$DRV_DIR/default.nix"
-echo "updating unfree hash"
-sed -i "s@unfree = \"$OLD_UNFREE_HASH\";@unfree = \"$NEW_UNFREE_HASH\";@" "$DRV_DIR/default.nix"
-
-echo "done"
