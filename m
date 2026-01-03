From: "Jack Cummings" <jack@mudshark.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rawtherapee: move to by-name, refactor, fix #475835
Date: Sat, 03 Jan 2026 21:24:55 +0000
Message-ID: <476711.patch.86e9f9795dff@nixpkgs.nixlore.dev>
In-Reply-To: <476711@nixpkgs.nixlore.dev>
References: <476711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476711/commits/86e9f9795dffd191971fa29cbc3e0a62d06ebf96
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../graphics/rawtherapee/default.nix          | 144 -----------------
 pkgs/by-name/ra/rawtherapee/package.nix       | 148 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   4 -
 3 files changed, 148 insertions(+), 148 deletions(-)
 delete mode 100644 pkgs/applications/graphics/rawtherapee/default.nix
 create mode 100644 pkgs/by-name/ra/rawtherapee/package.nix

diff --git a/pkgs/applications/graphics/rawtherapee/default.nix b/pkgs/applications/graphics/rawtherapee/default.nix
deleted file mode 100644
index e1d571e4dbd0..000000000000
--- a/pkgs/applications/graphics/rawtherapee/default.nix
+++ /dev/null
@@ -1,144 +0,0 @@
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
-  libXtst,
-  wrapGAppsHook3,
-  makeWrapper,
-  pixman,
-  libpthreadstubs,
-  gtkmm3,
-  libXau,
-  libXdmcp,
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
-stdenv.mkDerivation rec {
-  pname = "rawtherapee";
-  version = "5.12";
-
-  src = fetchFromGitHub {
-    owner = "RawTherapee";
-    repo = "RawTherapee";
-    tag = version;
-    hash = "sha256-h8eWnw9I1R0l9WAI/DylsdA241qU9NhYGEPYz+JlE18=";
-    # The developers ask not to use the tarball from Github releases, see
-    # https://www.rawtherapee.com/downloads/5.10/#news-relevant-to-package-maintainers
-    forceFetchGit = true;
-  };
-
-  postPatch = ''
-    cat <<EOF > ReleaseInfo.cmake
-    set(GIT_DESCRIBE ${version})
-    set(GIT_BRANCH ${version})
-    set(GIT_VERSION ${version})
-    # Missing GIT_COMMIT and GIT_COMMIT_DATE, which are not easy to obtain.
-    set(GIT_COMMITS_SINCE_TAG 0)
-    set(GIT_COMMITS_SINCE_BRANCH 0)
-    set(GIT_VERSION_NUMERIC_BS ${version})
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
-    libXtst
-    pixman
-    libpthreadstubs
-    gtkmm3
-    libXau
-    libXdmcp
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
-  CMAKE_CXX_FLAGS = toString [
-    "-std=c++11"
-    "-Wno-deprecated-declarations"
-    "-Wno-unused-result"
-  ];
-  env.CXXFLAGS = "-include cstdint"; # needed at least with gcc13 on aarch64-linux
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
-}
diff --git a/pkgs/by-name/ra/rawtherapee/package.nix b/pkgs/by-name/ra/rawtherapee/package.nix
new file mode 100644
index 000000000000..fc4df0578545
--- /dev/null
+++ b/pkgs/by-name/ra/rawtherapee/package.nix
@@ -0,0 +1,148 @@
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
+  libXtst,
+  wrapGAppsHook3,
+  makeWrapper,
+  pixman,
+  libpthreadstubs,
+  gtkmm3,
+  libXau,
+  libXdmcp,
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
+    libXtst
+    pixman
+    libpthreadstubs
+    gtkmm3
+    libXau
+    libXdmcp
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
+  CMAKE_CXX_FLAGS = toString [
+    "-std=c++11"
+    "-Wno-deprecated-declarations"
+    "-Wno-unused-result"
+  ];
+  env.CXXFLAGS = "-include cstdint"; # needed at least with gcc13 on aarch64-linux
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
index e641a167e423..8174921f1367 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11711,10 +11711,6 @@ with pkgs;
     wxGTK = wxGTK32;
   };
 
-  rawtherapee = callPackage ../applications/graphics/rawtherapee {
-    fftw = fftwSinglePrec;
-  };
-
   reaper = callPackage ../applications/audio/reaper {
     jackLibrary = libjack2; # Another option is "pipewire.jack".
     ffmpeg = ffmpeg_4-headless;
