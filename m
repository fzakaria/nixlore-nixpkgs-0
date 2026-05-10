From: "Conor" <conorbhoyle@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] acheron: init at 0-unstable-2026-07-14
Date: Sun, 10 May 2026 19:33:54 +0000
Message-ID: <518817.patch.00d87738e32d@nixpkgs.nixlore.dev>
In-Reply-To: <518817@nixpkgs.nixlore.dev>
References: <518817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518817/commits/00d87738e32d326603028407b3e0d9235ca024db
X-GitHub-Login: chocoblocko9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ac/acheron/package.nix | 100 ++++++++++++++++++++++++++++
 1 file changed, 100 insertions(+)
 create mode 100644 pkgs/by-name/ac/acheron/package.nix

diff --git a/pkgs/by-name/ac/acheron/package.nix b/pkgs/by-name/ac/acheron/package.nix
new file mode 100644
index 000000000000..81ec9524cf16
--- /dev/null
+++ b/pkgs/by-name/ac/acheron/package.nix
@@ -0,0 +1,100 @@
+{
+  lib,
+  fetchFromGitHub,
+  stdenv,
+  alsa-lib,
+  cmake,
+  curl-impersonate,
+  ffmpeg-headless,
+  libdave,
+  libopus,
+  libpulseaudio,
+  libsodium,
+  makeWrapper,
+  nlohmann_json,
+  pcre2,
+  pkg-config,
+  qt6Packages,
+  rnnoise,
+  voiceSupport ? true,
+  videoSupport ? true,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "acheron";
+  version = "0-unstable-2026-08-28";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "ouwou";
+    repo = "acheron";
+    rev = "fb08e68bf98978fa34aca4bbf576f5476e69fc7c";
+    hash = "sha256-L4aAgw8F2E+Tysov7UjCt6X1NY6pZDOHUcj1CNSYntw=";
+    fetchSubmodules = true;
+    # Leave miniaudio and emoji-segmenter vendored because they are single file libraries
+    # so there is little to no benefit to fetching them ourselves.
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cmake
+    makeWrapper
+    pkg-config
+    qt6Packages.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    curl-impersonate
+    nlohmann_json
+    pcre2
+    qt6Packages.qtbase
+    qt6Packages.qtimageformats
+    qt6Packages.qtkeychain
+    qt6Packages.qttools
+  ]
+  ++ lib.optionals voiceSupport [
+    libdave
+    libopus
+    libsodium
+    rnnoise
+  ]
+  ++ lib.optionals videoSupport [ ffmpeg-headless ];
+
+  cmakeFlags = [
+    "-DUSE_VCPKG=OFF"
+    "-DCURL_LIBRARY=${curl-impersonate}/lib/libcurl-impersonate.so"
+  ]
+  ++ lib.optional (!voiceSupport) "-DENABLE_VOICE=OFF"
+  ++ lib.optional (!videoSupport) "-DENABLE_FFMPEG=OFF";
+
+  postPatch = lib.optionalString voiceSupport ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "add_subdirectory(vendor/libdave/cpp EXCLUDE_FROM_ALL)" \
+        "pkg_check_modules(libdave REQUIRED IMPORTED_TARGET libdave)"
+    sed -i \
+      -e '/pkg_check_modules/!s|\<libdave\>|PkgConfig::libdave|' \
+      CMakeLists.txt
+  '';
+
+  # Required as acheron uses bundled miniaudio.h for audio
+  postFixup = ''
+    wrapProgram $out/bin/acheron \
+      --prefix LD_LIBRARY_PATH : "${
+        lib.makeLibraryPath [
+          alsa-lib
+          libpulseaudio
+        ]
+      }"
+  '';
+
+  meta = {
+    description = "Alternative Discord client with voice support made with C++ and Qt 6 Widgets";
+    mainProgram = "acheron";
+    homepage = "https://github.com/ouwou/acheron";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ choco98 ];
+    platforms = lib.platforms.linux;
+  };
+})
