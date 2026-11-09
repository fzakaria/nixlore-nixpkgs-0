From: "nolight132" <contact@nolight.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vicinae: 0.29.2 -> 0.30.0
Date: Mon, 09 Nov 2026 15:45:42 +0000
Message-ID: <585536.patch.109c92c77d85@nixpkgs.nixlore.dev>
In-Reply-To: <585536@nixpkgs.nixlore.dev>
References: <585536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585536/commits/109c92c77d85934c9521a2d5d5753c884757a435
X-GitHub-Login: nolight132
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update to 0.30.0, adapt upstream's Nix packaging and enable local dictation.

Diff: https://github.com/vicinaehq/vicinae/compare/v0.29.2...v0.30.0
Changelog: https://github.com/vicinaehq/vicinae/releases/tag/v0.30.0
---
 pkgs/by-name/vi/vicinae/package.nix | 103 +++++++++++++++++++++++-----
 pkgs/by-name/vi/vicinae/update.sh   |  46 ++++++++++---
 2 files changed, 125 insertions(+), 24 deletions(-)

diff --git a/pkgs/by-name/vi/vicinae/package.nix b/pkgs/by-name/vi/vicinae/package.nix
index ae5a452ac143..7349cecc475c 100644
--- a/pkgs/by-name/vi/vicinae/package.nix
+++ b/pkgs/by-name/vi/vicinae/package.nix
@@ -1,8 +1,10 @@
 {
   apple-sdk,
+  applyPatches,
   cmake,
   cmark-gfm,
   coreutils,
+  dos2unix,
   fetchFromGitHub,
   fetchNpmDeps,
   glaze,
@@ -21,11 +23,13 @@
   wayland,
   libxml2,
   udevCheckHook,
+  whisper-cpp,
+  withLocalAI ? true,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "vicinae";
-  version = "0.29.2";
+  version = "0.30.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -34,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "vicinaehq";
     repo = "vicinae";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9L9H1vVmPwTx2gvtWF7P5AwmlW1jtO4I80xXs9eyjuY=";
+    hash = "sha256-uZYp/eYUhO9udRfE2hLf/+zl4tEY49EzqBwH5IH8BF8=";
   };
 
   apiDeps = fetchNpmDeps {
@@ -47,22 +51,75 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-pEgqFgvdz7Bcc+LznCI+KlD1XEfUuWFWjS24MJ7sx3k=";
   };
 
-  cmakeFlags = lib.mapAttrsToList lib.cmakeFeature {
-    "VICINAE_GIT_TAG" = "v${finalAttrs.version}";
-    "VICINAE_PROVENANCE" = "nix";
-    "INSTALL_NODE_MODULES" = "OFF";
-    "USE_SYSTEM_CMARK_GFM" = "ON";
-    "USE_SYSTEM_GLAZE" = "ON";
-    "USE_SYSTEM_NUMEN" = "ON";
-    "USE_SYSTEM_KF6" = "ON";
-    "USE_SYSTEM_QT_KEYCHAIN" = "ON";
-    "BUNDLE_SOULVER_CORE" = "OFF";
-    "CMAKE_INSTALL_PREFIX" = placeholder "out";
-    "CMAKE_INSTALL_DATAROOTDIR" = "share";
-    "CMAKE_INSTALL_BINDIR" = "bin";
-    "CMAKE_INSTALL_LIBDIR" = "lib";
+  # Ported from upstream
+  mathText = applyPatches {
+    name = "jkqtmathtext-source";
+    src = fetchFromGitHub {
+      owner = "jkriege2";
+      repo = "JKQtPlotter";
+      rev = "d9b6f18eac22f5e9959a5415d7ba0d8780f24585";
+      hash = "sha256-F1ffLmvJmF+k3l+d1usEgXo5A6MD7bReldM2rsaxiB0=";
+    };
+    nativeBuildInputs = [ dos2unix ];
+    prePatch = ''
+      dos2unix \
+        lib/jkqtcommon/CMakeLists.txt \
+        lib/jkqtcommon/jkqtpbasicimagetools.cpp \
+        lib/jkqtcommon/jkqtpdebuggingtools.cpp \
+        lib/jkqtcommon/jkqttools.cpp \
+        lib/jkqtcommon/jkqttools.h \
+        lib/jkqtmathtext/CMakeLists.txt
+    '';
+    patches = [
+      "${finalAttrs.src}/cmake/patches/jkqtmathtext-implication.patch"
+      "${finalAttrs.src}/cmake/patches/jkqtmathtext-font-discovery.patch"
+      "${finalAttrs.src}/cmake/patches/jkqtmathtext-latex-braces.patch"
+      "${finalAttrs.src}/cmake/patches/jkqtmathtext-no-widgets.patch"
+    ];
+  };
+
+  # Upstream forces a universal build and ad-hoc signs the framework with codesign
+  # in a post-build step. Nix builds for one system and signs during fixup.
+  mediaRemoteAdapter = applyPatches {
+    name = "mediaremote-adapter-source";
+    src = fetchFromGitHub {
+      owner = "ungive";
+      repo = "mediaremote-adapter";
+      rev = "0e82bf1c44ec39554fbfc402ec88a48c6ae2a0fd";
+      hash = "sha256-1bbSKIBKptGSWq5ioeLYKQVhzxcJQk68p+0j2PO63JY=";
+    };
+    postPatch = ''
+      substituteInPlace CMakeLists.txt \
+        --replace-fail 'set(CMAKE_OSX_ARCHITECTURES "x86_64;arm64")' "" \
+        --replace-fail "COMMAND codesign" "COMMAND true"
+    '';
   };
 
+  cmakeFlags =
+    lib.mapAttrsToList lib.cmakeFeature {
+      "VICINAE_GIT_TAG" = finalAttrs.src.tag;
+      "VICINAE_PROVENANCE" = "nix";
+      "INSTALL_NODE_MODULES" = "OFF";
+      "USE_SYSTEM_CMARK_GFM" = "ON";
+      "USE_SYSTEM_GLAZE" = "ON";
+      "USE_SYSTEM_NUMEN" = "ON";
+      "USE_SYSTEM_KF6" = "ON";
+      "USE_SYSTEM_QT_KEYCHAIN" = "ON";
+      "BUNDLE_SOULVER_CORE" = "OFF";
+      "USE_SYSTEM_INFERENCE_ENGINES" = "ON";
+      "CMAKE_INSTALL_PREFIX" = placeholder "out";
+      "CMAKE_INSTALL_DATAROOTDIR" = "share";
+      "CMAKE_INSTALL_BINDIR" = "bin";
+      "CMAKE_INSTALL_LIBDIR" = "lib";
+      "FETCHCONTENT_SOURCE_DIR_JKQTMATHTEXT" = "${finalAttrs.mathText}";
+    }
+    ++ [
+      (lib.cmakeBool "LOCAL_AI" withLocalAI)
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_MEDIAREMOTEADAPTER" "${finalAttrs.mediaRemoteAdapter}")
+    ];
+
   nativeBuildInputs = [
     cmake
     ninja
@@ -87,10 +144,18 @@ stdenv.mkDerivation (finalAttrs: {
     qt6.qtbase
     qt6.qtdeclarative
     qt6.qtimageformats
+    qt6.qtmultimedia
     qt6.qtsvg
     qt6.qtshadertools
     libxml2
   ]
+  ++ lib.optionals withLocalAI [
+    # Only the whisper and parakeet libraries are used.
+    (whisper-cpp.override {
+      withSDL = false;
+      withFFmpegSupport = false;
+    })
+  ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     kdePackages.layer-shell-qt
     qt6.qtwayland
@@ -128,6 +193,12 @@ stdenv.mkDerivation (finalAttrs: {
     install -Dm644 Info.plist "$app/Contents/Info.plist"
     install -Dm644 ../extra/vicinae.icns "$app/Contents/Resources/vicinae.icns"
     cp -r ../extra/themes "$app/Contents/Resources/themes"
+    install -Dm755 ${finalAttrs.mediaRemoteAdapter}/bin/mediaremote-adapter.pl \
+      "$app/Contents/Resources/mediaremote-adapter.pl"
+    install -d "$app/Contents/Frameworks"
+    cp -R _deps/mediaremoteadapter-build/MediaRemoteAdapter.framework "$app/Contents/Frameworks/"
+    rm -rf "$app/Contents/Frameworks/MediaRemoteAdapter.framework/Versions/A/Headers"
+    rm -f "$app/Contents/Frameworks/MediaRemoteAdapter.framework/Headers"
     rm -f "$out/bin/vicinae"
   '';
 
diff --git a/pkgs/by-name/vi/vicinae/update.sh b/pkgs/by-name/vi/vicinae/update.sh
index 5819a8cbf5f9..434ec70bed19 100755
--- a/pkgs/by-name/vi/vicinae/update.sh
+++ b/pkgs/by-name/vi/vicinae/update.sh
@@ -4,28 +4,58 @@
 
 set -euo pipefail
 
-version=$(curl -s "https://api.github.com/repos/vicinaehq/vicinae/releases/latest" | jq -r ".tag_name" | tr -d v)
+version=$(curl -fsSL "https://api.github.com/repos/vicinaehq/vicinae/releases/latest" | jq -er '.tag_name | ltrimstr("v")')
 
 if [[ "$UPDATE_NIX_OLD_VERSION" == "$version" ]]; then
   echo "Already up to date!"
   exit 0
 fi
 
-pushd "$(mktemp -d)"
-curl -s "https://raw.githubusercontent.com/vicinaehq/vicinae/v${version}/src/typescript/api/package-lock.json" -o api-package-lock.json
-curl -s "https://raw.githubusercontent.com/vicinaehq/vicinae/v${version}/src/typescript/extension-manager/package-lock.json" -o extension-manager-package-lock.json
+PACKAGE_ROOT=$(dirname "$(realpath "${BASH_SOURCE[0]}")")
+NIXPKGS_ROOT=$(realpath "$PACKAGE_ROOT"/../../../..)
+tempDir=$(mktemp -d)
+trap 'rm -rf "$tempDir"' EXIT
+
+pushd "$tempDir"
+curl -fsSL "https://raw.githubusercontent.com/vicinaehq/vicinae/v${version}/src/typescript/api/package-lock.json" -o api-package-lock.json
+curl -fsSL "https://raw.githubusercontent.com/vicinaehq/vicinae/v${version}/src/typescript/extension-manager/package-lock.json" -o extension-manager-package-lock.json
+curl -fsSL "https://raw.githubusercontent.com/vicinaehq/vicinae/v${version}/cmake/MathText.cmake" -o MathText.cmake
+curl -fsSL "https://raw.githubusercontent.com/vicinaehq/vicinae/v${version}/cmake/MediaRemoteAdapter.cmake" -o MediaRemoteAdapter.cmake
 newApiDepsHash=$(prefetch-npm-deps api-package-lock.json)
 newExtensionManagerDepsHash=$(prefetch-npm-deps extension-manager-package-lock.json)
 popd
 
-PACKAGE_ROOT=$(dirname "${BASH_SOURCE[0]}")
-NIXPKGS_ROOT=$(realpath "$PACKAGE_ROOT"/../../../..)
-
 oldApiDepsHash=$(nix-instantiate --eval --strict --expr \
   "(import \"$NIXPKGS_ROOT\" {}).vicinae.apiDeps.hash" | tr -d '"')
 oldExtensionManagerDepsHash=$(nix-instantiate --eval --strict --expr \
   "(import \"$NIXPKGS_ROOT\" {}).vicinae.extensionManagerDeps.hash" | tr -d '"')
 
-update-source-version vicinae "$version"
+cd "$NIXPKGS_ROOT"
+update-source-version vicinae "$version" --ignore-same-version --ignore-same-hash
 sed -i "s@$oldApiDepsHash@$newApiDepsHash@g" "$PACKAGE_ROOT"/package.nix
 sed -i "s@$oldExtensionManagerDepsHash@$newExtensionManagerDepsHash@g" "$PACKAGE_ROOT"/package.nix
+
+mathTextUrl=$(sed -nE 's@^[[:space:]]*URL (https://github.com/jkriege2/JKQtPlotter/archive/[a-f0-9]+\.tar\.gz)[[:space:]]*$@\1@p' "$tempDir/MathText.cmake")
+mediaRemoteUrl=$(sed -nE 's@^[[:space:]]*URL (https://github.com/ungive/mediaremote-adapter/archive/[a-f0-9]+\.tar\.gz)[[:space:]]*$@\1@p' "$tempDir/MediaRemoteAdapter.cmake")
+: "${mathTextUrl:?Could not find the JKQtPlotter source URL}"
+: "${mediaRemoteUrl:?Could not find the mediaremote-adapter source URL}"
+
+mathTextRev=${mathTextUrl##*/}
+mathTextRev=${mathTextRev%.tar.gz}
+oldMathTextRev=$(nix-instantiate --eval --strict -A vicinae.mathText.src.rev | tr -d '"')
+if [[ "$oldMathTextRev" != "$mathTextRev" ]]; then
+  mathTextHash=$(nix-prefetch-url --unpack "$mathTextUrl")
+  mathTextHash=$(nix --extra-experimental-features nix-command hash to-sri --type sha256 "$mathTextHash")
+  update-source-version vicinae "$version" "$mathTextHash" \
+    --source-key=mathText.src --rev="$mathTextRev" --ignore-same-version --ignore-same-hash
+fi
+
+mediaRemoteRev=${mediaRemoteUrl##*/}
+mediaRemoteRev=${mediaRemoteRev%.tar.gz}
+oldMediaRemoteRev=$(nix-instantiate --eval --strict -A vicinae.mediaRemoteAdapter.src.rev | tr -d '"')
+if [[ "$oldMediaRemoteRev" != "$mediaRemoteRev" ]]; then
+  mediaRemoteHash=$(nix-prefetch-url --unpack "$mediaRemoteUrl")
+  mediaRemoteHash=$(nix --extra-experimental-features nix-command hash to-sri --type sha256 "$mediaRemoteHash")
+  update-source-version vicinae "$version" "$mediaRemoteHash" \
+    --source-key=mediaRemoteAdapter.src --rev="$mediaRemoteRev" --ignore-same-version --ignore-same-hash
+fi
