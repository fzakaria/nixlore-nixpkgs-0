From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] p7zip: migrate to by-name
Date: Mon, 10 Nov 2025 17:31:23 +0000
Message-ID: <460404.patch.fbbab1eff53a@nixpkgs.nixlore.dev>
In-Reply-To: <460404@nixpkgs.nixlore.dev>
References: <460404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460404/commits/fbbab1eff53ab5f9afbc743b51c5875e0edaffa1
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/p7/p7zip-rar/package.nix    |  7 ++
 pkgs/by-name/p7/p7zip/package.nix        | 98 ++++++++++++++++++++++++
 pkgs/by-name/p7/p7zip/setup-hook.sh      |  5 ++
 pkgs/by-name/p7/p7zip/update.sh          | 47 ++++++++++++
 pkgs/tools/archivers/p7zip/default.nix   | 98 ------------------------
 pkgs/tools/archivers/p7zip/setup-hook.sh |  5 --
 pkgs/tools/archivers/p7zip/update.sh     | 47 ------------
 pkgs/top-level/all-packages.nix          |  3 -
 8 files changed, 157 insertions(+), 153 deletions(-)
 create mode 100644 pkgs/by-name/p7/p7zip-rar/package.nix
 create mode 100644 pkgs/by-name/p7/p7zip/package.nix
 create mode 100644 pkgs/by-name/p7/p7zip/setup-hook.sh
 create mode 100755 pkgs/by-name/p7/p7zip/update.sh
 delete mode 100644 pkgs/tools/archivers/p7zip/default.nix
 delete mode 100644 pkgs/tools/archivers/p7zip/setup-hook.sh
 delete mode 100755 pkgs/tools/archivers/p7zip/update.sh

diff --git a/pkgs/by-name/p7/p7zip-rar/package.nix b/pkgs/by-name/p7/p7zip-rar/package.nix
new file mode 100644
index 000000000000..a8a73869168f
--- /dev/null
+++ b/pkgs/by-name/p7/p7zip-rar/package.nix
@@ -0,0 +1,7 @@
+{
+  p7zip,
+}:
+
+p7zip.override {
+  enableUnfree = true;
+}
diff --git a/pkgs/by-name/p7/p7zip/package.nix b/pkgs/by-name/p7/p7zip/package.nix
new file mode 100644
index 000000000000..0c7578b441df
--- /dev/null
+++ b/pkgs/by-name/p7/p7zip/package.nix
@@ -0,0 +1,98 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  enableUnfree ? false,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "p7zip";
+  version = "17.06";
+
+  src = fetchFromGitHub {
+    owner = "p7zip-project";
+    repo = "p7zip";
+    rev = "v${finalAttrs.version}";
+    sha256 =
+      {
+        free = "sha256-NHlacZFal4xMYyFMshibeAw86cS1RXXyXweXKFHQAT8=";
+        unfree = "sha256-kSJHgnuUxO9DJwSOE1hffp9PfU39V+VE87I3CpeRGiY=";
+      }
+      .${if enableUnfree then "unfree" else "free"};
+    # remove the unRAR related code from the src drv
+    # > the license requires that you agree to these use restrictions,
+    # > or you must remove the software (source and binary) from your hard disks
+    # https://fedoraproject.org/wiki/Licensing:Unrar
+    postFetch = lib.optionalString (!enableUnfree) ''
+      rm -r $out/CPP/7zip/Compress/Rar*
+      find $out -name makefile'*' -exec sed -i '/Rar/d' {} +
+    '';
+  };
+
+  # Default makefile is full of impurities on Darwin. The patch doesn't hurt Linux so I'm leaving it unconditional
+  postPatch = ''
+    sed -i '/CC=\/usr/d' makefile.macosx_llvm_64bits
+    # Avoid writing timestamps into compressed manpages
+    # to maintain determinism.
+    substituteInPlace install.sh --replace 'gzip' 'gzip -n'
+    chmod +x install.sh
+
+    # I think this is a typo and should be CXX? Either way let's kill it
+    sed -i '/XX=\/usr/d' makefile.macosx_llvm_64bits
+  ''
+  + lib.optionalString (stdenv.buildPlatform != stdenv.hostPlatform) ''
+    substituteInPlace makefile.machine \
+      --replace 'CC=gcc'  'CC=${stdenv.cc.targetPrefix}gcc' \
+      --replace 'CXX=g++' 'CXX=${stdenv.cc.targetPrefix}g++'
+  '';
+
+  preConfigure = ''
+    buildFlags=all3
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    cp makefile.macosx_llvm_64bits makefile.machine
+  '';
+
+  enableParallelBuilding = true;
+  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-Wno-error=c++11-narrowing";
+
+  makeFlags = [
+    "DEST_BIN=${placeholder "out"}/bin"
+    "DEST_SHARE=${placeholder "lib"}/lib/p7zip"
+    "DEST_MAN=${placeholder "man"}/share/man"
+    "DEST_SHARE_DOC=${placeholder "doc"}/share/doc/p7zip"
+  ];
+
+  outputs = [
+    "out"
+    "lib"
+    "doc"
+    "man"
+  ];
+
+  setupHook = ./setup-hook.sh;
+  passthru.updateScript = ./update.sh;
+
+  meta = with lib; {
+    homepage = "https://github.com/p7zip-project/p7zip";
+    description = "New p7zip fork with additional codecs and improvements (forked from https://sourceforge.net/projects/p7zip/)";
+    license =
+      with licenses;
+      # p7zip code is largely lgpl2Plus
+      # CPP/7zip/Compress/LzfseDecoder.cpp is bsd3
+      [
+        lgpl2Plus # and
+        bsd3
+      ]
+      ++
+        # and CPP/7zip/Compress/Rar* are unfree with the unRAR license restriction
+        # the unRAR compression code is disabled by default
+        lib.optionals enableUnfree [ unfree ];
+    maintainers = with maintainers; [
+      raskin
+      jk
+    ];
+    platforms = platforms.unix;
+    mainProgram = "7z";
+  };
+})
diff --git a/pkgs/by-name/p7/p7zip/setup-hook.sh b/pkgs/by-name/p7/p7zip/setup-hook.sh
new file mode 100644
index 000000000000..4dc88f07c0bd
--- /dev/null
+++ b/pkgs/by-name/p7/p7zip/setup-hook.sh
@@ -0,0 +1,5 @@
+unpackCmdHooks+=(_try7zip)
+_try7zip() {
+    if ! [[ "$curSrc" =~ \.7z$ ]]; then return 1; fi
+    7z x "$curSrc"
+}
diff --git a/pkgs/by-name/p7/p7zip/update.sh b/pkgs/by-name/p7/p7zip/update.sh
new file mode 100755
index 000000000000..9ba67894b806
--- /dev/null
+++ b/pkgs/by-name/p7/p7zip/update.sh
@@ -0,0 +1,47 @@
+#! /usr/bin/env nix-shell
+#! nix-shell -i bash -p coreutils gnused curl jq
+set -euo pipefail
+cd "$(dirname "${BASH_SOURCE[0]}")"
+
+DRV_DIR="$PWD"
+
+OLD_VERSION="$(sed -nE 's/\s*version = "(.*)".*/\1/p' ./default.nix)"
+
+NEW_VERSION="$(curl https://api.github.com/repos/p7zip-project/p7zip/releases/latest | jq .tag_name -r | tr -d 'v')"
+
+echo "comparing versions $OLD_VERSION => $NEW_VERSION"
+if [[ "$OLD_VERSION" == "$NEW_VERSION" ]]; then
+    echo "Already up to date! Doing nothing"
+    exit 0
+fi
+
+NIXPKGS_ROOT="$(realpath "$DRV_DIR/../../../..")"
+
+echo "getting free source hash"
+OLD_FREE_HASH="$(nix-instantiate --eval --strict -E "with import $NIXPKGS_ROOT {}; p7zip.src.drvAttrs.outputHash" | tr -d '"')"
+echo "getting unfree source hash"
+OLD_UNFREE_HASH="$(nix-instantiate --eval --strict -E "with import $NIXPKGS_ROOT {}; (p7zip.override { enableUnfree = true; }).src.drvAttrs.outputHash" | tr -d '"')"
+
+
+NEW_FREE_HASH=$(nix-prefetch -f "$NIXPKGS_ROOT" -E "p7zip.src" --rev "v$NEW_VERSION")
+
+NEW_UNFREE_OUT=$(nix-prefetch -f "$NIXPKGS_ROOT" -E "(p7zip.override { enableUnfree = true; }).src" --rev "v$NEW_VERSION" --output raw --print-path)
+# first line of raw output is the hash
+NEW_UNFREE_HASH="$(echo "$NEW_UNFREE_OUT" | sed -n 1p)"
+# second line of raw output is the src path
+NEW_UNFREE_SRC="$(echo "$NEW_UNFREE_OUT" | sed -n 2p)"
+# make sure to nuke the unfree src from the updater's machine
+# > the license requires that you agree to these use restrictions, or you must remove the software (source and binary) from your hard disks
+# https://fedoraproject.org/wiki/Licensing:Unrar
+nix-store --delete "$NEW_UNFREE_SRC"
+
+
+echo "updating version"
+sed -i "s/version = \"$OLD_VERSION\";/version = \"$NEW_VERSION\";/" "$DRV_DIR/default.nix"
+
+echo "updating free hash"
+sed -i "s@free = \"$OLD_FREE_HASH\";@free = \"$NEW_FREE_HASH\";@" "$DRV_DIR/default.nix"
+echo "updating unfree hash"
+sed -i "s@unfree = \"$OLD_UNFREE_HASH\";@unfree = \"$NEW_UNFREE_HASH\";@" "$DRV_DIR/default.nix"
+
+echo "done"
diff --git a/pkgs/tools/archivers/p7zip/default.nix b/pkgs/tools/archivers/p7zip/default.nix
deleted file mode 100644
index 0c7578b441df..000000000000
--- a/pkgs/tools/archivers/p7zip/default.nix
+++ /dev/null
@@ -1,98 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  enableUnfree ? false,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "p7zip";
-  version = "17.06";
-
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
-
-  outputs = [
-    "out"
-    "lib"
-    "doc"
-    "man"
-  ];
-
-  setupHook = ./setup-hook.sh;
-  passthru.updateScript = ./update.sh;
-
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
-      raskin
-      jk
-    ];
-    platforms = platforms.unix;
-    mainProgram = "7z";
-  };
-})
diff --git a/pkgs/tools/archivers/p7zip/setup-hook.sh b/pkgs/tools/archivers/p7zip/setup-hook.sh
deleted file mode 100644
index 4dc88f07c0bd..000000000000
--- a/pkgs/tools/archivers/p7zip/setup-hook.sh
+++ /dev/null
@@ -1,5 +0,0 @@
-unpackCmdHooks+=(_try7zip)
-_try7zip() {
-    if ! [[ "$curSrc" =~ \.7z$ ]]; then return 1; fi
-    7z x "$curSrc"
-}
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
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 595f98e9eb3d..f758854dafcb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3631,9 +3631,6 @@ with pkgs;
     protobuf = protobuf_21;
   };
 
-  p7zip = callPackage ../tools/archivers/p7zip { };
-  p7zip-rar = p7zip.override { enableUnfree = true; };
-
   packagekit = callPackage ../tools/package-management/packagekit { };
 
   pakcs = callPackage ../development/compilers/pakcs { };
