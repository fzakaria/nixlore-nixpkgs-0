From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 024/100] qt6: 6.11.2 -> 6.11.3
Date: Sat, 07 Nov 2026 14:46:52 +0000
Message-ID: <584522.patch.a000a3d443f5@nixpkgs.nixlore.dev>
In-Reply-To: <584522@nixpkgs.nixlore.dev>
References: <584522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584522/commits/a000a3d443f54a10851456294253817e2861358c
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport qtwebengine split prefix stuff from 6.12, keep the rest
because it's way too late in the cycle for this.

Not-cherry-picked-because: master is on 6.12
---
 pkgs/development/libraries/qt-6/fetch.sh      |   2 +-
 .../qt-6/modules/qtwebengine/default.nix      |   8 +-
 .../modules/qtwebengine/locales-path.patch    |  14 -
 .../modules/qtwebengine/split-prefix.patch    |  60 ++++
 pkgs/development/libraries/qt-6/srcs.nix      | 336 +++++++++---------
 5 files changed, 231 insertions(+), 189 deletions(-)
 create mode 100644 pkgs/development/libraries/qt-6/modules/qtwebengine/split-prefix.patch

diff --git a/pkgs/development/libraries/qt-6/fetch.sh b/pkgs/development/libraries/qt-6/fetch.sh
index e97e92bf7f8c..d2c0f3a1ef0e 100644
--- a/pkgs/development/libraries/qt-6/fetch.sh
+++ b/pkgs/development/libraries/qt-6/fetch.sh
@@ -1 +1 @@
-WGET_ARGS=( https://download.qt.io/official_releases/qt/6.11/6.11.2/submodules/ -A '*.tar.xz' )
+WGET_ARGS=( https://download.qt.io/official_releases/qt/6.11/6.11.3/submodules/ -A '*.tar.xz' )
diff --git a/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix b/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
index 8facbea4362b..f44f46171300 100644
--- a/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
@@ -117,6 +117,8 @@ qtModule {
 
     # Reproducibility QTBUG-136068
     ./gn-object-sorted.patch
+
+    ./split-prefix.patch
   ];
 
   postPatch = ''
@@ -135,12 +137,6 @@ qtModule {
     substituteInPlace cmake/Functions.cmake \
       --replace "/bin/bash" "${buildPackages.bash}/bin/bash"
 
-    # Patch library paths in sources
-    substituteInPlace src/core/web_engine_library_info.cpp \
-      --replace "QLibraryInfo::path(QLibraryInfo::DataPath)" "\"$out\"" \
-      --replace "QLibraryInfo::path(QLibraryInfo::TranslationsPath)" "\"$out/translations\"" \
-      --replace "QLibraryInfo::path(QLibraryInfo::LibraryExecutablesPath)" "\"$out/libexec\""
-
     substituteInPlace configure.cmake src/gn/CMakeLists.txt \
       --replace "AppleClang" "Clang"
 
diff --git a/pkgs/development/libraries/qt-6/modules/qtwebengine/locales-path.patch b/pkgs/development/libraries/qt-6/modules/qtwebengine/locales-path.patch
index c16365f63890..832adad11828 100644
--- a/pkgs/development/libraries/qt-6/modules/qtwebengine/locales-path.patch
+++ b/pkgs/development/libraries/qt-6/modules/qtwebengine/locales-path.patch
@@ -11,17 +11,3 @@ index dbe881ecf..9ba6ceffe 100644
      install(FILES ${localeFiles}
          DESTINATION ${locale_install_path}
          CONFIGURATIONS ${config}
-diff --git a/src/core/web_engine_library_info.cpp b/src/core/web_engine_library_info.cpp
-index ef88a59b8..d63de34c8 100644
---- a/src/core/web_engine_library_info.cpp
-+++ b/src/core/web_engine_library_info.cpp
-@@ -198,7 +198,8 @@ QString localesPath()
-             candidatePaths << getResourcesPath(frameworkBundle()) % QDir::separator()
-                             % "qtwebengine_locales"_L1;
- #endif
--            candidatePaths << QLibraryInfo::path(QLibraryInfo::TranslationsPath) % QDir::separator()
-+            // Nixpkgs: match the changes made in CMakeLists.txt
-+            candidatePaths << QLibraryInfo::path(QLibraryInfo::DataPath) % QDir::separator()
-                             % "qtwebengine_locales"_L1;
-             candidatePaths << fallbackDir();
-         } else {
diff --git a/pkgs/development/libraries/qt-6/modules/qtwebengine/split-prefix.patch b/pkgs/development/libraries/qt-6/modules/qtwebengine/split-prefix.patch
new file mode 100644
index 000000000000..deb78798fe09
--- /dev/null
+++ b/pkgs/development/libraries/qt-6/modules/qtwebengine/split-prefix.patch
@@ -0,0 +1,60 @@
+--- a/src/core/CMakeLists.txt
++++ b/src/core/CMakeLists.txt
+@@ -83,6 +83,7 @@ foreach(arch ${archs})
+                 QT_USE_QSTRINGBUILDER
+                 QTWEBENGINECORE_VERSION_STR=${QT_REPO_MODULE_VERSION}
+                 QTWEBENGINEPROCESS_NAME=${qtWebEngineProcessName}
++                QTWEBENGINE_INSTALL_PREFIX=${CMAKE_INSTALL_PREFIX}
+                 BUILDING_CHROMIUM
+                 "${forwardDeclarationMacro}"
+             CXX_COMPILE_OPTIONS
+diff --git a/src/core/api/qtwebenginecoreglobal.h b/src/core/api/qtwebenginecoreglobal.h
+index 334d53d8e..9df9276bb 100644
+--- a/src/core/api/qtwebenginecoreglobal.h
++++ b/src/core/api/qtwebenginecoreglobal.h
+@@ -19,6 +19,7 @@ Q_WEBENGINECORE_EXPORT Q_DECL_CONST_FUNCTION const char *qWebEngineVersion() noe
+ Q_WEBENGINECORE_EXPORT Q_DECL_CONST_FUNCTION const char *qWebEngineProcessName() noexcept;
+ Q_WEBENGINECORE_EXPORT Q_DECL_CONST_FUNCTION const char *qWebEngineChromiumVersion() noexcept;
+ Q_WEBENGINECORE_EXPORT Q_DECL_CONST_FUNCTION const char *qWebEngineChromiumSecurityPatchVersion() noexcept;
++Q_WEBENGINECORE_EXPORT Q_DECL_CONST_FUNCTION const char *qWebEngineInstallPrefix() noexcept;
+ 
+ Q_WEBENGINECORE_EXPORT QString qWebEngineGetDomainAndRegistry(const QUrl &url);
+ 
+--- a/src/core/web_engine_context.cpp
++++ b/src/core/web_engine_context.cpp
+@@ -1035,4 +1035,8 @@ const char *qWebEngineChromiumSecurityPatchVersion() noexcept
+     return STRINGIFY_EXPANDED(CHROMIUM_SECURITY_PATCH_VERSION);
+ }
+ 
++const char *qWebEngineInstallPrefix() noexcept
++{
++    return STRINGIFY_EXPANDED(QTWEBENGINE_INSTALL_PREFIX);
++}
+ QT_END_NAMESPACE
+--- a/src/core/web_engine_library_info.cpp
++++ b/src/core/web_engine_library_info.cpp
+@@ -172,6 +172,7 @@ QString subProcessPath()
+                 candidatePaths << p % QLatin1Char('/') % processBinary;
+             for (auto &p : QLibraryInfo::paths(QLibraryInfo::BinariesPath))
+                 candidatePaths << p % QLatin1Char('/') % processBinary;
++            candidatePaths << QString(qWebEngineInstallPrefix()) % "/libexec/"_L1 % processBinary;
+ #endif
+             candidatePaths << QCoreApplication::applicationDirPath()
+                               % QLatin1Char('/') % processBinary;
+@@ -235,6 +236,7 @@ QString localesPath()
+ #endif
+             for (auto &p : QLibraryInfo::paths(QLibraryInfo::TranslationsPath))
+                 candidatePaths << p % QDir::separator() % "qtwebengine_locales"_L1;
++            candidatePaths << QString(qWebEngineInstallPrefix()) % QDir::separator() % "qtwebengine_locales"_L1;
+             candidatePaths << fallbackDir();
+         }
+ 
+@@ -358,7 +360,7 @@ QString resourcesPath()
+                 candidatePaths << p % QDir::separator() % "resources"_L1;
+                 candidatePaths << p;
+             }
+-
++            candidatePaths << QString(qWebEngineInstallPrefix()) % QDir::separator() % "resources"_L1;
+             candidatePaths << QCoreApplication::applicationDirPath();
+             candidatePaths << fallbackDir();
+         }
diff --git a/pkgs/development/libraries/qt-6/srcs.nix b/pkgs/development/libraries/qt-6/srcs.nix
index c6688d20db77..d35caf484102 100644
--- a/pkgs/development/libraries/qt-6/srcs.nix
+++ b/pkgs/development/libraries/qt-6/srcs.nix
@@ -4,339 +4,339 @@
 
 {
   qt3d = {
-    version = "6.11.2";
+    version = "6.11.3";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.11/6.11.2/submodules/qt3d-everywhere-src-6.11.2.tar.xz";
-      sha256 = "0adczdz74mlmrb8w7hzjln1902isn7bgfbzpr1r18wasg6j8a4a1";
-      name = "qt3d-everywhere-src-6.11.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.11/6.11.3/submodules/qt3d-everywhere-src-6.11.3.tar.xz";
+      sha256 = "0l7vsadhslwx8r6g6lpfn1ypw3ixfqgvsg5i6k6hd75jw2abqqwg";
+      name = "qt3d-everywhere-src-6.11.3.tar.xz";
     };
   };
   qt5compat = {
-    version = "6.11.2";
+    version = "6.11.3";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.11/6.11.2/submodules/qt5compat-everywhere-src-6.11.2.tar.xz";
-      sha256 = "11s225zq0hskkq61rrfhy65aqzdny7np00c75ngnl2ci6gz21hv8";
-      name = "qt5compat-everywhere-src-6.11.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.11/6.11.3/submodules/qt5compat-everywhere-src-6.11.3.tar.xz";
+      sha256 = "05k58gz7kfizyysys5jbgsr2y0x6m84kf33mnran7r3x85kq169f";
+      name = "qt5compat-everywhere-src-6.11.3.tar.xz";
     };
   };
   qtactiveqt = {
-    version = "6.11.2";
+    version = "6.11.3";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.11/6.11.2/submodules/qtactiveqt-everywhere-src-6.11.2.tar.xz";
-      sha256 = "0g3ak3jmh4fqjl0xh3vcj7hlw7k7902b2arqxa304hmh1s0dmblx";
-      name = "qtactiveqt-everywhere-src-6.11.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.11/6.11.3/submodules/qtactiveqt-everywhere-src-6.11.3.tar.xz";
+      sha256 = "0bkaggqmkp8sqlibh6bmb00j9c51np78k9hynlz0z1qxjyid206v";
+      name = "qtactiveqt-everywhere-src-6.11.3.tar.xz";
     };
   };
   qtbase = {
-    version = "6.11.2";
+    version = "6.11.3";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.11/6.11.2/submodules/qtbase-everywhere-src-6.11.2.tar.xz";
-      sha256 = "08ng4gns21a3za3qszzw3yp3a2pxipma1zrl870xi97mrbn00bjv";
-      name = "qtbase-everywhere-src-6.11.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.11/6.11.3/submodules/qtbase-everywhere-src-6.11.3.tar.xz";
+      sha256 = "13wg5z37nm6ana0kgi83d4f191m3v9a47r3a8ifmm54lnl80gpj6";
+      name = "qtbase-everywhere-src-6.11.3.tar.xz";
     };
   };
   qtcanvaspainter = {
-    version = "6.11.2";
+    version = "6.11.3";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.11/6.11.2/submodules/qtcanvaspainter-everywhere-src-6.11.2.tar.xz";
-      sha256 = "0q77hc83ynvnagwxa9z0j9rwvlzmyig06kklb7v5zvyfa1ra544a";
-      name = "qtcanvaspainter-everywhere-src-6.11.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.11/6.11.3/submodules/qtcanvaspainter-everywhere-src-6.11.3.tar.xz";
+      sha256 = "12j73ss1qyci96gmnqc43ibdpr3bnqr32b34vn1bk50cwqig5w70";
+      name = "qtcanvaspainter-everywhere-src-6.11.3.tar.xz";
     };
   };
   qtcharts = {
-    version = "6.11.2";
+    version = "6.11.3";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.11/6.11.2/submodules/qtcharts-everywhere-src-6.11.2.tar.xz";
-      sha256 = "0agvnva90diqvllfvrd1smicar6nlv5pjqvwjfg509fih4xyasah";
-      name = "qtcharts-everywhere-src-6.11.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.11/6.11.3/submodules/qtcharts-everywhere-src-6.11.3.tar.xz";
+      sha256 = "0037dp8d1371bd3chbrdkfzsab25x4y9z9fipkdv1s1ndy7d2l8x";
+      name = "qtcharts-everywhere-src-6.11.3.tar.xz";
     };
   };
   qtconnectivity = {
-    version = "6.11.2";
+    version = "6.11.3";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.11/6.11.2/submodules/qtconnectivity-everywhere-src-6.11.2.tar.xz";
-      sha256 = "0dv0bqlvfdphk2a5pzq7fm222h6zvy87k18aaamq7585pmbimc45";
-      name = "qtconnectivity-everywhere-src-6.11.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.11/6.11.3/submodules/qtconnectivity-everywhere-src-6.11.3.tar.xz";
+      sha256 = "1w7yzq75ys8a28lnckaad2xdm98z4bzja8b1nnz7cds11ys9ca6x";
+      name = "qtconnectivity-everywhere-src-6.11.3.tar.xz";
     };
   };
   qtdatavis3d = {
-    version = "6.11.2";
+    version = "6.11.3";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.11/6.11.2/submodules/qtdatavis3d-everywhere-src-6.11.2.tar.xz";
-      sha256 = "07b61fkdzkhv3hfa7r6vfadd72bnyk4cgqwws5ns3y6nqlcnjknj";
-      name = "qtdatavis3d-everywhere-src-6.11.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.11/6.11.3/submodules/qtdatavis3d-everywhere-src-6.11.3.tar.xz";
+      sha256 = "0pj99b2a1zsyic7z2z3rmpdz31c4i3v17s152mr54yvhzw1j8w9y";
+      name = "qtdatavis3d-everywhere-src-6.11.3.tar.xz";
     };
   };
   qtdeclarative = {
-    version = "6.11.2";
+    version = "6.11.3";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.11/6.11.2/submodules/qtdeclarative-everywhere-src-6.11.2.tar.xz";
-      sha256 = "0c5lqr8kbrfvaxh147d92vqbcirw7wj94sxwx8ih2f3ya5q7nnr1";
-      name = "qtdeclarative-everywhere-src-6.11.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.11/6.11.3/submodules/qtdeclarative-everywhere-src-6.11.3.tar.xz";
+      sha256 = "1dcwfpsh015zidqb2ndbammwsi7yippswi393q5vpqral0lb6vbd";
+      name = "qtdeclarative-everywhere-src-6.11.3.tar.xz";
     };
   };
   qtdoc = {
-    version = "6.11.2";
+    version = "6.11.3";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.11/6.11.2/submodules/qtdoc-everywhere-src-6.11.2.tar.xz";
-      sha256 = "1dsfnlsk0kihz55fnmyrybya9x3s88nam9jfpb5g68vk4n9if9sn";
-      name = "qtdoc-everywhere-src-6.11.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.11/6.11.3/submodules/qtdoc-everywhere-src-6.11.3.tar.xz";
+      sha256 = "0bjyxfhw5cj1sxw72c7j3pbihfaxdwxajqbmh8jkamj8nia35fz9";
+      name = "qtdoc-everywhere-src-6.11.3.tar.xz";
     };
   };
   qtgraphs = {
-    version = "6.11.2";
+    version = "6.11.3";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.11/6.11.2/submodules/qtgraphs-everywhere-src-6.11.2.tar.xz";
-      sha256 = "08cbzc0146j4d18dlqsw0qbilhcwk1hi9h8n84adsigs9a2hj8cz";
-      name = "qtgraphs-everywhere-src-6.11.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.11/6.11.3/submodules/qtgraphs-everywhere-src-6.11.3.tar.xz";
+      sha256 = "0smvhkbv32hm4bzajc7i38z9gbh6sjjnwyhjq2ij404kcifb8x2f";
+      name = "qtgraphs-everywhere-src-6.11.3.tar.xz";
     };
   };
   qtgrpc = {
-    version = "6.11.2";
+    version = "6.11.3";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.11/6.11.2/submodules/qtgrpc-everywhere-src-6.11.2.tar.xz";
-      sha256 = "14xdchng4sn90r2cva7wxrqlyzncpwkj11gscm4z73q5y0blcha4";
-      name = "qtgrpc-everywhere-src-6.11.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.11/6.11.3/submodules/qtgrpc-everywhere-src-6.11.3.tar.xz";
+      sha256 = "1xl5hissy6srh95g4jh0nc7w2i6pr6fgyymdrqlx6w8m6434g60p";
+      name = "qtgrpc-everywhere-src-6.11.3.tar.xz";
     };
   };
   qthttpserver = {
-    version = "6.11.2";
+    version = "6.11.3";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.11/6.11.2/submodules/qthttpserver-everywhere-src-6.11.2.tar.xz";
-      sha256 = "13mxwy5h41c96ykdkxlxcdf2pqv2gswyvyzxrzsj13x55cxpdxgh";
-      name = "qthttpserver-everywhere-src-6.11.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.11/6.11.3/submodules/qthttpserver-everywhere-src-6.11.3.tar.xz";
+      sha256 = "0zix6a41gxhpsyq1xg920fgvy43n7hxlmwzgsnm8zry1m853vqgf";
+      name = "qthttpserver-everywhere-src-6.11.3.tar.xz";
     };
   };
   qtimageformats = {
-    version = "6.11.2";
+    version = "6.11.3";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.11/6.11.2/submodules/qtimageformats-everywhere-src-6.11.2.tar.xz";
-      sha256 = "1y0123s8hry81059w8x46fv0i0425zv99g09cc3m0rabyc08kkff";
-      name = "qtimageformats-everywhere-src-6.11.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.11/6.11.3/submodules/qtimageformats-everywhere-src-6.11.3.tar.xz";
+      sha256 = "04v27qr2shf1wvn386vrq9mq3fxbq751qk9r41hkgidvgaf94n97";
+      name = "qtimageformats-everywhere-src-6.11.3.tar.xz";
     };
   };
   qtlanguageserver = {
-    version = "6.11.2";
+    version = "6.11.3";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.11/6.11.2/submodules/qtlanguageserver-everywhere-src-6.11.2.tar.xz";
-      sha256 = "0ppw27jsqsih48sd0iizfc2jwsxya8z0a9vjjaqhxjplxir45g1q";
-      name = "qtlanguageserver-everywhere-src-6.11.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.11/6.11.3/submodules/qtlanguageserver-everywhere-src-6.11.3.tar.xz";
+      sha256 = "03ynm353x244pysri7ndr60d03lvs2ymgg9bcnvpw583ah5k3x34";
+      name = "qtlanguageserver-everywhere-src-6.11.3.tar.xz";
     };
   };
   qtlocation = {
-    version = "6.11.2";
+    version = "6.11.3";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.11/6.11.2/submodules/qtlocation-everywhere-src-6.11.2.tar.xz";
-      sha256 = "0fn2clzz2wmc3lwzqlkwk07scvmmdhim1ihpxkv7dg8zw3nafl2d";
-      name = "qtlocation-everywhere-src-6.11.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.11/6.11.3/submodules/qtlocation-everywhere-src-6.11.3.tar.xz";
+      sha256 = "03jjfnrz2aks282ccd9964dx5qq17xr8lipch0h09m20nmmzl4sl";
+      name = "qtlocation-everywhere-src-6.11.3.tar.xz";
     };
   };
   qtlottie = {
-    version = "6.11.2";
+    version = "6.11.3";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.11/6.11.2/submodules/qtlottie-everywhere-src-6.11.2.tar.xz";
-      sha256 = "0lj8a90frd265waypkwghabj0r9h5p6vh1dlrjksksyr2qkp2g7m";
-      name = "qtlottie-everywhere-src-6.11.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.11/6.11.3/submodules/qtlottie-everywhere-src-6.11.3.tar.xz";
+      sha256 = "172vanjlj29s12idmzqs8yil9mzc4k4fv848a765mvp0fz4mk7jz";
+      name = "qtlottie-everywhere-src-6.11.3.tar.xz";
     };
   };
   qtmultimedia = {
-    version = "6.11.2";
+    version = "6.11.3";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.11/6.11.2/submodules/qtmultimedia-everywhere-src-6.11.2.tar.xz";
-      sha256 = "17yd17qm0jxfimkqs843z5m86ciif1pcs8h66vdkqybbxh15wywn";
-      name = "qtmultimedia-everywhere-src-6.11.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.11/6.11.3/submodules/qtmultimedia-everywhere-src-6.11.3.tar.xz";
+      sha256 = "1rl8f90zq32nqkq5vhdf1zna327rvx52lxki71n6hdyippljs5rx";
+      name = "qtmultimedia-everywhere-src-6.11.3.tar.xz";
     };
   };
   qtnetworkauth = {
-    version = "6.11.2";
+    version = "6.11.3";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.11/6.11.2/submodules/qtnetworkauth-everywhere-src-6.11.2.tar.xz";
-      sha256 = "0nx03zab9jrzkrwali45czswlniwbh0v0nx17wwj8y5bfwqc50qc";
-      name = "qtnetworkauth-everywhere-src-6.11.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.11/6.11.3/submodules/qtnetworkauth-everywhere-src-6.11.3.tar.xz";
+      sha256 = "1hvdzd4hdrzi7570wajlr7bmkcm95c2xm4ns8vka8sc22n12y7m4";
+      name = "qtnetworkauth-everywhere-src-6.11.3.tar.xz";
     };
   };
   qtopenapi = {
-    version = "6.11.2";
+    version = "6.11.3";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.11/6.11.2/submodules/qtopenapi-everywhere-src-6.11.2.tar.xz";
-      sha256 = "1873byinl4ikm3bncz869fjhn1z2jwj9s0bg3h9ncnn4kl0fp74b";
-      name = "qtopenapi-everywhere-src-6.11.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.11/6.11.3/submodules/qtopenapi-everywhere-src-6.11.3.tar.xz";
+      sha256 = "0hd0dbp2b1959xggqngckpw106xaajr858rzpwrp3kvmkrj6zz63";
+      name = "qtopenapi-everywhere-src-6.11.3.tar.xz";
     };
   };
   qtpositioning = {
-    version = "6.11.2";
+    version = "6.11.3";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.11/6.11.2/submodules/qtpositioning-everywhere-src-6.11.2.tar.xz";
-      sha256 = "16blmv0plbh0l214q6phfp7jb18201cyqk66v8555cd38fnibkyq";
-      name = "qtpositioning-everywhere-src-6.11.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.11/6.11.3/submodules/qtpositioning-everywhere-src-6.11.3.tar.xz";
+      sha256 = "18gcfdf6xrxj9shwdv1l3kk1k4zcc221g5lfdr3n2wib86y9b1m3";
+      name = "qtpositioning-everywhere-src-6.11.3.tar.xz";
     };
   };
   qtquick3d = {
-    version = "6.11.2";
+    version = "6.11.3";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.11/6.11.2/submodules/qtquick3d-everywhere-src-6.11.2.tar.xz";
-      sha256 = "1d1pcy9ipjsipczrassn6h9jq2bx7v1457fg6wx3f9nvivqf3f1s";
-      name = "qtquick3d-everywhere-src-6.11.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.11/6.11.3/submodules/qtquick3d-everywhere-src-6.11.3.tar.xz";
+      sha256 = "15ncmh7fgv50qsdk5hqzbk0ffx2qiv6ckdz9r3925vnkxa8j8pf0";
+      name = "qtquick3d-everywhere-src-6.11.3.tar.xz";
     };
   };
   qtquick3dphysics = {
-    version = "6.11.2";
+    version = "6.11.3";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.11/6.11.2/submodules/qtquick3dphysics-everywhere-src-6.11.2.tar.xz";
-      sha256 = "0vmqvr68qq0caglackln225xj3p8srdycykw3m44iz458b7j8nhw";
-      name = "qtquick3dphysics-everywhere-src-6.11.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.11/6.11.3/submodules/qtquick3dphysics-everywhere-src-6.11.3.tar.xz";
+      sha256 = "0gcjd471lv9knjx457zh5jx2cw64xfn7drx6zq8vxpbad60n2lzd";
+      name = "qtquick3dphysics-everywhere-src-6.11.3.tar.xz";
     };
   };
   qtquickeffectmaker = {
-    version = "6.11.2";
+    version = "6.11.3";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.11/6.11.2/submodules/qtquickeffectmaker-everywhere-src-6.11.2.tar.xz";
-      sha256 = "1dswhg102b09x3p3iyldmwkhnkphcisl4jp2dbisacz9hirdq8vr";
-      name = "qtquickeffectmaker-everywhere-src-6.11.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.11/6.11.3/submodules/qtquickeffectmaker-everywhere-src-6.11.3.tar.xz";
+      sha256 = "0pxvpg87l0g3k8y4zzyz3a56293kxz342d5vd5viz0gk95mgwp3l";
+      name = "qtquickeffectmaker-everywhere-src-6.11.3.tar.xz";
     };
   };
   qtquicktimeline = {
-    version = "6.11.2";
+    version = "6.11.3";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.11/6.11.2/submodules/qtquicktimeline-everywhere-src-6.11.2.tar.xz";
-      sha256 = "05qxi1gqv02af28rlzlbmxc4v939i920gqblvrfh9i50002z22i5";
-      name = "qtquicktimeline-everywhere-src-6.11.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.11/6.11.3/submodules/qtquicktimeline-everywhere-src-6.11.3.tar.xz";
+      sha256 = "14n687llw4jfc30p56nvbnizwx7qisn4rzsdziw66gyili9j9rg0";
+      name = "qtquicktimeline-everywhere-src-6.11.3.tar.xz";
     };
   };
   qtremoteobjects = {
-    version = "6.11.2";
+    version = "6.11.3";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.11/6.11.2/submodules/qtremoteobjects-everywhere-src-6.11.2.tar.xz";
-      sha256 = "1zbwg7pzswibjjx2vgcl3r4v47xhdwk0c9bik8bv3hlyg60rc32y";
-      name = "qtremoteobjects-everywhere-src-6.11.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.11/6.11.3/submodules/qtremoteobjects-everywhere-src-6.11.3.tar.xz";
+      sha256 = "10s2zmdhrfigwdimq33kwnnc2whizhlr0fc2c6wn3bhlc6mfh1vy";
+      name = "qtremoteobjects-everywhere-src-6.11.3.tar.xz";
     };
   };
   qtscxml = {
-    version = "6.11.2";
+    version = "6.11.3";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.11/6.11.2/submodules/qtscxml-everywhere-src-6.11.2.tar.xz";
-      sha256 = "1zrmxhf2a58dynbxij08vxa6x7b6jllcfwvrhlhgpgzqlyxw957m";
-      name = "qtscxml-everywhere-src-6.11.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.11/6.11.3/submodules/qtscxml-everywhere-src-6.11.3.tar.xz";
+      sha256 = "07q8sbgd0mz3afqz4aklgvf4hhy7fn3vxzwrbilhk5jdsa17g7fq";
+      name = "qtscxml-everywhere-src-6.11.3.tar.xz";
     };
   };
   qtsensors = {
-    version = "6.11.2";
+    version = "6.11.3";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.11/6.11.2/submodules/qtsensors-everywhere-src-6.11.2.tar.xz";
-      sha256 = "069ij142dvh4spqp9584pfqqj8265x659xb35wcf5s1jzd6y9j38";
-      name = "qtsensors-everywhere-src-6.11.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.11/6.11.3/submodules/qtsensors-everywhere-src-6.11.3.tar.xz";
+      sha256 = "1d5fyxqkhpiz0g6afmisy5yg3h8yr79sr03ha83sdpd378s647c4";
+      name = "qtsensors-everywhere-src-6.11.3.tar.xz";
     };
   };
   qtserialbus = {
-    version = "6.11.2";
+    version = "6.11.3";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.11/6.11.2/submodules/qtserialbus-everywhere-src-6.11.2.tar.xz";
-      sha256 = "1h9nvwhbfhb5js0458ha653n04d46m70j4gh8gn4bc7njnxcj1lg";
-      name = "qtserialbus-everywhere-src-6.11.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.11/6.11.3/submodules/qtserialbus-everywhere-src-6.11.3.tar.xz";
+      sha256 = "17jnhjr909ld4yasz31sryzk0q2jwb7azaarghnpyymi443sjjlk";
+      name = "qtserialbus-everywhere-src-6.11.3.tar.xz";
     };
   };
   qtserialport = {
-    version = "6.11.2";
+    version = "6.11.3";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.11/6.11.2/submodules/qtserialport-everywhere-src-6.11.2.tar.xz";
-      sha256 = "13md2wdypib4wjw3mai8hqfyjjs4l67232dnxjr32ks42qv76fnz";
-      name = "qtserialport-everywhere-src-6.11.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.11/6.11.3/submodules/qtserialport-everywhere-src-6.11.3.tar.xz";
+      sha256 = "08hpc0k68jb1c10x0k4sq8n5r27vm6djqzqgk0dwww70mh7gp6xh";
+      name = "qtserialport-everywhere-src-6.11.3.tar.xz";
     };
   };
   qtshadertools = {
-    version = "6.11.2";
+    version = "6.11.3";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.11/6.11.2/submodules/qtshadertools-everywhere-src-6.11.2.tar.xz";
-      sha256 = "070b41mzqf1b7xnxn2mh7ap79s2702a7bcwhd1c6axkmnyw4cl40";
-      name = "qtshadertools-everywhere-src-6.11.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.11/6.11.3/submodules/qtshadertools-everywhere-src-6.11.3.tar.xz";
+      sha256 = "06w0im9kvsiljzxpxyjw3b9af0x4n0ihdlpl0nxyq7n7br17jq6q";
+      name = "qtshadertools-everywhere-src-6.11.3.tar.xz";
     };
   };
   qtspeech = {
-    version = "6.11.2";
+    version = "6.11.3";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.11/6.11.2/submodules/qtspeech-everywhere-src-6.11.2.tar.xz";
-      sha256 = "166bqmcffdncyr64zw4h99c9ng19nk30ys371br4j03ikpf0a7cw";
-      name = "qtspeech-everywhere-src-6.11.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.11/6.11.3/submodules/qtspeech-everywhere-src-6.11.3.tar.xz";
+      sha256 = "132p46d10rj4pindpk1qx9i92p8ndjzyv896b742s37j45vv7bfg";
+      name = "qtspeech-everywhere-src-6.11.3.tar.xz";
     };
   };
   qtsvg = {
-    version = "6.11.2";
+    version = "6.11.3";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.11/6.11.2/submodules/qtsvg-everywhere-src-6.11.2.tar.xz";
-      sha256 = "0xhq64622f6iz42xj4dn0jjgs4jwd9gbi1zyczxjck58xizk756m";
-      name = "qtsvg-everywhere-src-6.11.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.11/6.11.3/submodules/qtsvg-everywhere-src-6.11.3.tar.xz";
+      sha256 = "08vil24l3ka6k74x69dcs0csxw6z7wk15p9fm8z1rnd2nnj6zpwv";
+      name = "qtsvg-everywhere-src-6.11.3.tar.xz";
     };
   };
   qttasktree = {
-    version = "6.11.2";
+    version = "6.11.3";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.11/6.11.2/submodules/qttasktree-everywhere-src-6.11.2.tar.xz";
-      sha256 = "1n1yq8hws4yq0raanfkjj2r4z671mic2dspg2p6sc5hny292jxn0";
-      name = "qttasktree-everywhere-src-6.11.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.11/6.11.3/submodules/qttasktree-everywhere-src-6.11.3.tar.xz";
+      sha256 = "01fvxjvhj0bzhgb9x7zgpjz6z709xpdvshic43m642zasf1fpqhh";
+      name = "qttasktree-everywhere-src-6.11.3.tar.xz";
     };
   };
   qttools = {
-    version = "6.11.2";
+    version = "6.11.3";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.11/6.11.2/submodules/qttools-everywhere-src-6.11.2.tar.xz";
-      sha256 = "07h4nhk02izczi1wz6dh7gab84vzk7rkm30wwq4pwbsibkrmm9wy";
-      name = "qttools-everywhere-src-6.11.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.11/6.11.3/submodules/qttools-everywhere-src-6.11.3.tar.xz";
+      sha256 = "1v31dkyncfkhgscd1w8gapi0x4r511f6mrjccka3dyjkwsgafk2j";
+      name = "qttools-everywhere-src-6.11.3.tar.xz";
     };
   };
   qttranslations = {
-    version = "6.11.2";
+    version = "6.11.3";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.11/6.11.2/submodules/qttranslations-everywhere-src-6.11.2.tar.xz";
-      sha256 = "0560cyg3j4fcsq7ikb7rraa8g5ymi9lscmmhqfmryylklz0q85h2";
-      name = "qttranslations-everywhere-src-6.11.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.11/6.11.3/submodules/qttranslations-everywhere-src-6.11.3.tar.xz";
+      sha256 = "1wlhwa2785hjgzkb80sds0whkhviswy4m9fpx9g6flqyp5kk17j9";
+      name = "qttranslations-everywhere-src-6.11.3.tar.xz";
     };
   };
   qtvirtualkeyboard = {
-    version = "6.11.2";
+    version = "6.11.3";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.11/6.11.2/submodules/qtvirtualkeyboard-everywhere-src-6.11.2.tar.xz";
-      sha256 = "0bvwci70c4ng5zgzj621a723p22v58cmzbprbz6llkjw99rjcsjc";
-      name = "qtvirtualkeyboard-everywhere-src-6.11.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.11/6.11.3/submodules/qtvirtualkeyboard-everywhere-src-6.11.3.tar.xz";
+      sha256 = "0y3lpfn33sipbx0drvh933vdb142qzpq29w6bhidii2ww33a83kw";
+      name = "qtvirtualkeyboard-everywhere-src-6.11.3.tar.xz";
     };
   };
   qtwayland = {
-    version = "6.11.2";
+    version = "6.11.3";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.11/6.11.2/submodules/qtwayland-everywhere-src-6.11.2.tar.xz";
-      sha256 = "1pzr4a11dmlbpzfgcm7z95cvnm2r5pq71pg80vsi0aik75g63dwf";
-      name = "qtwayland-everywhere-src-6.11.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.11/6.11.3/submodules/qtwayland-everywhere-src-6.11.3.tar.xz";
+      sha256 = "15vcdwv8avqs0s6kard2lzcz55mfakf1ibyz88n20xbxdvmqaqbz";
+      name = "qtwayland-everywhere-src-6.11.3.tar.xz";
     };
   };
   qtwebchannel = {
-    version = "6.11.2";
+    version = "6.11.3";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.11/6.11.2/submodules/qtwebchannel-everywhere-src-6.11.2.tar.xz";
-      sha256 = "0pspql8j7yxjvvxwibavb4kw5lidh6a62rcjqbq8ga5xb2bi9czy";
-      name = "qtwebchannel-everywhere-src-6.11.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.11/6.11.3/submodules/qtwebchannel-everywhere-src-6.11.3.tar.xz";
+      sha256 = "06phzbzylw00s9jqrh3p0k2wn5gyb6a5xyyl9zfs182cj3121w8x";
+      name = "qtwebchannel-everywhere-src-6.11.3.tar.xz";
     };
   };
   qtwebengine = {
-    version = "6.11.2";
+    version = "6.11.3";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.11/6.11.2/submodules/qtwebengine-everywhere-src-6.11.2.tar.xz";
-      sha256 = "0qy1lyykwwkp288v0y5kqnd1pmz8frzicpgfcldkv4zz02mc20b1";
-      name = "qtwebengine-everywhere-src-6.11.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.11/6.11.3/submodules/qtwebengine-everywhere-src-6.11.3.tar.xz";
+      sha256 = "1jj3kwpsw74j6q1475c2ri7cds7yrc92qzsmcwg5g43djys02isg";
+      name = "qtwebengine-everywhere-src-6.11.3.tar.xz";
     };
   };
   qtwebsockets = {
-    version = "6.11.2";
+    version = "6.11.3";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.11/6.11.2/submodules/qtwebsockets-everywhere-src-6.11.2.tar.xz";
-      sha256 = "18y9ycpmny1czkqz7c97hp7l89vxj34h56y5wf87czy3hg1jbzib";
-      name = "qtwebsockets-everywhere-src-6.11.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.11/6.11.3/submodules/qtwebsockets-everywhere-src-6.11.3.tar.xz";
+      sha256 = "0fwq2q83y0sm96ldziyhlg908kf6q80h420gzr2a6rzc6z69mcqr";
+      name = "qtwebsockets-everywhere-src-6.11.3.tar.xz";
     };
   };
   qtwebview = {
-    version = "6.11.2";
+    version = "6.11.3";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.11/6.11.2/submodules/qtwebview-everywhere-src-6.11.2.tar.xz";
-      sha256 = "0k0zi0pzbcvrrjfzhim55rbaar4xrdmpip9y5ppxxnl9xq4y28by";
-      name = "qtwebview-everywhere-src-6.11.2.tar.xz";
+      url = "${mirror}/official_releases/qt/6.11/6.11.3/submodules/qtwebview-everywhere-src-6.11.3.tar.xz";
+      sha256 = "1dw9fbv8vqf0vzqsx9n6qhxg54lg1a19njrvkkilwnagmw908dpa";
+      name = "qtwebview-everywhere-src-6.11.3.tar.xz";
     };
   };
 }
