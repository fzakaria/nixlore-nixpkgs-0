From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] surge: migrate to by-name
Date: Wed, 06 Aug 2025 20:16:18 +0000
Message-ID: <431574.patch.6260e19a95f6@nixpkgs.nixlore.dev>
In-Reply-To: <431574@nixpkgs.nixlore.dev>
References: <431574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431574/commits/6260e19a95f6254895961d43fa4e515a42498a14
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

surge: refactor package definitions and meta
---
 pkgs/applications/audio/surge/default.nix | 108 ----------------------
 pkgs/by-name/su/surge/package.nix         | 108 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |   4 -
 3 files changed, 108 insertions(+), 112 deletions(-)
 delete mode 100644 pkgs/applications/audio/surge/default.nix
 create mode 100644 pkgs/by-name/su/surge/package.nix

diff --git a/pkgs/applications/audio/surge/default.nix b/pkgs/applications/audio/surge/default.nix
deleted file mode 100644
index 5f65fab87578..000000000000
--- a/pkgs/applications/audio/surge/default.nix
+++ /dev/null
@@ -1,108 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchurl,
-  fetchpatch,
-  fetchFromGitHub,
-  cmake,
-  git,
-  pkg-config,
-  python3,
-  cairo,
-  libsndfile,
-  libxcb,
-  libxkbcommon,
-  xcbutil,
-  xcbutilcursor,
-  xcbutilkeysyms,
-  zenity,
-  curl,
-  rsync,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "surge";
-  version = "1.9.0";
-
-  src = fetchurl {
-    url = "https://github.com/surge-synthesizer/releases/releases/download/${version}/SurgeSrc_${version}.tgz";
-    sha256 = "00af4lfcipl0rn0dn4gfipx7nbk8ym1mrmji8v0ar98frsrpxg4k";
-  };
-
-  extraContent = fetchFromGitHub {
-    owner = "surge-synthesizer";
-    repo = "surge-extra-content";
-    # rev from: https://github.com/surge-synthesizer/surge/blob/release_1.8.1/cmake/stage-extra-content.cmake#L6
-    # or: https://github.com/surge-synthesizer/surge/blob/main/cmake/stage-extra-content.cmake
-    # SURGE_EXTRA_CONTENT_HASH
-    rev = "afc591cc06d9adc3dc8dc515a55c66873fa10296";
-    sha256 = "1wqv86l70nwlrb10n47rib80f47a96j9qqg8w5dv46ys1sq2nz7z";
-  };
-
-  patches = [
-    # Fix build error due to newer glibc version by upgrading lib "catch 2"
-    # Issue: https://github.com/surge-synthesizer/surge/pull/4843
-    # Patch: https://github.com/surge-synthesizer/surge/pull/4845
-    (fetchpatch {
-      url = "https://github.com/surge-synthesizer/surge/commit/7a552038bab4b000d188ae425aa97963dc91db17.patch";
-      sha256 = "sha256-5Flf0uJqEK6e+sadB+vr6phdvvdZYXcFFfm4ywhAeW0=";
-      name = "glibc_build_fix.patch";
-    })
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    git
-    pkg-config
-    python3
-  ];
-
-  buildInputs = [
-    cairo
-    libsndfile
-    libxcb
-    libxkbcommon
-    xcbutil
-    xcbutilcursor
-    xcbutilkeysyms
-    zenity
-    curl
-    rsync
-  ];
-
-  postPatch = ''
-    substituteInPlace src/common/SurgeStorage.cpp \
-      --replace "/usr/share/Surge" "$out/share/surge"
-    substituteInPlace src/linux/UserInteractionsLinux.cpp \
-      --replace '"zenity' '"${zenity}/bin/zenity'
-    patchShebangs scripts/linux/
-    cp -r $extraContent/Skins/ resources/data/skins
-  '';
-
-  installPhase = ''
-    cd ..
-    cmake --build build --config Release --target install-everything-global
-  '';
-
-  doInstallCheck = true;
-
-  installCheckPhase = ''
-    export HOME=$(mktemp -d)
-    export SURGE_DISABLE_NETWORK_TESTS=TRUE
-    build/surge-headless
-  '';
-
-  meta = with lib; {
-    description = ''
-      LV2 & VST3 synthesizer plug-in (previously released as Vember Audio
-      Surge)
-    '';
-    homepage = "https://surge-synthesizer.github.io";
-    license = licenses.gpl3;
-    platforms = [ "x86_64-linux" ];
-    maintainers = with maintainers; [
-      magnetophon
-      orivej
-    ];
-  };
-}
diff --git a/pkgs/by-name/su/surge/package.nix b/pkgs/by-name/su/surge/package.nix
new file mode 100644
index 000000000000..f5496d621092
--- /dev/null
+++ b/pkgs/by-name/su/surge/package.nix
@@ -0,0 +1,108 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  fetchpatch,
+  fetchFromGitHub,
+  cmake,
+  gitMinimal,
+  pkg-config,
+  python3,
+  cairo,
+  libsndfile,
+  libxcb,
+  libxkbcommon,
+  xcbutil,
+  xcbutilcursor,
+  xcbutilkeysyms,
+  zenity,
+  curl,
+  rsync,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "surge";
+  version = "1.9.0";
+
+  src = fetchurl {
+    url = "https://github.com/surge-synthesizer/releases/releases/download/${finalAttrs.version}/SurgeSrc_${finalAttrs.version}.tgz";
+    hash = "sha256-k7x+s84OpazARlHWXEP1aC57+o3uEduAzYDeyBwlTgE=";
+  };
+
+  extraContent = fetchFromGitHub {
+    owner = "surge-synthesizer";
+    repo = "surge-extra-content";
+    # rev from: https://github.com/surge-synthesizer/surge/blob/release_1.8.1/cmake/stage-extra-content.cmake#L6
+    # or: https://github.com/surge-synthesizer/surge/blob/main/cmake/stage-extra-content.cmake
+    # SURGE_EXTRA_CONTENT_HASH
+    rev = "afc591cc06d9adc3dc8dc515a55c66873fa10296";
+    hash = "sha256-/3wrsA7aG7Jb4ehhnKRJ6hAH0Ir5EAvCypRbcKhBG/M=";
+  };
+
+  patches = [
+    # Fix build error due to newer glibc version by upgrading lib "catch 2"
+    # Issue: https://github.com/surge-synthesizer/surge/pull/4843
+    # Patch: https://github.com/surge-synthesizer/surge/pull/4845
+    (fetchpatch {
+      url = "https://github.com/surge-synthesizer/surge/commit/7a552038bab4b000d188ae425aa97963dc91db17.patch";
+      hash = "sha256-5Flf0uJqEK6e+sadB+vr6phdvvdZYXcFFfm4ywhAeW0=";
+      name = "glibc_build_fix.patch";
+    })
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    gitMinimal
+    pkg-config
+    python3
+  ];
+
+  buildInputs = [
+    cairo
+    libsndfile
+    libxcb
+    libxkbcommon
+    xcbutil
+    xcbutilcursor
+    xcbutilkeysyms
+    zenity
+    curl
+    rsync
+  ];
+
+  postPatch = ''
+    substituteInPlace src/common/SurgeStorage.cpp \
+      --replace "/usr/share/Surge" "$out/share/surge"
+    substituteInPlace src/linux/UserInteractionsLinux.cpp \
+      --replace '"zenity' '"${zenity}/bin/zenity'
+    patchShebangs scripts/linux/
+    cp -r $extraContent/Skins/ resources/data/skins
+  '';
+
+  installPhase = ''
+    cd ..
+    cmake --build build --config Release --target install-everything-global
+  '';
+
+  doInstallCheck = true;
+
+  installCheckPhase = ''
+    export HOME=$(mktemp -d)
+    export SURGE_DISABLE_NETWORK_TESTS=TRUE
+    build/surge-headless
+  '';
+
+  meta = {
+    description = ''
+      LV2 & VST3 synthesizer plug-in (previously released as Vember Audio
+      Surge)
+    '';
+    homepage = "https://surge-synthesizer.github.io";
+    license = lib.licenses.gpl3;
+    platforms = [ "x86_64-linux" ];
+    maintainers = with lib.maintainers; [
+      magnetophon
+      orivej
+    ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7ac9c28a4466..9f950b222b31 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13562,10 +13562,6 @@ with pkgs;
     pythonBindings = true;
   };
 
-  surge = callPackage ../applications/audio/surge {
-    git = gitMinimal;
-  };
-
   supersonic-wayland = supersonic.override {
     waylandSupport = true;
   };
