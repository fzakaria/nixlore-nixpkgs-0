From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] simulide_1_0_0: drop
Date: Sat, 05 Sep 2026 18:35:05 +0000
Message-ID: <560292.patch.7bc8e3677509@nixpkgs.nixlore.dev>
In-Reply-To: <560292@nixpkgs.nixlore.dev>
References: <560292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560292/commits/7bc8e3677509b67e2030203759178bb0cc7429fa
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../simulide/clang-fix-protected-field.patch  | 15 -----------
 pkgs/by-name/si/simulide/package.nix          | 25 +++----------------
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  1 -
 4 files changed, 5 insertions(+), 37 deletions(-)
 delete mode 100644 pkgs/by-name/si/simulide/clang-fix-protected-field.patch

diff --git a/pkgs/by-name/si/simulide/clang-fix-protected-field.patch b/pkgs/by-name/si/simulide/clang-fix-protected-field.patch
deleted file mode 100644
index a03c8871e13d..000000000000
--- a/pkgs/by-name/si/simulide/clang-fix-protected-field.patch
+++ /dev/null
@@ -1,15 +0,0 @@
-diff --git a/src/mcusim/mcuinterface.h b/src/mcusim/mcuinterface.h
-index cc5e24b..78871de 100644
---- a/src/mcusim/mcuinterface.h
-+++ b/src/mcusim/mcuinterface.h
-@@ -73,8 +73,9 @@ class McuInterface : public eElement
-         bool stepOne( int line );
-         virtual void stepCpu()=0;
-
--    protected:
-+    public:
-  static McuInterface* m_pSelf;
-+    protected:
-
-         QString m_firmware;     // firmware file loaded
-         QString m_device;
diff --git a/pkgs/by-name/si/simulide/package.nix b/pkgs/by-name/si/simulide/package.nix
index fefec77b1fd6..b0786acb4991 100644
--- a/pkgs/by-name/si/simulide/package.nix
+++ b/pkgs/by-name/si/simulide/package.nix
@@ -19,15 +19,6 @@ let
         inherit rev;
       };
     };
-    "1.0.0" = rec {
-      release = "SR2";
-      rev = "1449";
-      src = fetchbzr {
-        url = "https://code.launchpad.net/~arcachofo/simulide/1.0.0";
-        sha256 = "sha256-rJWZvnjVzaKXU2ktbde1w8LSNvu0jWkDIk4dq2l7t5g=";
-        inherit rev;
-      };
-    };
     "1.1.0" = rec {
       release = "SR2";
       rev = "28965e3bd6dd118598db1f5639ce1cf2e3c56e36";
@@ -55,7 +46,7 @@ let
   inherit (versionInfo.${versionNum} or (throw "Unsupported versionNum")) release rev src;
 
   iconPath =
-    if lib.versionOlder versionNum "1.0.0" then
+    if versionNum == "0.4.15" then
       "resources/icons/hicolor/256x256/simulide.png" # upstream had a messed up icon path in this release
     else
       "resources/icons/simulide.png";
@@ -68,13 +59,6 @@ stdenv.mkDerivation {
   version = "${versionNum}-${release}";
   inherit src;
 
-  patches = lib.optionals (versionNum == "1.0.0") [
-    # a static field was declared as protected but was accessed
-    # from a place where it would have had to be public
-    # this is only an error when using clang, gcc is more lenient
-    ./clang-fix-protected-field.patch
-  ];
-
   postPatch = ''
     sed -i resources/simulide.desktop \
       -e "s|^Exec=.*$|Exec=simulide|" \
@@ -92,7 +76,7 @@ stdenv.mkDerivation {
       -e "/^ *QMAKE_CXX *=/d" \
       -e "/^ *QMAKE_LINK *=/d"
 
-    ${lib.optionalString (lib.versionOlder versionNum "1.0.0") ''
+    ${lib.optionalString (versionNum == "0.4.15") ''
       # GCC 13 needs the <cstdint> header explicitly included
       sed -i src/gpsim/value.h -e '1i #include <cstdint>'
       sed -i src/gpsim/modules/watchdog.h -e '1i #include <cstdint>'
@@ -115,7 +99,7 @@ stdenv.mkDerivation {
     libsForQt5.qtserialport
     libsForQt5.qtmultimedia
   ]
-  ++ lib.optionals (lib.versionOlder versionNum "1.1.0") [
+  ++ lib.optionals (versionNum == "0.4.15") [
     libsForQt5.qtscript
   ];
 
@@ -164,8 +148,7 @@ stdenv.mkDerivation {
       It supports PIC, AVR, Arduino and other MCUs and MPUs.
     '';
     homepage = "https://simulide.com/";
-    license =
-      if lib.versionAtLeast versionNum "1.1.0" then lib.licenses.agpl3Only else lib.licenses.gpl3Only;
+    license = if versionNum == "0.4.15" then lib.licenses.gpl3Only else lib.licenses.agpl3Only;
     mainProgram = "simulide";
     maintainers = with lib.maintainers; [
       carloscraveiro
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index d5a42f708b0a..b17aae7926c5 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2294,6 +2294,7 @@ mapAliases {
   simpleDBus = warnAlias "'simpleDBus' has been renamed to 'simpledbus'" simpledbus; # Added 2026-02-12
   simplesamlphp = throw "'simplesamlphp' was removed because it was unmaintained in nixpkgs"; # Added 2025-10-17
   simpleTpmPk11 = warnAlias "'simpleTpmPk11' has been renamed to 'simple-tpm-pk11'" simple-tpm-pk11; # Added 2026-02-12
+  simulide_1_0_0 = throw "'simulide_1_0_0' has been removed, consider using 'simulide_1_1_0' instead"; # Added 2026-09-05
   simulide_1_2_0 = throw "'simulide_1_2_0' has been scrapped by upstream and is superseded by simulide_2_0_0, which contains breaking changes"; # Added 2026-09-05
   sioclient = throw "'sioclient' has been removed as it is no longer used by freedv, and doesn't build with newer asio"; # Added 2025-12-03
   siproxd = throw "'siproxd' has been removed as it was unmaintained and incompatible with newer libosip versions"; # Added 2025-05-18
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b710c2047018..0f762ffd11e3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10254,7 +10254,6 @@ with pkgs;
   ### SCIENCE / ELECTRONICS
 
   simulide_0_4_15 = callPackage ../by-name/si/simulide/package.nix { versionNum = "0.4.15"; };
-  simulide_1_0_0 = callPackage ../by-name/si/simulide/package.nix { versionNum = "1.0.0"; };
   simulide_1_1_0 = callPackage ../by-name/si/simulide/package.nix { versionNum = "1.1.0"; };
   simulide_2_0_0 = callPackage ../by-name/si/simulide/package.nix { versionNum = "2.0.0"; };
 
