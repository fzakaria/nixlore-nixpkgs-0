From: "pinpox" <git@pablo.tools>
To: nixpkgs@nixlore.dev
Subject: [PATCH 040/100] rawtherapee: move to by-name, refactor, fix #475835
Date: Tue, 03 Feb 2026 01:31:58 +0000
Message-ID: <486455.patch.99272b9b227c@nixpkgs.nixlore.dev>
In-Reply-To: <486455@nixpkgs.nixlore.dev>
References: <486455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486455/commits/99272b9b227c82b37d190b23f2321f42f5ea304d
X-GitHub-Login: Naitrate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../graphics/rawtherapee/default.nix          | 150 -----------------
 pkgs/by-name/ra/rawtherapee/package.nix       | 154 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   4 -
 3 files changed, 154 insertions(+), 154 deletions(-)
 delete mode 100644 pkgs/applications/graphics/rawtherapee/default.nix
 create mode 100644 pkgs/by-name/ra/rawtherapee/package.nix

diff --git a/pkgs/applications/graphics/rawtherapee/default.nix b/pkgs/applications/graphics/rawtherapee/default.nix
deleted file mode 100644
index bd00fa056157..000000000000
--- a/pkgs/applications/graphics/rawtherapee/default.nix
+++ /dev/null
@@ -1,150 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  pkg-config,
-  util-linux,
-  libselinux,
-  libsepol,
-  lerc,
-  libthai,
-  libdatrie,
-  libxkbcommon,
-  libepoxy,
-  libxtst,
-  wrapGAppsHook3,
-  makeWrapper,
-  pixman,
-  libpthread-stubs,
-  gtkmm3,
-  libxau,
-  libxdmcp,
-  lcms2,
-  libiptcdata,
-  fftw,
-  expat,
-  pcre2,
-  libsigcxx,
-  lensfun,
-  librsvg,
-  libcanberra-gtk3,
-  gtk-mac-integration,
-  exiv2,
-  libraw,
-  libjxl,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "rawtherapee";
-  version = "5.12";
-
-  src = fetchFromGitHub {
-    owner = "RawTherapee";
-    repo = "RawTherapee";
-    tag = finalAttrs.version;
-    hash = "sha256-h8eWnw9I1R0l9WAI/DylsdA241qU9NhYGEPYz+JlE18=";
-    # The developers ask not to use the tarball from Github releases, see
-    # https://www.rawtherapee.com/downloads/5.10/#news-relevant-to-package-maintainers
-    forceFetchGit = true;
-  };
-
-  postPatch = ''
-    cat <<EOF > ReleaseInfo.cmake
-    set(GIT_DESCRIBE ${finalAttrs.version})
-    set(GIT_BRANCH ${finalAttrs.version})
-    set(GIT_VERSION ${finalAttrs.version})
-    # Missing GIT_COMMIT and GIT_COMMIT_DATE, which are not easy to obtain.
-    set(GIT_COMMITS_SINCE_TAG 0)
-    set(GIT_COMMITS_SINCE_BRANCH 0)
-    set(GIT_VERSION_NUMERIC_BS ${finalAttrs.version})
-    EOF
-    substituteInPlace tools/osx/Info.plist.in rtgui/config.h.in \
-      --replace "/Applications" "${placeholder "out"}/Applications"
-  '';
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    wrapGAppsHook3
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    makeWrapper
-  ];
-
-  buildInputs = [
-    util-linux
-    libselinux
-    libsepol
-    lerc
-    libthai
-    libdatrie
-    libxkbcommon
-    libepoxy
-    libxtst
-    pixman
-    libpthread-stubs
-    gtkmm3
-    libxau
-    libxdmcp
-    lcms2
-    libiptcdata
-    fftw
-    expat
-    pcre2
-    libsigcxx
-    lensfun
-    librsvg
-    exiv2
-    libraw
-    libjxl
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    libcanberra-gtk3
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    gtk-mac-integration
-  ];
-
-  cmakeFlags = [
-    "-DPROC_TARGET_NUMBER=2"
-    "-DCACHE_NAME_SUFFIX=\"\""
-    "-DWITH_SYSTEM_LIBRAW=\"ON\""
-    "-DWITH_JXL=\"ON\""
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    "-DCMAKE_OSX_DEPLOYMENT_TARGET=${stdenv.hostPlatform.darwinMinVersion}"
-  ];
-
-  env = {
-    CMAKE_CXX_FLAGS = toString [
-      "-std=c++11"
-      "-Wno-deprecated-declarations"
-      "-Wno-unused-result"
-    ];
-    # needed at least with gcc13 on aarch64-linux
-    CXXFLAGS = toString [
-      "-include"
-      "cstdint"
-    ];
-  };
-
-  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    mkdir -p $out/Applications/RawTherapee.app $out/bin
-    cp -R Release $out/Applications/RawTherapee.app/Contents
-    for f in $out/Applications/RawTherapee.app/Contents/MacOS/*; do
-      makeWrapper $f $out/bin/$(basename $f)
-    done
-  '';
-
-  meta = {
-    description = "RAW converter and digital photo processing software";
-    homepage = "http://www.rawtherapee.com/";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [
-      jcumming
-      mahe
-    ];
-    platforms = with lib.platforms; unix;
-  };
-})
diff --git a/pkgs/by-name/ra/rawtherapee/package.nix b/pkgs/by-name/ra/rawtherapee/package.nix
new file mode 100644
index 000000000000..00508760d363
--- /dev/null
+++ b/pkgs/by-name/ra/rawtherapee/package.nix
@@ -0,0 +1,154 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  cmake,
+  pkg-config,
+  util-linux,
+  libselinux,
+  libsepol,
+  lerc,
+  libthai,
+  libdatrie,
+  libxkbcommon,
+  libepoxy,
+  libxtst,
+  wrapGAppsHook3,
+  makeWrapper,
+  pixman,
+  libpthread-stubs,
+  gtkmm3,
+  libxau,
+  libxdmcp,
+  lcms2,
+  libiptcdata,
+  fftwSinglePrec,
+  expat,
+  pcre2,
+  libsigcxx,
+  lensfun,
+  librsvg,
+  libcanberra-gtk3,
+  gtk-mac-integration,
+  exiv2,
+  libraw,
+  libjxl,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "rawtherapee";
+  version = "5.12";
+
+  src = fetchurl {
+    # The developers ask not to use the tarball from Github releases, see
+    # https://www.rawtherapee.com/downloads/5.12/#news-relevant-to-package-maintainers
+    url = "https://rawtherapee.com/shared/source/rawtherapee-${finalAttrs.version}.tar.xz";
+    hash = "sha256-2abBBTfWSihbxGVnX+WaqpTOMiOCPfvs8K4slZkILVc=";
+  };
+
+  postPatch = ''
+    # https://github.com/NixOS/nixpkgs/issues/475835
+    # https://github.com/RawTherapee/RawTherapee/issues/7443#issuecomment-3014132156
+    # remove for 5.13
+    substituteInPlace rtengine/procparams.cc --replace \
+      'outputProfile(options.rtSettings.srgb),' \
+      'outputProfile("RTv4_sRGB"),'
+
+    cat <<EOF > ReleaseInfo.cmake
+    set(GIT_DESCRIBE ${finalAttrs.version})
+    set(GIT_BRANCH ${finalAttrs.version})
+    set(GIT_VERSION ${finalAttrs.version})
+    # Missing GIT_COMMIT and GIT_COMMIT_DATE, which are not easy to obtain.
+    set(GIT_COMMITS_SINCE_TAG 0)
+    set(GIT_COMMITS_SINCE_BRANCH 0)
+    set(GIT_VERSION_NUMERIC_BS ${finalAttrs.version})
+    EOF
+    substituteInPlace tools/osx/Info.plist.in rtgui/config.h.in \
+      --replace "/Applications" "${placeholder "out"}/Applications"
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    wrapGAppsHook3
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    makeWrapper
+  ];
+
+  buildInputs = [
+    util-linux
+    libselinux
+    libsepol
+    lerc
+    libthai
+    libdatrie
+    libxkbcommon
+    libepoxy
+    libxtst
+    pixman
+    libpthread-stubs
+    gtkmm3
+    libxau
+    libxdmcp
+    lcms2
+    libiptcdata
+    fftwSinglePrec
+    expat
+    pcre2
+    libsigcxx
+    lensfun
+    librsvg
+    exiv2
+    libraw
+    libjxl
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    libcanberra-gtk3
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    gtk-mac-integration
+  ];
+
+  cmakeFlags = [
+    "-DPROC_TARGET_NUMBER=2"
+    "-DCACHE_NAME_SUFFIX=\"\""
+    "-DWITH_SYSTEM_LIBRAW=\"ON\""
+    "-DWITH_JXL=\"ON\""
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    "-DCMAKE_OSX_DEPLOYMENT_TARGET=${stdenv.hostPlatform.darwinMinVersion}"
+  ];
+
+  env = {
+    CMAKE_CXX_FLAGS = toString [
+      "-std=c++11"
+      "-Wno-deprecated-declarations"
+      "-Wno-unused-result"
+    ];
+    # needed at least with gcc13 on aarch64-linux
+    CXXFLAGS = toString [
+      "-include"
+      "cstdint"
+    ];
+  };
+
+  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    mkdir -p $out/Applications/RawTherapee.app $out/bin
+    cp -R Release $out/Applications/RawTherapee.app/Contents
+    for f in $out/Applications/RawTherapee.app/Contents/MacOS/*; do
+      makeWrapper $f $out/bin/$(basename $f)
+    done
+  '';
+
+  meta = {
+    description = "RAW converter and digital photo processing software";
+    homepage = "http://www.rawtherapee.com/";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [
+      jcumming
+      mahe
+    ];
+    platforms = with lib.platforms; unix;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c85ac4ed6fb3..c29cf66078a1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10412,10 +10412,6 @@ with pkgs;
     withXineBackend = true;
   };
 
-  rawtherapee = callPackage ../applications/graphics/rawtherapee {
-    fftw = fftwSinglePrec;
-  };
-
   reaper = callPackage ../applications/audio/reaper {
     jackLibrary = libjack2; # Another option is "pipewire.jack".
     ffmpeg = ffmpeg_4-headless;
