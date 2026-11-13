From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages: Gear 6.31 -> 6.32
Date: Fri, 13 Nov 2026 17:44:33 +0000
Message-ID: <587777.patch.7453ee47a0d0@nixpkgs.nixlore.dev>
In-Reply-To: <587777@nixpkgs.nixlore.dev>
References: <587777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587777/commits/7453ee47a0d0e5be3ee4fe1c465ad171dc73892d
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- baloo patches dropped
- ECM hook updated to set QML2_IMPORT_PATH, which upstream ECM now respects
- ECM patch updated to fix a small issue with upstream change, submitted upstream
---
 pkgs/kde/frameworks/baloo/default.nix         |  16 -
 .../extra-cmake-modules/default.nix           |   1 +
 .../extra-cmake-modules/ecm-hook.sh           |   2 +-
 .../extra-cmake-modules/search-qml.patch      |  23 +-
 pkgs/kde/generated/sources/frameworks.json    | 444 +++++++++---------
 5 files changed, 234 insertions(+), 252 deletions(-)

diff --git a/pkgs/kde/frameworks/baloo/default.nix b/pkgs/kde/frameworks/baloo/default.nix
index 5d1a1be8b396..dc05d254dfd5 100644
--- a/pkgs/kde/frameworks/baloo/default.nix
+++ b/pkgs/kde/frameworks/baloo/default.nix
@@ -2,26 +2,10 @@
   mkKdeDerivation,
   qtdeclarative,
   lmdb,
-  fetchpatch2,
 }:
 mkKdeDerivation {
   pname = "baloo";
 
-  # Patches for https://bugs.kde.org/show_bug.cgi?id=524392, both are merged in upstream already
-  # Can be removed with the release of KDE Frameworks > 6.31.0
-  patches = [
-    # https://invent.kde.org/frameworks/baloo/-/merge_requests/331
-    (fetchpatch2 {
-      url = "https://invent.kde.org/frameworks/baloo/-/commit/096b0d3f7166ed2bde0266cfad9f04ca50903090.patch";
-      hash = "sha256-S2zV9nJ007mG0+r9H8X3R2O6VcwddXdwPknlnaaBiDg=";
-    })
-    # https://invent.kde.org/frameworks/baloo/-/merge_requests/334
-    (fetchpatch2 {
-      url = "https://invent.kde.org/frameworks/baloo/-/commit/a5431882c8cb36116907f59c97b0d2d92a7fe543.patch";
-      hash = "sha256-mjTt5M7rtpW8tAgtCWswG/Q0GRIVvbOm+62behSSfkI=";
-    })
-  ];
-
   # kde-systemd-start-condition is not part of baloo
   postPatch = ''
     substituteInPlace src/file/kde-baloo.service.in --replace-fail @KDE_INSTALL_FULL_BINDIR@/kde-systemd-start-condition /run/current-system/sw/bin/kde-systemd-start-condition
diff --git a/pkgs/kde/frameworks/extra-cmake-modules/default.nix b/pkgs/kde/frameworks/extra-cmake-modules/default.nix
index e76bd3a6958a..769f03ad80a3 100644
--- a/pkgs/kde/frameworks/extra-cmake-modules/default.nix
+++ b/pkgs/kde/frameworks/extra-cmake-modules/default.nix
@@ -8,6 +8,7 @@ mkKdeDerivation {
 
   outputs = [ "out" ];
 
+  # https://invent.kde.org/frameworks/extra-cmake-modules/-/merge_requests/628
   patches = [
     ./search-qml.patch
   ];
diff --git a/pkgs/kde/frameworks/extra-cmake-modules/ecm-hook.sh b/pkgs/kde/frameworks/extra-cmake-modules/ecm-hook.sh
index 2bd98567724d..434255ef53c9 100644
--- a/pkgs/kde/frameworks/extra-cmake-modules/ecm-hook.sh
+++ b/pkgs/kde/frameworks/extra-cmake-modules/ecm-hook.sh
@@ -6,7 +6,7 @@ ecmEnvHook() {
     addToSearchPath XDG_DATA_DIRS "$1/share"
     addToSearchPath XDG_CONFIG_DIRS "$1/etc/xdg"
     if [ -n "${qtQmlPrefix-}" ]; then
-      addToSearchPath NIXPKGS_QML_SEARCH_PATHS "$1/$qtQmlPrefix"
+      addToSearchPath QML2_IMPORT_PATH "$1/$qtQmlPrefix"
     fi
 }
 addEnvHooks "$hostOffset" ecmEnvHook
diff --git a/pkgs/kde/frameworks/extra-cmake-modules/search-qml.patch b/pkgs/kde/frameworks/extra-cmake-modules/search-qml.patch
index 11e5a55f8825..3971b0d5dbb8 100644
--- a/pkgs/kde/frameworks/extra-cmake-modules/search-qml.patch
+++ b/pkgs/kde/frameworks/extra-cmake-modules/search-qml.patch
@@ -1,15 +1,12 @@
-diff --git a/modules/ECMFindQmlModule.cmake.in b/modules/ECMFindQmlModule.cmake.in
-index 7db160c1..03fa6916 100644
 --- a/modules/ECMFindQmlModule.cmake.in
 +++ b/modules/ECMFindQmlModule.cmake.in
-@@ -15,8 +15,8 @@ if (QT_MAJOR_VERSION EQUAL "6")
-     include(${ECM_MODULE_DIR}/ECMQmlModule.cmake)
-     # Get the qmldir file
-     _ecm_qmlmodule_uri_to_path(MODULEDIR "@MODULE_NAME@" "@VERSION@")
--    set(KDE_QMLDIR "${KDE_INSTALL_FULL_QMLDIR}/${MODULEDIR}")
--    find_file(QMLDIR_FILE qmldir ${KDE_QMLDIR} NO_CACHE)
-+    find_file(QMLDIR_FILE qmldir PATHS ENV NIXPKGS_QML_SEARCH_PATHS PATH_SUFFIXES ${MODULEDIR} NO_CACHE NO_DEFAULT_PATHS)
-+    cmake_path(GET QMLDIR_FILE PARENT_PATH KDE_QMLDIR)
-     if (NOT QMLDIR_FILE) # Check the install destination, the QT_PLUGIN_PATH might not be set up correctly at this point
-         # Check the Qt installation
-         ecm_query_qt(qt_qml_dir QT_INSTALL_QML)
+@@ -31,7 +31,8 @@ if (QT_MAJOR_VERSION EQUAL "6")
+     endif()
+ 
+     if (NOT MODULE_NOTFOUND AND NOT "@VERSION@" STREQUAL "") # Check if we even need to check the version
+-        find_file(VERSION_FILE kde-qmlmodule.version ${KDE_QMLDIR} NO_CACHE)
++        cmake_path(GET QMLDIR_FILE PARENT_PATH QMLDIR_DIR)
++        find_file(VERSION_FILE kde-qmlmodule.version ${QMLDIR_DIR} NO_CACHE)
+         if (VERSION_FILE)
+             file(READ "${VERSION_FILE}" FILE_CONTENTS)
+             if ("${FILE_CONTENTS}" MATCHES "([0-9]+(\\.[0-9]+)*)")
diff --git a/pkgs/kde/generated/sources/frameworks.json b/pkgs/kde/generated/sources/frameworks.json
index 58698b93477a..6b2bb373622b 100644
--- a/pkgs/kde/generated/sources/frameworks.json
+++ b/pkgs/kde/generated/sources/frameworks.json
@@ -1,372 +1,372 @@
 {
   "attica": {
-    "version": "6.31.0",
-    "url": "mirror://kde/stable/frameworks/6.31/attica-6.31.0.tar.xz",
-    "hash": "sha256-VplgHjqVfh7r+PvosfPZCN88CndZGbx5awgws0tZpn0="
+    "version": "6.32.0",
+    "url": "mirror://kde/stable/frameworks/6.32/attica-6.32.0.tar.xz",
+    "hash": "sha256-TytSVknGojkkvfJkfpzWxZEoXTPY1PAdtFs3Yi47g5s="
   },
   "baloo": {
-    "version": "6.31.0",
-    "url": "mirror://kde/stable/frameworks/6.31/baloo-6.31.0.tar.xz",
-    "hash": "sha256-F41lUKfFWoIDIhgoFKlqdWQ0OlBncpceSqyLHn5NGCk="
+    "version": "6.32.0",
+    "url": "mirror://kde/stable/frameworks/6.32/baloo-6.32.0.tar.xz",
+    "hash": "sha256-MFwOQdqwcMrCfS6VMKgaq5UVfddsHAD/6H0a0Ic02tc="
   },
   "bluez-qt": {
-    "version": "6.31.0",
-    "url": "mirror://kde/stable/frameworks/6.31/bluez-qt-6.31.0.tar.xz",
-    "hash": "sha256-IrJUSMa1Ny7k+6FbuTjmmKWZzsDWmBbOsEBUUch5yCc="
+    "version": "6.32.0",
+    "url": "mirror://kde/stable/frameworks/6.32/bluez-qt-6.32.0.tar.xz",
+    "hash": "sha256-U/lwU2bx4ULpIfPsMU1nPVE0G9INNYwz6+j+QhjSzWs="
   },
   "breeze-icons": {
-    "version": "6.31.0",
-    "url": "mirror://kde/stable/frameworks/6.31/breeze-icons-6.31.0.tar.xz",
-    "hash": "sha256-gqscE/eCyzcXbnwTxfssd1NqZfJLhdCRJ/NXX5F/tW0="
+    "version": "6.32.0",
+    "url": "mirror://kde/stable/frameworks/6.32/breeze-icons-6.32.0.tar.xz",
+    "hash": "sha256-PhQIfxgOzhBNv5yyPyxxQHWbndfDXY2d79/P3uU4Yo8="
   },
   "extra-cmake-modules": {
-    "version": "6.31.0",
-    "url": "mirror://kde/stable/frameworks/6.31/extra-cmake-modules-6.31.0.tar.xz",
-    "hash": "sha256-j3SvMp5MkYNYv+VDFvjPTVMMKERFlaPi+xUHX3KHfxc="
+    "version": "6.32.0",
+    "url": "mirror://kde/stable/frameworks/6.32/extra-cmake-modules-6.32.0.tar.xz",
+    "hash": "sha256-MF9OK4LrBzvmrD5QrOhVeLPAxAm+JizMUdRFRJ49kxI="
   },
   "frameworkintegration": {
-    "version": "6.31.0",
-    "url": "mirror://kde/stable/frameworks/6.31/frameworkintegration-6.31.0.tar.xz",
-    "hash": "sha256-t2xfsDecnDNkHSrr1kSdw69ucn6c41vEaWEbKOb0etE="
+    "version": "6.32.0",
+    "url": "mirror://kde/stable/frameworks/6.32/frameworkintegration-6.32.0.tar.xz",
+    "hash": "sha256-h04TQ06AjLCyCBrw+ZPgkjbQw+RKauN9T+ck7nVHqRI="
   },
   "kapidox": {
-    "version": "6.31.0",
-    "url": "mirror://kde/stable/frameworks/6.31/kapidox-6.31.0.tar.xz",
-    "hash": "sha256-bPCY3TxayHFps7f2zXxXEk+hBFUlq8eALfljn6MArdY="
+    "version": "6.32.0",
+    "url": "mirror://kde/stable/frameworks/6.32/kapidox-6.32.0.tar.xz",
+    "hash": "sha256-uFspWk/hsvwUSv/tZ4XoW7UwJosq2h35MMZRJ/c+30w="
   },
   "karchive": {
-    "version": "6.31.0",
-    "url": "mirror://kde/stable/frameworks/6.31/karchive-6.31.0.tar.xz",
-    "hash": "sha256-layvWkWVkxhBBOHBV870FexZoz5xZ0GGFp4N8zzayqw="
+    "version": "6.32.0",
+    "url": "mirror://kde/stable/frameworks/6.32/karchive-6.32.0.tar.xz",
+    "hash": "sha256-MGh9m+CuoFpO+IchKr2R18QzfLnxZmEPmOrCsBQH+x8="
   },
   "kauth": {
-    "version": "6.31.0",
-    "url": "mirror://kde/stable/frameworks/6.31/kauth-6.31.0.tar.xz",
-    "hash": "sha256-b7Tj0d4zZLq4JFO9Y1OH6EXyJ3ZMTXWtUFNIujouNPg="
+    "version": "6.32.0",
+    "url": "mirror://kde/stable/frameworks/6.32/kauth-6.32.0.tar.xz",
+    "hash": "sha256-W82ymKLuhLypOpiSR/1tbjSh4QKcquF3BahbisTb6Dc="
   },
   "kbookmarks": {
-    "version": "6.31.0",
-    "url": "mirror://kde/stable/frameworks/6.31/kbookmarks-6.31.0.tar.xz",
-    "hash": "sha256-LSxTwH+8gT6JG7yVo/9IKMno40joSg2U/CtprfWJf1U="
+    "version": "6.32.0",
+    "url": "mirror://kde/stable/frameworks/6.32/kbookmarks-6.32.0.tar.xz",
+    "hash": "sha256-p5bbDW+RvYeV7zMZ+F91B012vjFRGTNcM5zzfBVSpHI="
   },
   "kcalendarcore": {
-    "version": "6.31.0",
-    "url": "mirror://kde/stable/frameworks/6.31/kcalendarcore-6.31.0.tar.xz",
-    "hash": "sha256-3QllDEBu9g3bPj/lXdT6yoGaUAF1GX+I+PInnrtP4W4="
+    "version": "6.32.0",
+    "url": "mirror://kde/stable/frameworks/6.32/kcalendarcore-6.32.0.tar.xz",
+    "hash": "sha256-ZcewERFAgzoKVMu8MDiQ4D09kUaazk4nLht2qiE126c="
   },
   "kcmutils": {
-    "version": "6.31.0",
-    "url": "mirror://kde/stable/frameworks/6.31/kcmutils-6.31.0.tar.xz",
-    "hash": "sha256-58lilvLMMbaMMjVZiQ3x4ZfcucZjgiaC3JdzfBuBFhA="
+    "version": "6.32.0",
+    "url": "mirror://kde/stable/frameworks/6.32/kcmutils-6.32.0.tar.xz",
+    "hash": "sha256-RzOVeH5pIdNymOGRzBcY+IGPYwuYvfMSWDrSVgb2oJ4="
   },
   "kcodecs": {
-    "version": "6.31.0",
-    "url": "mirror://kde/stable/frameworks/6.31/kcodecs-6.31.0.tar.xz",
-    "hash": "sha256-LYifSv2IGuO8UydTx6J1j0WELUyoKKFx1SyPOWEo0IE="
+    "version": "6.32.0",
+    "url": "mirror://kde/stable/frameworks/6.32/kcodecs-6.32.0.tar.xz",
+    "hash": "sha256-L8GraQDfhIj+aYEf3lirN8fG/fbB8bMqAcIPOz2fbZw="
   },
   "kcolorscheme": {
-    "version": "6.31.0",
-    "url": "mirror://kde/stable/frameworks/6.31/kcolorscheme-6.31.0.tar.xz",
-    "hash": "sha256-QaixKk2fT9racOSFOHmi9Dp79D6HChjGA47r2Vah+GM="
+    "version": "6.32.0",
+    "url": "mirror://kde/stable/frameworks/6.32/kcolorscheme-6.32.0.tar.xz",
+    "hash": "sha256-I1xzr6RmacQcvi46FMWmrh+K2MuzhrP2UmH2VEnSuRU="
   },
   "kcompletion": {
-    "version": "6.31.0",
-    "url": "mirror://kde/stable/frameworks/6.31/kcompletion-6.31.0.tar.xz",
-    "hash": "sha256-ubACMFnAn639mqXWz0Cz+wpy2bRec7IUbCnCDfqzVok="
+    "version": "6.32.0",
+    "url": "mirror://kde/stable/frameworks/6.32/kcompletion-6.32.0.tar.xz",
+    "hash": "sha256-HsjA+VKvGxiwfDAmVhDCIKyt9CnvGhZVjSxkZ5uT3Mc="
   },
   "kconfig": {
-    "version": "6.31.0",
-    "url": "mirror://kde/stable/frameworks/6.31/kconfig-6.31.0.tar.xz",
-    "hash": "sha256-VXLj4Jj3z10Gx4zZQZJDM8DoRkbSoYqmtMmm9+ropck="
+    "version": "6.32.0",
+    "url": "mirror://kde/stable/frameworks/6.32/kconfig-6.32.0.tar.xz",
+    "hash": "sha256-Xske62sC24qMLjHj/92FFlv6gVcppFyhGSI2kJj9P88="
   },
   "kconfigwidgets": {
-    "version": "6.31.0",
-    "url": "mirror://kde/stable/frameworks/6.31/kconfigwidgets-6.31.0.tar.xz",
-    "hash": "sha256-qao3VlcCrBNTw2zxbMloyKozbTO8q50P9UGd0LHckt8="
+    "version": "6.32.0",
+    "url": "mirror://kde/stable/frameworks/6.32/kconfigwidgets-6.32.0.tar.xz",
+    "hash": "sha256-nX9grsLIFT6UTQkWhSlCq7eihFkUaxOD88VA5J3T2o0="
   },
   "kcontacts": {
-    "version": "6.31.0",
-    "url": "mirror://kde/stable/frameworks/6.31/kcontacts-6.31.0.tar.xz",
-    "hash": "sha256-mHvHocsNZC7S7zCmOWIVNasY6CXkXVJuGPHKHimmZtQ="
+    "version": "6.32.0",
+    "url": "mirror://kde/stable/frameworks/6.32/kcontacts-6.32.0.tar.xz",
+    "hash": "sha256-jGf6//HJy4T9x8prtmmI4whLtEuhsuX9Dy6+QMqPIZg="
   },
   "kcoreaddons": {
-    "version": "6.31.0",
-    "url": "mirror://kde/stable/frameworks/6.31/kcoreaddons-6.31.0.tar.xz",
-    "hash": "sha256-06hDJJF3puUXFKchHHOCnLBx2+vk8wQEQju7xXyl7pU="
+    "version": "6.32.0",
+    "url": "mirror://kde/stable/frameworks/6.32/kcoreaddons-6.32.0.tar.xz",
+    "hash": "sha256-9zc6d6+ulwmd5DWfuhOYe0ZhjMuVL5TdwRydMSd/5lE="
   },
   "kcrash": {
-    "version": "6.31.0",
-    "url": "mirror://kde/stable/frameworks/6.31/kcrash-6.31.0.tar.xz",
-    "hash": "sha256-iIPHQNXemuojIGDxDH87/cP4ORSy2R11fOLI7VNWIaY="
+    "version": "6.32.0",
+    "url": "mirror://kde/stable/frameworks/6.32/kcrash-6.32.0.tar.xz",
+    "hash": "sha256-/mJ98Xl/qSok5Tp/M94HERx1VgcAKNOfJYA1oMO9td8="
   },
   "kdav": {
-    "version": "6.31.0",
-    "url": "mirror://kde/stable/frameworks/6.31/kdav-6.31.0.tar.xz",
-    "hash": "sha256-2o6S0yAcVWa5MYz1J4ik6eA0++VW6h56bKjufeA99NA="
+    "version": "6.32.0",
+    "url": "mirror://kde/stable/frameworks/6.32/kdav-6.32.0.tar.xz",
+    "hash": "sha256-WMkbFjzMaAvwTityES6v72I9Ubi3TuwUq0+q0QlpFhI="
   },
   "kdbusaddons": {
-    "version": "6.31.0",
-    "url": "mirror://kde/stable/frameworks/6.31/kdbusaddons-6.31.0.tar.xz",
-    "hash": "sha256-cRD58Hts71CiOLAbI/KtyyNVLqHpHiqchPlsXZSmkDY="
+    "version": "6.32.0",
+    "url": "mirror://kde/stable/frameworks/6.32/kdbusaddons-6.32.0.tar.xz",
+    "hash": "sha256-hN2eB3XM/xjrdR9qhuqQm/nrSpVZa67wl2hLZkbjN2Q="
   },
   "kdeclarative": {
-    "version": "6.31.0",
-    "url": "mirror://kde/stable/frameworks/6.31/kdeclarative-6.31.0.tar.xz",
-    "hash": "sha256-RY6ytuFc02gpL7KppsSWIdAGwwbXw3yjvTCQUgmJQB4="
+    "version": "6.32.0",
+    "url": "mirror://kde/stable/frameworks/6.32/kdeclarative-6.32.0.tar.xz",
+    "hash": "sha256-nhhwVrPh1J7N4psw5KT18mM2ObYi3VljaerIbEXH8Wc="
   },
   "kded": {
-    "version": "6.31.0",
-    "url": "mirror://kde/stable/frameworks/6.31/kded-6.31.0.tar.xz",
-    "hash": "sha256-mmXm3silHLXk5uATwBKpd5BMqe50rLjZSOIDECWnIzs="
+    "version": "6.32.0",
+    "url": "mirror://kde/stable/frameworks/6.32/kded-6.32.0.tar.xz",
+    "hash": "sha256-6t4UTR4Ze4g1KffiYgNRNNf/RrhZ0L7/NKt3jLXvaDs="
   },
   "kdesu": {
-    "version": "6.31.0",
-    "url": "mirror://kde/stable/frameworks/6.31/kdesu-6.31.0.tar.xz",
-    "hash": "sha256-Tj7RQdU49tPuAtXrrW3QjCYPo4/QAFMX0M0Vwj7nxnY="
+    "version": "6.32.0",
+    "url": "mirror://kde/stable/frameworks/6.32/kdesu-6.32.0.tar.xz",
+    "hash": "sha256-2z9G2PKTvn4tTM9t09pyS2kftvgWvZY1L2WnLtg4wIo="
   },
   "kdnssd": {
-    "version": "6.31.0",
-    "url": "mirror://kde/stable/frameworks/6.31/kdnssd-6.31.0.tar.xz",
-    "hash": "sha256-e1iE7yJSK8JfgVhUaVa3W3L0bhr3dl/t9PuBa5w0V00="
+    "version": "6.32.0",
+    "url": "mirror://kde/stable/frameworks/6.32/kdnssd-6.32.0.tar.xz",
+    "hash": "sha256-YPjeFOSmAmxehDNVoYDa3QONbv5B65yaJESXGRVGa0E="
   },
   "kdoctools": {
-    "version": "6.31.0",
-    "url": "mirror://kde/stable/frameworks/6.31/kdoctools-6.31.0.tar.xz",
-    "hash": "sha256-alSwMZ13W40NXrr/0RSbeGJiHpl/7FZNoPsvy9aUoGA="
+    "version": "6.32.0",
+    "url": "mirror://kde/stable/frameworks/6.32/kdoctools-6.32.0.tar.xz",
+    "hash": "sha256-QxtsuMQZV27YbTiiSI2zXCa3IKv3tvm8LP0oBWIpoQ0="
   },
   "kfilemetadata": {
-    "version": "6.31.0",
-    "url": "mirror://kde/stable/frameworks/6.31/kfilemetadata-6.31.0.tar.xz",
-    "hash": "sha256-nJ3Y1KPQ38l8gXejkbgnZjhAL+D1Xl/4tDMuGrIU2lg="
+    "version": "6.32.0",
+    "url": "mirror://kde/stable/frameworks/6.32/kfilemetadata-6.32.0.tar.xz",
+    "hash": "sha256-90/LhX5SYTCV2bJkrG6N3w7KMmyIToyD/VNucLERJBo="
   },
   "kglobalaccel": {
-    "version": "6.31.0",
-    "url": "mirror://kde/stable/frameworks/6.31/kglobalaccel-6.31.0.tar.xz",
-    "hash": "sha256-EU8d4cTiWB96Nxk518Adb4NqTjC7DsOCfALN24IgkRg="
+    "version": "6.32.0",
+    "url": "mirror://kde/stable/frameworks/6.32/kglobalaccel-6.32.0.tar.xz",
+    "hash": "sha256-1a0Q6wQe+PRgdLsd9M80dYiEIdhJvGZ6evxsW/jMFkA="
   },
   "kguiaddons": {
-    "version": "6.31.0",
-    "url": "mirror://kde/stable/frameworks/6.31/kguiaddons-6.31.0.tar.xz",
-    "hash": "sha256-1EC741AoKwPIKNWYem2x8KT12HpSiQe/GeHlu3bUshk="
+    "version": "6.32.0",
+    "url": "mirror://kde/stable/frameworks/6.32/kguiaddons-6.32.0.tar.xz",
+    "hash": "sha256-6hv4edGB5JjReGRRI0oOWIJ/Nc+0xmdmFBLNVRdB6Bo="
   },
   "kholidays": {
-    "version": "6.31.0",
-    "url": "mirror://kde/stable/frameworks/6.31/kholidays-6.31.0.tar.xz",
-    "hash": "sha256-vbvosa5q1q8hFuPKLJhqMX4A8hX1itMgAOKq4rnX1hI="
+    "version": "6.32.0",
+    "url": "mirror://kde/stable/frameworks/6.32/kholidays-6.32.0.tar.xz",
+    "hash": "sha256-pq7t4LHFu6k/fmDXxv6EBRyzLZDTmBICxPkCN7X8F6c="
   },
   "ki18n": {
-    "version": "6.31.0",
-    "url": "mirror://kde/stable/frameworks/6.31/ki18n-6.31.0.tar.xz",
-    "hash": "sha256-n6Jxx6M7hWRR3h7T/xBWJsJ2P707EdMhCwLLMN5D8ro="
+    "version": "6.32.0",
+    "url": "mirror://kde/stable/frameworks/6.32/ki18n-6.32.0.tar.xz",
+    "hash": "sha256-tXSzgedRDPOxTWoW9u1WcCIPEN9/JJTCGledIModAX8="
   },
   "kiconthemes": {
-    "version": "6.31.0",
-    "url": "mirror://kde/stable/frameworks/6.31/kiconthemes-6.31.0.tar.xz",
-    "hash": "sha256-1lWNfcbtbekO87Xu+QXCX7YkFHoB0nAzKRRFNKXfWOw="
+    "version": "6.32.0",
+    "url": "mirror://kde/stable/frameworks/6.32/kiconthemes-6.32.0.tar.xz",
+    "hash": "sha256-G9T+MkavVSfBNq/GUHA+UjG4st4yyh6sSPoxCt7Ojbg="
   },
   "kidletime": {
-    "version": "6.31.0",
-    "url": "mirror://kde/stable/frameworks/6.31/kidletime-6.31.0.tar.xz",
-    "hash": "sha256-iKKTPw0yGWzgUPHPCpMRdL0MAUmqf6WMr7gBLZt4BkM="
+    "version": "6.32.0",
+    "url": "mirror://kde/stable/frameworks/6.32/kidletime-6.32.0.tar.xz",
+    "hash": "sha256-p7U/9aX4C/i4hps3feEVlMnlvM+EBkyW79a6sWl0wb4="
   },
   "kimageformats": {
-    "version": "6.31.0",
-    "url": "mirror://kde/stable/frameworks/6.31/kimageformats-6.31.0.tar.xz",
-    "hash": "sha256-YqCpK2t+EXJWwK0RXxx8yO80O7O4C3IcySQM+nZlfIw="
+    "version": "6.32.0",
+    "url": "mirror://kde/stable/frameworks/6.32/kimageformats-6.32.0.tar.xz",
+    "hash": "sha256-KYBp6rhNNLkJ/CcdgYsHYsbGPMhJDy2LD+SNwNiAS1w="
   },
   "kio": {
-    "version": "6.31.0",
-    "url": "mirror://kde/stable/frameworks/6.31/kio-6.31.0.tar.xz",
-    "hash": "sha256-zcjjeHvh9KXI+KRfq6tc9UDvY4DFScb9mE8V8JO16sA="
+    "version": "6.32.0",
+    "url": "mirror://kde/stable/frameworks/6.32/kio-6.32.0.tar.xz",
+    "hash": "sha256-0W0wKj23oUBwMILwqafHEnpb/3lcSX8q5/jLtTsQC1k="
   },
   "kirigami": {
-    "version": "6.31.0",
-    "url": "mirror://kde/stable/frameworks/6.31/kirigami-6.31.0.tar.xz",
-    "hash": "sha256-gRqKFQ5jYhYmnANG5iRwmX+ighE6OeMrLTMr1ZaZJvA="
+    "version": "6.32.0",
+    "url": "mirror://kde/stable/frameworks/6.32/kirigami-6.32.0.tar.xz",
+    "hash": "sha256-HLE+860YhXJsODvNGjXElNs+nCz4e0k5jqNNYxKc9tc="
   },
   "kitemmodels": {
-    "version": "6.31.0",
-    "url": "mirror://kde/stable/frameworks/6.31/kitemmodels-6.31.0.tar.xz",
-    "hash": "sha256-vNXZW9MAxbi2QA0Ie/v2bv7DTTYXrvkIeODJBAf2lkw="
+    "version": "6.32.0",
+    "url": "mirror://kde/stable/frameworks/6.32/kitemmodels-6.32.0.tar.xz",
+    "hash": "sha256-OigNvfwHM//JYHiXEJtwtXr4nIHfylNKuS77lI6rMXk="
   },
   "kitemviews": {
-    "version": "6.31.0",
-    "url": "mirror://kde/stable/frameworks/6.31/kitemviews-6.31.0.tar.xz",
-    "hash": "sha256-zw2b8XVhntds2pmiCwTTSQgqfA5L0bLOHc8mMRMcq80="
+    "version": "6.32.0",
+    "url": "mirror://kde/stable/frameworks/6.32/kitemviews-6.32.0.tar.xz",
+    "hash": "sha256-/Nhp2efOpuKWrgJApvqwfzF2KvzD9Cc4HbcD+f3a7yg="
   },
   "kjobwidgets": {
-    "version": "6.31.0",
-    "url": "mirror://kde/stable/frameworks/6.31/kjobwidgets-6.31.0.tar.xz",
-    "hash": "sha256-tzQYbtQejMhMKl+bphtGB12s8HZFDct403pdAdzYxp4="
+    "version": "6.32.0",
+    "url": "mirror://kde/stable/frameworks/6.32/kjobwidgets-6.32.0.tar.xz",
+    "hash": "sha256-mOruKEYYG4KzVwZ9sArGXjvPAsETIrtjaqYCGm62XdI="
   },
   "kmime": {
-    "version": "6.31.0",
-    "url": "mirror://kde/stable/frameworks/6.31/kmime-6.31.0.tar.xz",
-    "hash": "sha256-hZpcIz7wpwr3b+Z42jsdUZCG3pzUEIJjQr3ywC6tz5A="
+    "version": "6.32.0",
+    "url": "mirror://kde/stable/frameworks/6.32/kmime-6.32.0.tar.xz",
+    "hash": "sha256-OQhwhC9Lav6rAaD3a2PiLwuX94j4gV2EekPXpPI+eUE="
   },
   "knewstuff": {
-    "version": "6.31.0",
-    "url": "mirror://kde/stable/frameworks/6.31/knewstuff-6.31.0.tar.xz",
-    "hash": "sha256-yUTDnqRUuVbQpx5v49eQrqRr04RH6iMcoh8xZ/jcElI="
+    "version": "6.32.0",
+    "url": "mirror://kde/stable/frameworks/6.32/knewstuff-6.32.0.tar.xz",
+    "hash": "sha256-ke4VhWu4MdH0Ai+0XIspsVvm6TMLvIRH+t7unW8Wqyc="
   },
   "knotifications": {
-    "version": "6.31.0",
-    "url": "mirror://kde/stable/frameworks/6.31/knotifications-6.31.0.tar.xz",
-    "hash": "sha256-NKmgcVhbw+CZOrGcmpx91IE/WmEEt7CkcOAH8li+r3Y="
+    "version": "6.32.0",
+    "url": "mirror://kde/stable/frameworks/6.32/knotifications-6.32.0.tar.xz",
+    "hash": "sha256-XahmdL++UyQn8upSyG5tUiDN+40PrbjL7CulPUjsW+k="
   },
   "knotifyconfig": {
-    "version": "6.31.0",
-    "url": "mirror://kde/stable/frameworks/6.31/knotifyconfig-6.31.0.tar.xz",
-    "hash": "sha256-GFsybHRu6YPJ3Bn/Gc1AIF+b6dzStB5mGQFfhavMR+Y="
+    "version": "6.32.0",
+    "url": "mirror://kde/stable/frameworks/6.32/knotifyconfig-6.32.0.tar.xz",
+    "hash": "sha256-cI4ZhXtKx8z4JUExnSo7rDDBtFHnnksMceb1i8G1MHo="
   },
   "kpackage": {
-    "version": "6.31.0",
-    "url": "mirror://kde/stable/frameworks/6.31/kpackage-6.31.0.tar.xz",
-    "hash": "sha256-zf3JXMwx91PzDWKRjICY2FRLCMELcINWKIORmGccE6M="
+    "version": "6.32.0",
+    "url": "mirror://kde/stable/frameworks/6.32/kpackage-6.32.0.tar.xz",
+    "hash": "sha256-85WfSllWopzpvQg0ENffY9T5OhpORRy4fCzPg0mV48o="
   },
   "kparts": {
-    "version": "6.31.0",
-    "url": "mirror://kde/stable/frameworks/6.31/kparts-6.31.0.tar.xz",
-    "hash": "sha256-7cUuNObA7CWBHx7/58jAG+dwZxvnHnwvHFjl/6CdNgA="
+    "version": "6.32.0",
+    "url": "mirror://kde/stable/frameworks/6.32/kparts-6.32.0.tar.xz",
+    "hash": "sha256-8uQ3sDigsLPEDw38getWiVQsLU4fYCVDainhfxHKp50="
   },
   "kpeople": {
-    "version": "6.31.0",
-    "url": "mirror://kde/stable/frameworks/6.31/kpeople-6.31.0.tar.xz",
-    "hash": "sha256-ft9YMJySNod69v0MXjNQVKhWTfzkQHQzpsKUwaxACHc="
+    "version": "6.32.0",
+    "url": "mirror://kde/stable/frameworks/6.32/kpeople-6.32.0.tar.xz",
+    "hash": "sha256-Be1D1ziV5fS8wPVgdicPTESmrX/697O7osqGH/lhjWw="
   },
   "kplotting": {
-    "version": "6.31.0",
-    "url": "mirror://kde/stable/frameworks/6.31/kplotting-6.31.0.tar.xz",
-    "hash": "sha256-dOInULCPv+yKlvXK1zgs2GgARaJIwBfILdtc52uF6LY="
+    "version": "6.32.0",
+    "url": "mirror://kde/stable/frameworks/6.32/kplotting-6.32.0.tar.xz",
+    "hash": "sha256-zE72FvTvc4T3ZSdxmYRHZEeJwPmcUHvKgdMYRDtUwxw="
   },
   "kpty": {
-    "version": "6.31.0",
-    "url": "mirror://kde/stable/frameworks/6.31/kpty-6.31.0.tar.xz",
-    "hash": "sha256-QysKj+0tNV4ZEx4/Y8eFblyyb+STLsuEC+lGX6ByvOo="
+    "version": "6.32.0",
+    "url": "mirror://kde/stable/frameworks/6.32/kpty-6.32.0.tar.xz",
+    "hash": "sha256-7Ypv7uSTobmJMPt41A4JpaeYPsLynO0K/IP/vbVPYVI="
   },
   "kquickcharts": {
-    "version": "6.31.0",
-    "url": "mirror://kde/stable/frameworks/6.31/kquickcharts-6.31.0.tar.xz",
-    "hash": "sha256-LCwYweseocjZ3w3AhL0ncLAJncEMwMtoJ8fca9XTwh0="
+    "version": "6.32.0",
+    "url": "mirror://kde/stable/frameworks/6.32/kquickcharts-6.32.0.tar.xz",
+    "hash": "sha256-n2duUE9z+kPjlIM+UUUiuqw/PKK4xjkI7vf2vfEFMEY="
   },
   "krunner": {
-    "version": "6.31.0",
-    "url": "mirror://kde/stable/frameworks/6.31/krunner-6.31.0.tar.xz",
-    "hash": "sha256-m8wlJYQpkb8OE9j+fZiYbI7ncOci7ajJ4avWCfHWVJI="
+    "version": "6.32.0",
+    "url": "mirror://kde/stable/frameworks/6.32/krunner-6.32.0.tar.xz",
+    "hash": "sha256-X5cptfFg/fF8Z2uN0cXtrYYVdtR5PBogzQyyP/nSBSs="
   },
   "kservice": {
-    "version": "6.31.0",
-    "url": "mirror://kde/stable/frameworks/6.31/kservice-6.31.0.tar.xz",
-    "hash": "sha256-o+aWTKEqrphPNgD7Q5wakG/+j+zCER+/o/sABS1WbiM="
+    "version": "6.32.0",
+    "url": "mirror://kde/stable/frameworks/6.32/kservice-6.32.0.tar.xz",
+    "hash": "sha256-SVVFrHEgMF48E9XRx3YMVgdSfbWBbGzu34yaYjsFHi4="
   },
   "kstatusnotifieritem": {
-    "version": "6.31.0",
-    "url": "mirror://kde/stable/frameworks/6.31/kstatusnotifieritem-6.31.0.tar.xz",
-    "hash": "sha256-JKI991ZKfikWohHrRnRwSA5EyeKlX4g1D8QYrY8hHoM="
+    "version": "6.32.0",
+    "url": "mirror://kde/stable/frameworks/6.32/kstatusnotifieritem-6.32.0.tar.xz",
+    "hash": "sha256-Rsnr99UxmivekSNCftsne4cXQPT3n2Xnmjgt3n4Ykdk="
   },
   "ksvg": {
-    "version": "6.31.0",
-    "url": "mirror://kde/stable/frameworks/6.31/ksvg-6.31.0.tar.xz",
-    "hash": "sha256-HKz+lmDNtWTtxMC/aVeHdqVAAbEUrm+ypPp32iX8otE="
+    "version": "6.32.0",
+    "url": "mirror://kde/stable/frameworks/6.32/ksvg-6.32.0.tar.xz",
+    "hash": "sha256-gplJjUY3OoSBHSlBX55aEV9JG9e1+hHBZI/DbKk3StY="
   },
   "ktexteditor": {
-    "version": "6.31.0",
-    "url": "mirror://kde/stable/frameworks/6.31/ktexteditor-6.31.0.tar.xz",
-    "hash": "sha256-AuLZ2+QLUXhhr3rY3XFR0Iy/hL6fjE4P7PAFs/x0Haw="
+    "version": "6.32.0",
+    "url": "mirror://kde/stable/frameworks/6.32/ktexteditor-6.32.0.tar.xz",
+    "hash": "sha256-E9kG7KwxFY62im1jFaZJSKPnkoLWyTFugvw4yGZA0IQ="
   },
   "ktexttemplate": {
-    "version": "6.31.0",
-    "url": "mirror://kde/stable/frameworks/6.31/ktexttemplate-6.31.0.tar.xz",
-    "hash": "sha256-RhwNFnJDD2RtmNiewiaRL3rOAx/aAgogm5zicP0UbAw="
+    "version": "6.32.0",
+    "url": "mirror://kde/stable/frameworks/6.32/ktexttemplate-6.32.0.tar.xz",
+    "hash": "sha256-B0oWFqQWALNY4gxAyrFhE5BsI5RgCk/cYqImlsw9QVY="
   },
   "ktextwidgets": {
-    "version": "6.31.0",
-    "url": "mirror://kde/stable/frameworks/6.31/ktextwidgets-6.31.0.tar.xz",
-    "hash": "sha256-sSL4axefn594GKcdvMPOKd2slgXlW/HS+4hfO4/pwLI="
+    "version": "6.32.0",
+    "url": "mirror://kde/stable/frameworks/6.32/ktextwidgets-6.32.0.tar.xz",
+    "hash": "sha256-fYv5EdYAvWldLJqb3Q/ybkAJIZWqGJJq34mu9GozDoQ="
   },
   "kunitconversion": {
-    "version": "6.31.0",
-    "url": "mirror://kde/stable/frameworks/6.31/kunitconversion-6.31.0.tar.xz",
-    "hash": "sha256-/cCJjozqeQDzjXbwB2azZiIB9xIb3LfIFcLPe6Q96Ms="
+    "version": "6.32.0",
+    "url": "mirror://kde/stable/frameworks/6.32/kunitconversion-6.32.0.tar.xz",
+    "hash": "sha256-r15ypc9+49A24EVEH8hKXpwUK+bUa9NsFJDRzsXn7P0="
   },
   "kuserfeedback": {
-    "version": "6.31.0",
-    "url": "mirror://kde/stable/frameworks/6.31/kuserfeedback-6.31.0.tar.xz",
-    "hash": "sha256-anYfLrFQcRAQey3fKnI7vm+iBerAhs4EpCcv36u3wxo="
+    "version": "6.32.0",
+    "url": "mirror://kde/stable/frameworks/6.32/kuserfeedback-6.32.0.tar.xz",
+    "hash": "sha256-FWyt/53kh1OEQKf2z85KTwJA3CLMvk1I83+xvYTHXuU="
   },
   "kwallet": {
-    "version": "6.31.0",
-    "url": "mirror://kde/stable/frameworks/6.31/kwallet-6.31.0.tar.xz",
-    "hash": "sha256-zokV8zwdOlfXONg8gILDp23MKaHd2Ym+5Oo5YeVRZuY="
+    "version": "6.32.0",
+    "url": "mirror://kde/stable/frameworks/6.32/kwallet-6.32.0.tar.xz",
+    "hash": "sha256-1o90YXUZ0evIjxUsKdUTM/YAufCqh1fApP5JpApRB/o="
   },
   "kwidgetsaddons": {
-    "version": "6.31.0",
-    "url": "mirror://kde/stable/frameworks/6.31/kwidgetsaddons-6.31.0.tar.xz",
-    "hash": "sha256-lNGhujNKODw4t/QjjZOJXd0rQPPWURsWk3vJUbVCtaU="
+    "version": "6.32.0",
+    "url": "mirror://kde/stable/frameworks/6.32/kwidgetsaddons-6.32.0.tar.xz",
+    "hash": "sha256-U7L1pl31G+TBXtFMk2qtSAqz40JaTqbtlYl+5I4XPek="
   },
   "kwindowsystem": {
-    "version": "6.31.0",
-    "url": "mirror://kde/stable/frameworks/6.31/kwindowsystem-6.31.0.tar.xz",
-    "hash": "sha256-mWj2a6dQQySAlg4yHdfsMuLqGaFZZJbzkUd5doSEL1c="
+    "version": "6.32.0",
+    "url": "mirror://kde/stable/frameworks/6.32/kwindowsystem-6.32.0.tar.xz",
+    "hash": "sha256-Q6MuuUDHQPWsyRfOJMSTm6CLngjCYJHbtVd60O9086A="
   },
   "kxmlgui": {
-    "version": "6.31.0",
-    "url": "mirror://kde/stable/frameworks/6.31/kxmlgui-6.31.0.tar.xz",
-    "hash": "sha256-BIwiKaOexxd0Cla06LI9wuaM76NsS2q2UhBKDcGm+9g="
+    "version": "6.32.0",
+    "url": "mirror://kde/stable/frameworks/6.32/kxmlgui-6.32.0.tar.xz",
+    "hash": "sha256-O5vmXU8w43K8m3cyHaWjHeyf6ZepRqaooDtkN3hWqzg="
   },
   "modemmanager-qt": {
-    "version": "6.31.0",
-    "url": "mirror://kde/stable/frameworks/6.31/modemmanager-qt-6.31.0.tar.xz",
-    "hash": "sha256-6BZWXOS5FfqIWmsDnlgqR36EuwG8oyKd9fG3nfoBuBA="
+    "version": "6.32.0",
+    "url": "mirror://kde/stable/frameworks/6.32/modemmanager-qt-6.32.0.tar.xz",
+    "hash": "sha256-sr6dhPtgNdecZCwfa4GW0/BOZz6mHhHe6ovwQhOw/oc="
   },
   "networkmanager-qt": {
-    "version": "6.31.0",
-    "url": "mirror://kde/stable/frameworks/6.31/networkmanager-qt-6.31.0.tar.xz",
-    "hash": "sha256-sEX3Qw9m8Wx7ue6MJU/m02MadCYMG5vmtMmrGHPsn14="
+    "version": "6.32.0",
+    "url": "mirror://kde/stable/frameworks/6.32/networkmanager-qt-6.32.0.tar.xz",
+    "hash": "sha256-AoE068uKugOUN3d1oVdByNw/wzr5ZRUIptgZrB5/MaA="
   },
   "oxygen-icons": {
-    "version": "6.31.0",
-    "url": "mirror://kde/stable/frameworks/6.31/oxygen-icons-6.31.0.tar.xz",
-    "hash": "sha256-9jgRIGx8AbeMYlq/voZkhLcYSb6DMnKnN1u5+GrH1bU="
+    "version": "6.32.0",
+    "url": "mirror://kde/stable/frameworks/6.32/oxygen-icons-6.32.0.tar.xz",
+    "hash": "sha256-dDtSd8Y1kthKUaZD5TgdavvFx1Y/93X6rmAFMR0b/M0="
   },
   "prison": {
-    "version": "6.31.0",
-    "url": "mirror://kde/stable/frameworks/6.31/prison-6.31.0.tar.xz",
-    "hash": "sha256-MM21Vk73bEwqb+UJI0CVwTKfMBZSQ7gQCDEqEYLTJrw="
+    "version": "6.32.0",
+    "url": "mirror://kde/stable/frameworks/6.32/prison-6.32.0.tar.xz",
+    "hash": "sha256-E9kE91FP/jLkn+CaK14QEl+CXULCbuUilMFc4b+rOXA="
   },
   "purpose": {
-    "version": "6.31.0",
-    "url": "mirror://kde/stable/frameworks/6.31/purpose-6.31.0.tar.xz",
-    "hash": "sha256-ZltXmmtMTW+fGag/6ALacKZdONmyMZNHG1tk5lt6VcM="
+    "version": "6.32.0",
+    "url": "mirror://kde/stable/frameworks/6.32/purpose-6.32.0.tar.xz",
+    "hash": "sha256-YHt8tjcwqX1EdFSxdxO3O6fSN6oDO1WA4kfMdT2/NeE="
   },
   "qqc2-desktop-style": {
-    "version": "6.31.0",
-    "url": "mirror://kde/stable/frameworks/6.31/qqc2-desktop-style-6.31.0.tar.xz",
-    "hash": "sha256-4BNQyjHPElC53ggB7LoxoEBsqyTIGj5w38kMJKz41xc="
+    "version": "6.32.0",
+    "url": "mirror://kde/stable/frameworks/6.32/qqc2-desktop-style-6.32.0.tar.xz",
+    "hash": "sha256-VyacZiwl0MzqluEopUvFfDq+C2uX71huoRlcFHr8Ojg="
   },
   "solid": {
-    "version": "6.31.0",
-    "url": "mirror://kde/stable/frameworks/6.31/solid-6.31.0.tar.xz",
-    "hash": "sha256-gpUKPRmos8ysEbvMKX4TK5dZIeJbOG9GKr5XJ6ePHjU="
+    "version": "6.32.0",
+    "url": "mirror://kde/stable/frameworks/6.32/solid-6.32.0.tar.xz",
+    "hash": "sha256-liCmBlQDxQl/zgUYq7fU8Dj08RMn586UCUrpVhvOAAg="
   },
   "sonnet": {
-    "version": "6.31.0",
-    "url": "mirror://kde/stable/frameworks/6.31/sonnet-6.31.0.tar.xz",
-    "hash": "sha256-ig2wTffI2dOG3dwuXZTxUEsVxjs9wJGk7rJRl4i1rsY="
+    "version": "6.32.0",
+    "url": "mirror://kde/stable/frameworks/6.32/sonnet-6.32.0.tar.xz",
+    "hash": "sha256-yuJoaxj0G95klPNT4dzMXwRel0i2MXWp/1ObO8k0ZvE="
   },
   "syndication": {
-    "version": "6.31.0",
-    "url": "mirror://kde/stable/frameworks/6.31/syndication-6.31.0.tar.xz",
-    "hash": "sha256-fNOsKZ/wFza3qaGi6zcAVhgQJnouOvUJNcPzzOljUHc="
+    "version": "6.32.0",
+    "url": "mirror://kde/stable/frameworks/6.32/syndication-6.32.0.tar.xz",
+    "hash": "sha256-ofx+QS5W7Z5Fft2McpWGUAf4nqCCyCkkVmf1Mhur/fA="
   },
   "syntax-highlighting": {
-    "version": "6.31.0",
-    "url": "mirror://kde/stable/frameworks/6.31/syntax-highlighting-6.31.0.tar.xz",
-    "hash": "sha256-fCpk0/1CrkM+lze5z2czua08sOISKF/WggFX2GgxMWw="
+    "version": "6.32.0",
+    "url": "mirror://kde/stable/frameworks/6.32/syntax-highlighting-6.32.0.tar.xz",
+    "hash": "sha256-Vh0BABUJKZrQV4oCNl5rxxTyeZckrFmAvAIcHsKkSmc="
   },
   "threadweaver": {
-    "version": "6.31.0",
-    "url": "mirror://kde/stable/frameworks/6.31/threadweaver-6.31.0.tar.xz",
-    "hash": "sha256-SmWUTcyhJnKs5tVKSLOpk9S0a2CVEGMWw6leyuavmQY="
+    "version": "6.32.0",
+    "url": "mirror://kde/stable/frameworks/6.32/threadweaver-6.32.0.tar.xz",
+    "hash": "sha256-s+6ebN/bPex8ffjn9mrOapTnOlMbpPHY97dDYOcgHgU="
   }
 }
\ No newline at end of file
