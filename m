From: "Peter H. Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] strawberry: move to pkgs/by-name
Date: Sat, 19 Jul 2025 15:10:51 +0000
Message-ID: <426686.patch.f90b013049e5@nixpkgs.nixlore.dev>
In-Reply-To: <426686@nixpkgs.nixlore.dev>
References: <426686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426686/commits/f90b013049e53bce57050d2cef0f92aebea220c4
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/audio/strawberry/default.nix | 125 ------------------
 pkgs/by-name/st/strawberry/package.nix        | 123 +++++++++++++++++
 pkgs/top-level/all-packages.nix               |   4 -
 3 files changed, 123 insertions(+), 129 deletions(-)
 delete mode 100644 pkgs/applications/audio/strawberry/default.nix
 create mode 100644 pkgs/by-name/st/strawberry/package.nix

diff --git a/pkgs/applications/audio/strawberry/default.nix b/pkgs/applications/audio/strawberry/default.nix
deleted file mode 100644
index e1c70ed591ff..000000000000
--- a/pkgs/applications/audio/strawberry/default.nix
+++ /dev/null
@@ -1,125 +0,0 @@
-{
-  alsa-lib,
-  boost,
-  chromaprint,
-  cmake,
-  fetchFromGitHub,
-  fftw,
-  glib-networking,
-  gnutls,
-  gst_all_1,
-  kdsingleapplication,
-  lib,
-  libXdmcp,
-  libcdio,
-  libebur128,
-  libidn2,
-  libmtp,
-  libpthreadstubs,
-  libpulseaudio,
-  libselinux,
-  libsepol,
-  libtasn1,
-  ninja,
-  nix-update-script,
-  p11-kit,
-  pkg-config,
-  qtbase,
-  qttools,
-  sqlite,
-  stdenv,
-  taglib,
-  util-linux,
-  wrapQtAppsHook,
-  sparsehash,
-  rapidjson,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "strawberry";
-  version = "1.2.11";
-
-  src = fetchFromGitHub {
-    owner = "jonaski";
-    repo = pname;
-    rev = version;
-    hash = "sha256-AhNx2CdfE7ff3+L47X6lYPD8GA7imkDIJD5ESndn/cc=";
-  };
-
-  # the big strawberry shown in the context menu is *very* much in your face, so use the grey version instead
-  postPatch = ''
-    substituteInPlace src/context/contextalbum.cpp \
-      --replace pictures/strawberry.png pictures/strawberry-grey.png
-  '';
-
-  buildInputs =
-    [
-      alsa-lib
-      boost
-      chromaprint
-      fftw
-      gnutls
-      kdsingleapplication
-      libXdmcp
-      libcdio
-      libebur128
-      libidn2
-      libmtp
-      libpthreadstubs
-      libtasn1
-      qtbase
-      sqlite
-      taglib
-      sparsehash
-      rapidjson
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [
-      libpulseaudio
-      libselinux
-      libsepol
-      p11-kit
-    ]
-    ++ (with gst_all_1; [
-      glib-networking
-      gst-libav
-      gst-plugins-bad
-      gst-plugins-base
-      gst-plugins-good
-      gst-plugins-ugly
-      gstreamer
-    ]);
-
-  nativeBuildInputs =
-    [
-      cmake
-      ninja
-      pkg-config
-      qttools
-      wrapQtAppsHook
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [
-      util-linux
-    ];
-
-  cmakeFlags = [ (lib.cmakeBool "ENABLE_GPOD" false) ];
-
-  postInstall = ''
-    qtWrapperArgs+=(
-      --prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0"
-      --prefix GIO_EXTRA_MODULES : "${glib-networking.out}/lib/gio/modules"
-    )
-  '';
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    description = "Music player and music collection organizer";
-    homepage = "https://www.strawberrymusicplayer.org/";
-    changelog = "https://raw.githubusercontent.com/jonaski/strawberry/${version}/Changelog";
-    license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ peterhoeg ];
-    # upstream says darwin should work but they lack maintainers as of 0.6.6
-    platforms = lib.platforms.linux;
-    mainProgram = "strawberry";
-  };
-}
diff --git a/pkgs/by-name/st/strawberry/package.nix b/pkgs/by-name/st/strawberry/package.nix
new file mode 100644
index 000000000000..36add206b79c
--- /dev/null
+++ b/pkgs/by-name/st/strawberry/package.nix
@@ -0,0 +1,123 @@
+{
+  alsa-lib,
+  boost,
+  chromaprint,
+  cmake,
+  fetchFromGitHub,
+  fftw,
+  glib-networking,
+  gnutls,
+  gst_all_1,
+  kdsingleapplication,
+  lib,
+  libXdmcp,
+  libcdio,
+  libebur128,
+  libidn2,
+  libmtp,
+  libpthreadstubs,
+  libpulseaudio,
+  libselinux,
+  libsepol,
+  libtasn1,
+  ninja,
+  nix-update-script,
+  p11-kit,
+  pkg-config,
+  qt6,
+  sqlite,
+  stdenv,
+  taglib,
+  util-linux,
+  sparsehash,
+  rapidjson,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "strawberry";
+  version = "1.2.11";
+
+  src = fetchFromGitHub {
+    owner = "jonaski";
+    repo = "strawberry";
+    rev = finalAttrs.finalPackage.version;
+    hash = "sha256-AhNx2CdfE7ff3+L47X6lYPD8GA7imkDIJD5ESndn/cc=";
+  };
+
+  # the big strawberry shown in the context menu is *very* much in your face, so use the grey version instead
+  postPatch = ''
+    substituteInPlace src/context/contextalbum.cpp \
+      --replace-fail pictures/strawberry.png pictures/strawberry-grey.png
+  '';
+
+  buildInputs =
+    [
+      alsa-lib
+      boost
+      chromaprint
+      fftw
+      gnutls
+      kdsingleapplication
+      libXdmcp
+      libcdio
+      libebur128
+      libidn2
+      libmtp
+      libpthreadstubs
+      libtasn1
+      qt6.qtbase
+      sqlite
+      taglib
+      sparsehash
+      rapidjson
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      libpulseaudio
+      libselinux
+      libsepol
+      p11-kit
+    ]
+    ++ (with gst_all_1; [
+      glib-networking
+      gst-libav
+      gst-plugins-bad
+      gst-plugins-base
+      gst-plugins-good
+      gst-plugins-ugly
+      gstreamer
+    ]);
+
+  nativeBuildInputs =
+    [
+      cmake
+      ninja
+      pkg-config
+      qt6.qttools
+      qt6.wrapQtAppsHook
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      util-linux
+    ];
+
+  cmakeFlags = [ (lib.cmakeBool "ENABLE_GPOD" false) ];
+
+  postInstall = ''
+    qtWrapperArgs+=(
+      --prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0"
+      --prefix GIO_EXTRA_MODULES : "${glib-networking.out}/lib/gio/modules"
+    )
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Music player and music collection organizer";
+    homepage = "https://www.strawberrymusicplayer.org/";
+    changelog = "https://raw.githubusercontent.com/jonaski/strawberry/${finalAttrs.finalPackage.version}/Changelog";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ peterhoeg ];
+    # upstream says darwin should work but they lack maintainers as of 0.6.6
+    platforms = lib.platforms.linux;
+    mainProgram = "strawberry";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8c7c901b772c..9b778a7a40df 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2820,10 +2820,6 @@ with pkgs;
 
   sonobuoy = callPackage ../applications/networking/cluster/sonobuoy { };
 
-  strawberry-qt6 = qt6Packages.callPackage ../applications/audio/strawberry { };
-
-  strawberry = strawberry-qt6;
-
   schleuder = callPackage ../tools/security/schleuder { };
 
   schleuder-cli = callPackage ../tools/security/schleuder/cli { };
