From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] qtwebengine: cleanup
Date: Fri, 03 Jul 2026 22:53:55 +0000
Message-ID: <538261.patch.e8913b4d47e1@nixpkgs.nixlore.dev>
In-Reply-To: <538261@nixpkgs.nixlore.dev>
References: <538261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538261/commits/e8913b4d47e1535fcbd4c42239d556a3e9b2a526
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../qt-6/modules/qtwebengine/default.nix      | 117 +++++++++---------
 1 file changed, 61 insertions(+), 56 deletions(-)

diff --git a/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix b/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
index 8facbea4362b..34fc08c7d22d 100644
--- a/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
@@ -7,7 +7,6 @@
   buildPackages,
   bison,
   coreutils,
-  fetchpatch2,
   flex,
   gperf,
   ninja,
@@ -119,77 +118,83 @@ qtModule {
     ./gn-object-sorted.patch
   ];
 
-  postPatch = ''
+  postPatch =
     # Patch Chromium build tools
-    (
-      cd src/3rdparty/chromium;
-
-      # Manually fix unsupported shebangs
-      substituteInPlace third_party/harfbuzz-ng/src/src/update-unicode-tables.make \
-        --replace "/usr/bin/env -S make -f" "/usr/bin/make -f" || true
-      substituteInPlace third_party/webgpu-cts/src/tools/run_deno \
-        --replace "/usr/bin/env -S deno" "/usr/bin/deno" || true
-      patchShebangs .
-    )
-
-    substituteInPlace cmake/Functions.cmake \
-      --replace "/bin/bash" "${buildPackages.bash}/bin/bash"
-
+    ''
+      (
+        cd src/3rdparty/chromium;
+
+        # Manually fix unsupported shebangs
+        substituteInPlace third_party/harfbuzz-ng/src/src/update-unicode-tables.make \
+          --replace "/usr/bin/env -S make -f" "/usr/bin/make -f" || true
+        substituteInPlace third_party/webgpu-cts/src/tools/run_deno \
+          --replace "/usr/bin/env -S deno" "/usr/bin/deno" || true
+        patchShebangs .
+      )
+    ''
+    + ''
+      substituteInPlace cmake/Functions.cmake \
+        --replace "/bin/bash" "${buildPackages.bash}/bin/bash"
+    ''
     # Patch library paths in sources
-    substituteInPlace src/core/web_engine_library_info.cpp \
-      --replace "QLibraryInfo::path(QLibraryInfo::DataPath)" "\"$out\"" \
-      --replace "QLibraryInfo::path(QLibraryInfo::TranslationsPath)" "\"$out/translations\"" \
-      --replace "QLibraryInfo::path(QLibraryInfo::LibraryExecutablesPath)" "\"$out/libexec\""
-
-    substituteInPlace configure.cmake src/gn/CMakeLists.txt \
-      --replace "AppleClang" "Clang"
-
+    + ''
+      substituteInPlace src/core/web_engine_library_info.cpp \
+        --replace "QLibraryInfo::path(QLibraryInfo::DataPath)" "\"$out\"" \
+        --replace "QLibraryInfo::path(QLibraryInfo::TranslationsPath)" "\"$out/translations\"" \
+        --replace "QLibraryInfo::path(QLibraryInfo::LibraryExecutablesPath)" "\"$out/libexec\""
+    ''
+    + ''
+      substituteInPlace configure.cmake src/gn/CMakeLists.txt \
+        --replace "AppleClang" "Clang"
+    ''
     # Disable metal shader compilation, Xcode only
-    substituteInPlace src/3rdparty/chromium/third_party/angle/src/libANGLE/renderer/metal/metal_backend.gni \
-      --replace-fail 'angle_has_build && !is_ios && target_os == host_os' "false"
-  ''
-  + lib.optionalString stdenv.hostPlatform.isLinux ''
-    sed -i -e '/lib_loader.*Load/s!"\(libudev\.so\)!"${lib.getLib systemd}/lib/\1!' \
-      src/3rdparty/chromium/device/udev_linux/udev?_loader.cc
-
-    sed -i -e '/libpci_loader.*Load/s!"\(libpci\.so\)!"${pciutils}/lib/\1!' \
-      src/3rdparty/chromium/gpu/config/gpu_info_collector_linux.cc
-  ''
-  + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    substituteInPlace cmake/QtToolchainHelpers.cmake \
-      --replace-fail "/usr/bin/xcrun" "${xcbuild}/bin/xcrun"
-  '';
+    + ''
+      substituteInPlace src/3rdparty/chromium/third_party/angle/src/libANGLE/renderer/metal/metal_backend.gni \
+        --replace-fail 'angle_has_build && !is_ios && target_os == host_os' "false"
+    ''
+    + lib.optionalString stdenv.hostPlatform.isLinux ''
+      sed -i -e '/lib_loader.*Load/s!"\(libudev\.so\)!"${lib.getLib systemd}/lib/\1!' \
+        src/3rdparty/chromium/device/udev_linux/udev?_loader.cc
+
+      sed -i -e '/libpci_loader.*Load/s!"\(libpci\.so\)!"${pciutils}/lib/\1!' \
+        src/3rdparty/chromium/gpu/config/gpu_info_collector_linux.cc
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      substituteInPlace cmake/QtToolchainHelpers.cmake \
+        --replace-fail "/usr/bin/xcrun" "${xcbuild}/bin/xcrun"
+    '';
 
   cmakeFlags = [
-    "-DQT_FEATURE_qtpdf_build=ON"
-    "-DQT_FEATURE_qtpdf_widgets_build=ON"
-    "-DQT_FEATURE_qtpdf_quick_build=ON"
-    "-DQT_FEATURE_pdf_v8=ON"
-    "-DQT_FEATURE_pdf_xfa=ON"
-    "-DQT_FEATURE_pdf_xfa_bmp=ON"
-    "-DQT_FEATURE_pdf_xfa_gif=ON"
-    "-DQT_FEATURE_pdf_xfa_png=ON"
-    "-DQT_FEATURE_pdf_xfa_tiff=ON"
-    "-DQT_FEATURE_webengine_system_libevent=ON"
-    "-DQT_FEATURE_webengine_system_ffmpeg=ON"
+    (lib.cmakeBool "QT_FEATURE_qtpdf_build" true)
+    (lib.cmakeBool "QT_FEATURE_qtpdf_widgets_build" true)
+    (lib.cmakeBool "QT_FEATURE_qtpdf_quick_build" true)
+    (lib.cmakeFeature "QT_FEATURE_pdf_v8" "ON")
+    (lib.cmakeFeature "QT_FEATURE_pdf_xfa" "ON")
+    (lib.cmakeFeature "QT_FEATURE_pdf_xfa_bmp" "ON")
+    (lib.cmakeFeature "QT_FEATURE_pdf_xfa_gif" "ON")
+    (lib.cmakeFeature "QT_FEATURE_pdf_xfa_png" "ON")
+    (lib.cmakeFeature "QT_FEATURE_pdf_xfa_tiff" "ON")
+    (lib.cmakeBool "QT_FEATURE_webengine_system_libevent" true)
+    (lib.cmakeBool "QT_FEATURE_webengine_system_ffmpeg" true)
     # android only. https://bugreports.qt.io/browse/QTBUG-100293
     # "-DQT_FEATURE_webengine_native_spellchecker=ON"
-    "-DQT_FEATURE_webengine_sanitizer=ON"
-    "-DQT_FEATURE_webengine_kerberos=ON"
+    (lib.cmakeBool "-DQT_FEATURE_webengine_sanitizer" true)
+    (lib.cmakeBool "-DQT_FEATURE_webengine_kerberos" true)
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
-    "-DQT_FEATURE_webengine_system_libxml=ON"
-    "-DQT_FEATURE_webengine_webrtc_pipewire=ON"
+    (lib.cmakeBool "-DQT_FEATURE_webengine_system_libxml" true)
+    (lib.cmakeBool "-DQT_FEATURE_webengine_webrtc_pipewire" true)
 
     # Appears not to work on some platforms
     # https://github.com/Homebrew/homebrew-core/issues/104008
-    "-DQT_FEATURE_webengine_system_icu=ON"
+    (lib.cmakeBool "-DQT_FEATURE_webengine_system_icu" true)
   ]
   ++ lib.optionals enableProprietaryCodecs [
-    "-DQT_FEATURE_webengine_proprietary_codecs=ON"
+    (lib.cmakeBool "-DQT_FEATURE_webengine_proprietary_codecs" true)
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    "-DCMAKE_OSX_DEPLOYMENT_TARGET=11.0" # Per Qt 6’s deployment target (why doesn’t the hook work?)
+    # Per Qt 6’s deployment target (why doesn’t the hook work?)
+    (lib.cmakeFeature "CMAKE_OSX_DEPLOYMENT_TARGET" "11.0")
   ];
 
   propagatedBuildInputs = [
