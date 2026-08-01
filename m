From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] kdePackages: Gear 26.04.3 -> 26.08
Date: Sat, 01 Aug 2026 21:02:20 +0000
Message-ID: <548209.patch.e9a0975a5164@nixpkgs.nixlore.dev>
In-Reply-To: <548209@nixpkgs.nixlore.dev>
References: <548209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548209/commits/e9a0975a5164c050087bbce1ae394def387246c5
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/gear/akonadi-calendar/default.nix    |    7 +
 pkgs/kde/gear/akonadi/default.nix             |    3 +
 pkgs/kde/gear/default.nix                     |    3 +-
 pkgs/kde/gear/kdenlive/default.nix            |    1 +
 pkgs/kde/gear/kdenlive/dependency-paths.patch |   13 +-
 pkgs/kde/gear/kdenlive/no-qmllint.patch       |   13 +
 pkgs/kde/gear/kdominate/default.nix           |    4 +
 pkgs/kde/gear/keepsecret/default.nix          |   16 +
 pkgs/kde/gear/kleopatra/default.nix           |    6 +-
 pkgs/kde/gear/konsole/default.nix             |    5 +-
 pkgs/kde/gear/minuet/default.nix              |    3 +
 pkgs/kde/generated/sources/gear.json          | 1515 +++++++++--------
 pkgs/kde/misc/alpaka/default.nix              |    6 +-
 13 files changed, 828 insertions(+), 767 deletions(-)
 create mode 100644 pkgs/kde/gear/kdenlive/no-qmllint.patch
 create mode 100644 pkgs/kde/gear/kdominate/default.nix
 create mode 100644 pkgs/kde/gear/keepsecret/default.nix

diff --git a/pkgs/kde/gear/akonadi-calendar/default.nix b/pkgs/kde/gear/akonadi-calendar/default.nix
index 10ef8e6ed05e..736352aec43c 100644
--- a/pkgs/kde/gear/akonadi-calendar/default.nix
+++ b/pkgs/kde/gear/akonadi-calendar/default.nix
@@ -1,5 +1,12 @@
 { mkKdeDerivation }:
 mkKdeDerivation {
   pname = "akonadi-calendar";
+
+  extraCmakeFlags = [
+    # FIXME: depends on kcoreaddons typesystem info, we need
+    # a Shiboken wrapper to propagate this properly.
+    "-DBUILD_PYTHON_BINDINGS=OFF"
+  ];
+
   meta.mainProgram = "kalendarac";
 }
diff --git a/pkgs/kde/gear/akonadi/default.nix b/pkgs/kde/gear/akonadi/default.nix
index 1b84ee1212f0..717a63754f9d 100644
--- a/pkgs/kde/gear/akonadi/default.nix
+++ b/pkgs/kde/gear/akonadi/default.nix
@@ -28,6 +28,9 @@ mkKdeDerivation {
 
   extraCmakeFlags = [
     "-DDATABASE_BACKEND=${lib.toUpper backend}"
+    # FIXME: depends on kcoreaddons typesystem info, we need
+    # a Shiboken wrapper to propagate this properly.
+    "-DBUILD_PYTHON_BINDINGS=OFF"
   ]
   ++ lib.optionals (backend == "mysql") [
     "-DMYSQLD_SCRIPTS_PATH=${lib.getBin mariadb}/bin"
diff --git a/pkgs/kde/gear/default.nix b/pkgs/kde/gear/default.nix
index 9299ba2eb66e..e41fcc5285d8 100644
--- a/pkgs/kde/gear/default.nix
+++ b/pkgs/kde/gear/default.nix
@@ -97,7 +97,9 @@
   kdf = callPackage ./kdf { };
   kdialog = callPackage ./kdialog { };
   kdiamond = callPackage ./kdiamond { };
+  kdominate = callPackage ./kdominate { };
   keditbookmarks = callPackage ./keditbookmarks { };
+  keepsecret = callPackage ./keepsecret { };
   keysmith = callPackage ./keysmith { };
   kfind = callPackage ./kfind { };
   kfourinline = callPackage ./kfourinline { };
@@ -136,7 +138,6 @@
   kmail-account-wizard = callPackage ./kmail-account-wizard { };
   kmailtransport = callPackage ./kmailtransport { };
   kmbox = callPackage ./kmbox { };
-  kmime = callPackage ./kmime { };
   kmines = callPackage ./kmines { };
   kmix = callPackage ./kmix { };
   kmousetool = callPackage ./kmousetool { };
diff --git a/pkgs/kde/gear/kdenlive/default.nix b/pkgs/kde/gear/kdenlive/default.nix
index a03f01faa451..b513ac97bd14 100644
--- a/pkgs/kde/gear/kdenlive/default.nix
+++ b/pkgs/kde/gear/kdenlive/default.nix
@@ -26,6 +26,7 @@ mkKdeDerivation {
       inherit mlt glaxnimate;
       ffmpeg = ffmpeg-full;
     })
+    ./no-qmllint.patch
   ];
 
   extraCmakeFlags = [
diff --git a/pkgs/kde/gear/kdenlive/dependency-paths.patch b/pkgs/kde/gear/kdenlive/dependency-paths.patch
index acc9d1e33199..0cb405b40618 100644
--- a/pkgs/kde/gear/kdenlive/dependency-paths.patch
+++ b/pkgs/kde/gear/kdenlive/dependency-paths.patch
@@ -1,8 +1,8 @@
 diff --git a/src/kdenlivesettings.kcfg b/src/kdenlivesettings.kcfg
-index d92555f0b5..a7b32b5183 100644
+index 3fe5731383..f609ce745f 100644
 --- a/src/kdenlivesettings.kcfg
 +++ b/src/kdenlivesettings.kcfg
-@@ -628,7 +628,7 @@
+@@ -668,7 +668,7 @@
    <group name="env">
      <entry name="mltpath" type="Path">
        <label>Mlt framework install path.</label>
@@ -11,7 +11,7 @@ index d92555f0b5..a7b32b5183 100644
      </entry>
  
      <entry name="kdenliverendererpath" type="Path">
-@@ -638,22 +638,22 @@
+@@ -678,12 +678,12 @@
  
      <entry name="meltpath" type="Path">
        <label>Mlt melt renderer install path.</label>
@@ -25,6 +25,9 @@ index d92555f0b5..a7b32b5183 100644
 +      <default>@ffmpeg@/bin/ffmpeg</default>
      </entry>
  
+     <entry name="safeFFmpegParams" type="StringList">
+@@ -694,12 +694,12 @@
+ 
      <entry name="ffplaypath" type="Path">
        <label>FFplay / avplay binary path.</label>
 -      <default></default>
@@ -38,7 +41,7 @@ index d92555f0b5..a7b32b5183 100644
      </entry>
  
      <entry name="processingthreads" type="Int">
-@@ -758,7 +758,7 @@
+@@ -804,7 +804,7 @@
  
      <entry name="glaxnimatePath" type="String">
        <label>Path to the Glaxnimate application.</label>
@@ -46,4 +49,4 @@ index d92555f0b5..a7b32b5183 100644
 +      <default>@glaxnimate@/bin/glaxnimate</default>
      </entry>
  
-     <entry name="nice_tasks" type="Bool">
+     <entry name="defaultvideoapp" type="String">
diff --git a/pkgs/kde/gear/kdenlive/no-qmllint.patch b/pkgs/kde/gear/kdenlive/no-qmllint.patch
new file mode 100644
index 000000000000..bee6b2449bfb
--- /dev/null
+++ b/pkgs/kde/gear/kdenlive/no-qmllint.patch
@@ -0,0 +1,13 @@
+diff --git a/src/CMakeLists.txt b/src/CMakeLists.txt
+index 0b01d9a44e..8efe4e3eb6 100644
+--- a/src/CMakeLists.txt
++++ b/src/CMakeLists.txt
+@@ -365,8 +365,6 @@ if (BUILD_QCH)
+     )
+ endif()
+ 
+-add_dependencies(kdenlive all_qmllint)
+-
+ ecm_finalize_qml_module(kdenliveLib
+     DESTINATION ${KDE_INSTALL_QMLDIR})
+ 
diff --git a/pkgs/kde/gear/kdominate/default.nix b/pkgs/kde/gear/kdominate/default.nix
new file mode 100644
index 000000000000..ca915bd5688c
--- /dev/null
+++ b/pkgs/kde/gear/kdominate/default.nix
@@ -0,0 +1,4 @@
+{ mkKdeDerivation }:
+mkKdeDerivation {
+  pname = "kdominate";
+}
diff --git a/pkgs/kde/gear/keepsecret/default.nix b/pkgs/kde/gear/keepsecret/default.nix
new file mode 100644
index 000000000000..6a0a6cc6ef00
--- /dev/null
+++ b/pkgs/kde/gear/keepsecret/default.nix
@@ -0,0 +1,16 @@
+{
+  mkKdeDerivation,
+  pkg-config,
+  libsecret,
+}:
+mkKdeDerivation {
+  pname = "keepsecret";
+
+  extraNativeBuildInputs = [
+    pkg-config
+  ];
+
+  extraBuildInputs = [
+    libsecret
+  ];
+}
diff --git a/pkgs/kde/gear/kleopatra/default.nix b/pkgs/kde/gear/kleopatra/default.nix
index 560ab8fb71fc..da0113fb5b71 100644
--- a/pkgs/kde/gear/kleopatra/default.nix
+++ b/pkgs/kde/gear/kleopatra/default.nix
@@ -2,10 +2,14 @@
   mkKdeDerivation,
   shared-mime-info,
   akonadi-mime,
+  kdsingleapplication,
 }:
 mkKdeDerivation {
   pname = "kleopatra";
 
   extraNativeBuildInputs = [ shared-mime-info ];
-  extraBuildInputs = [ akonadi-mime ];
+  extraBuildInputs = [
+    akonadi-mime
+    kdsingleapplication
+  ];
 }
diff --git a/pkgs/kde/gear/konsole/default.nix b/pkgs/kde/gear/konsole/default.nix
index 0e95e6a045a8..42aa2a042ea1 100644
--- a/pkgs/kde/gear/konsole/default.nix
+++ b/pkgs/kde/gear/konsole/default.nix
@@ -1,14 +1,15 @@
 {
   mkKdeDerivation,
-  qt5compat,
   qtmultimedia,
+  libssh,
 }:
 mkKdeDerivation {
   pname = "konsole";
 
   extraBuildInputs = [
-    qt5compat
     qtmultimedia
+
+    libssh
   ];
 
   meta.mainProgram = "konsole";
diff --git a/pkgs/kde/gear/minuet/default.nix b/pkgs/kde/gear/minuet/default.nix
index e707d64452b4..4c5537ed252c 100644
--- a/pkgs/kde/gear/minuet/default.nix
+++ b/pkgs/kde/gear/minuet/default.nix
@@ -4,6 +4,7 @@
   qtdeclarative,
   qtsvg,
   kirigami,
+  aubio,
   fluidsynth,
 }:
 mkKdeDerivation {
@@ -14,6 +15,8 @@ mkKdeDerivation {
     qtdeclarative
     qtsvg
     kirigami
+
+    aubio
     fluidsynth
   ];
   meta.mainProgram = "minuet";
diff --git a/pkgs/kde/generated/sources/gear.json b/pkgs/kde/generated/sources/gear.json
index fbb94a527a98..fdf853c37bcd 100644
--- a/pkgs/kde/generated/sources/gear.json
+++ b/pkgs/kde/generated/sources/gear.json
@@ -1,1257 +1,1262 @@
 {
   "accessibility-inspector": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/accessibility-inspector-26.04.3.tar.xz",
-    "hash": "sha256-wl3shPwpoESc4HEI7W4mQzQrMizXE7BlbTrBgbR8x38="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/accessibility-inspector-26.08.0.tar.xz",
+    "hash": "sha256-isfYmqAO6GhV2ahLdUZpPclFuay+iUL5CBCQ9MibX2E="
   },
   "akonadi": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/akonadi-26.04.3.tar.xz",
-    "hash": "sha256-GWwcJ8Ei0MpOwyDInvg1/sPsc9BCYXp28GflxknP6CQ="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/akonadi-26.08.0.tar.xz",
+    "hash": "sha256-RB7LgYrTnB++yV8peeVEfCQZbXKtdKfQgzGg6HTzARQ="
   },
   "akonadi-calendar": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/akonadi-calendar-26.04.3.tar.xz",
-    "hash": "sha256-l2m7d2APQijNPSp0tO1Ia7yCDjbY7bOyA9+a/UgFx3k="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/akonadi-calendar-26.08.0.tar.xz",
+    "hash": "sha256-bCwh05MsTEkF7Nb7CyGyZbqdxF/TXlOOJ5XzsJquLF8="
   },
   "akonadi-calendar-tools": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/akonadi-calendar-tools-26.04.3.tar.xz",
-    "hash": "sha256-/2m7TEtdZ4Qj/NsLrxbBFJ2vK4A8LEVl0JmcF2VIkns="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/akonadi-calendar-tools-26.08.0.tar.xz",
+    "hash": "sha256-L10lGe47t14XbIUIcASi4fuZO2RFGK+88/6RqTuH1vc="
   },
   "akonadi-contacts": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/akonadi-contacts-26.04.3.tar.xz",
-    "hash": "sha256-izGrIfEYsg/OKCaQTj8V4wCAppFDUZpUQoVgbPAxvN4="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/akonadi-contacts-26.08.0.tar.xz",
+    "hash": "sha256-CgUBOyUrd/R8FroYeObUpfBdzAqCy5jXAk8witi1o0k="
   },
   "akonadi-import-wizard": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/akonadi-import-wizard-26.04.3.tar.xz",
-    "hash": "sha256-g09tywscBuJtgS+k81w5nXhH2Kp650v7pgZPyN0GyRs="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/akonadi-import-wizard-26.08.0.tar.xz",
+    "hash": "sha256-INOJGLR+jdx44I+uEeX8cJWcVeyAyvRMggTTS5Q/7R8="
   },
   "akonadi-mime": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/akonadi-mime-26.04.3.tar.xz",
-    "hash": "sha256-e617/AdnJjW6Dq1qtm8DHys6gAvgIdWwwGmZfNyD9Ys="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/akonadi-mime-26.08.0.tar.xz",
+    "hash": "sha256-kcjfTe+WMbEZ1fy90NmMtwisKxjO7aovQoaPL9iyYXw="
   },
   "akonadi-search": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/akonadi-search-26.04.3.tar.xz",
-    "hash": "sha256-hriiOB9kHpap3mHKEGBe/7C+c18TQvTCIF6vYL9HzA4="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/akonadi-search-26.08.0.tar.xz",
+    "hash": "sha256-IsrWPRZEnySWN07fhmo4vWIYcAbQg1480d8OYzPk1ho="
   },
   "akonadiconsole": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/akonadiconsole-26.04.3.tar.xz",
-    "hash": "sha256-0nCSqHr02i1eOhXrWnNJcIFDj2VFwthsLy1/8ttTZOU="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/akonadiconsole-26.08.0.tar.xz",
+    "hash": "sha256-uPNS/miMyp3VcSI49EqPxXh4cJvygK3uSrOKP53h9U0="
   },
   "akregator": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/akregator-26.04.3.tar.xz",
-    "hash": "sha256-xZ19aJnjSxqcWAic0TmDinviLjWP8DZTLIcAhxwYKRA="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/akregator-26.08.0.tar.xz",
+    "hash": "sha256-xbLfgmOumneD5aHbdn9x3WluNseOsHn1fejBzSGQoho="
   },
   "alligator": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/alligator-26.04.3.tar.xz",
-    "hash": "sha256-Ica6xnKQPEjJeMHxOq5a/Fj4RfdtVLjSwLrmbos/yqM="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/alligator-26.08.0.tar.xz",
+    "hash": "sha256-1n8yw4eXLpRA9Zr+wORZbvaOiLRCa/HyCQnh4rbMfzU="
   },
   "analitza": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/analitza-26.04.3.tar.xz",
-    "hash": "sha256-YVt8JEpbruC+UhTFO4zjfQpU5ppv1rhDjDDX/aRbB0Y="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/analitza-26.08.0.tar.xz",
+    "hash": "sha256-eOKWOLcdl4lAV3PLbYYTve8PmJq7b28+73Zi66rQHX8="
   },
   "angelfish": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/angelfish-26.04.3.tar.xz",
-    "hash": "sha256-EoPqXdp3FSZ7j2btC+ohT2nbgMvgEKyJuHliNR9S8Jk="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/angelfish-26.08.0.tar.xz",
+    "hash": "sha256-8/5TLmzAJzyd/dk5iQnFDMrvgYfLMdXzVEpQTb8mUFs="
   },
   "arianna": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/arianna-26.04.3.tar.xz",
-    "hash": "sha256-rTT7yQ/8XjZ2x9MW9AIJXO43OdLjgphd09oVjMCiOY4="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/arianna-26.08.0.tar.xz",
+    "hash": "sha256-w5sJeFsPXsiCRR4UAQ4JB45Xl0g/1Sk8Lf0llXOsX5U="
   },
   "ark": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/ark-26.04.3.tar.xz",
-    "hash": "sha256-gBj+xpZoqsNeWrfOTlHOBN5qt/VqOZYyKwFvQcMdWgE="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/ark-26.08.0.tar.xz",
+    "hash": "sha256-1GJ3kdF9F/DERy+LxGR3jXtVJq3sqbuidWXnf/i0Tbc="
   },
   "artikulate": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/artikulate-26.04.3.tar.xz",
-    "hash": "sha256-IRaLDhbHzor3g/wo37MCSy4aEpXY1DbP1oTFchcQNdI="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/artikulate-26.08.0.tar.xz",
+    "hash": "sha256-bE/LYIQ5Aa3ovEln8zV4DzrK6NankRFla6cxEno9VUY="
   },
   "audex": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/audex-26.04.3.tar.xz",
-    "hash": "sha256-yO3OPc76X7iw1LZoxe4gk1Iakjf9Y7qEy0JagQMTkzs="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/audex-26.08.0.tar.xz",
+    "hash": "sha256-FOveKBk4WwZ2lFZ5xKgYMMazpQPOzH4Yf2QGEC1moWs="
   },
   "audiocd-kio": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/audiocd-kio-26.04.3.tar.xz",
-    "hash": "sha256-uopvJzEcoU+NHhwhNfqSXhB1xDxkY+ovZBsa895nBDA="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/audiocd-kio-26.08.0.tar.xz",
+    "hash": "sha256-Cojw7O3W0200si8fZodWrVh1llIBD04itsHzhZno01Y="
   },
   "audiotube": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/audiotube-26.04.3.tar.xz",
-    "hash": "sha256-BLm2Qetv3NB8dymcHwxMSAOjYBTlzKjzJuKOOlox5Dw="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/audiotube-26.08.0.tar.xz",
+    "hash": "sha256-vmQe/O3WJD2yBePG/j4pcrkJh0pmtiiUwH/1IqzKAn0="
   },
   "baloo-widgets": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/baloo-widgets-26.04.3.tar.xz",
-    "hash": "sha256-+lKI0hbT7Z7QkmOF28CyZrYDF6YMIxptzK/0vNgQ2fw="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/baloo-widgets-26.08.0.tar.xz",
+    "hash": "sha256-SsAJ46WLwkxYcQqlPZeIdh9/piMPIMWBZ0S8F+bUXZo="
   },
   "blinken": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/blinken-26.04.3.tar.xz",
-    "hash": "sha256-RT/AdcwBrqyYDs3zBkh0ppw1fUbGBFe8QvuXmpVnoLo="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/blinken-26.08.0.tar.xz",
+    "hash": "sha256-3AgnaVBJR5AYBvszY1tTYJn0x0bMA2TimhnIA3MqzR0="
   },
   "bomber": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/bomber-26.04.3.tar.xz",
-    "hash": "sha256-GpHLCOi6rECe51hEMM7C3inhbT47pFAi74j8Ia8OBos="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/bomber-26.08.0.tar.xz",
+    "hash": "sha256-W62yH/jLMJKehE6978FRpyreqD07hcCTEQ0NH6MZsVo="
   },
   "bovo": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/bovo-26.04.3.tar.xz",
-    "hash": "sha256-uzjy+cPDaU07mGn10dl+2isWITdPWoXOKzCkrvpTVJ0="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/bovo-26.08.0.tar.xz",
+    "hash": "sha256-CuLp/nWzqfR5hJiBXuGxb83u8ohL+mt1zNQQlm7xLdU="
   },
   "calendarsupport": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/calendarsupport-26.04.3.tar.xz",
-    "hash": "sha256-yw/mUxpIEczDaODD8dWRGPRSS8BRl2cHGIxVvOoMZDs="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/calendarsupport-26.08.0.tar.xz",
+    "hash": "sha256-jmhDvMmWXMBljbRngNLxSGyEqmQwih4M7+gw2dhS9X0="
   },
   "calindori": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/calindori-26.04.3.tar.xz",
-    "hash": "sha256-dnZHj6pnk+i9N8x/YyNJX8dAuIfDOx6qlfkix4YpzHk="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/calindori-26.08.0.tar.xz",
+    "hash": "sha256-XrrjurGrW5Upa2ZKCLIbunJif77Q0M3T7fuoP/Iz9kU="
   },
   "calligra": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/calligra-26.04.3.tar.xz",
-    "hash": "sha256-TH//mvkNelotPFaDsf3JNsYnRZzS8s20/Dg3gixSs0U="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/calligra-26.08.0.tar.xz",
+    "hash": "sha256-69LcwQVBKU/FOLz2Z6vLGfoEVeOlB+1p/IpvzTrf+Ec="
   },
   "cantor": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/cantor-26.04.3.tar.xz",
-    "hash": "sha256-8OlzRBAHC27LVN/gQoYkBbTvAdZVM8C+A4bRO5/fclA="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/cantor-26.08.0.tar.xz",
+    "hash": "sha256-Z8PogimQYfULp5N/gAZ1Z73eqUEycWMxT4d1YQdJZiA="
   },
   "colord-kde": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/colord-kde-26.04.3.tar.xz",
-    "hash": "sha256-94iycCt1makIpi3Icb/JwVDUCUMwer3ePna0oKhsLyQ="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/colord-kde-26.08.0.tar.xz",
+    "hash": "sha256-p4kMZxvoS+zwYEO9cSiDZOJxj+CdgDzEnHrXEQN/lsc="
   },
   "dolphin": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/dolphin-26.04.3.tar.xz",
-    "hash": "sha256-0YV5WH+EHKWlccNhS9oL7tblO/Xe1NRWAJ4YfLudC0Q="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/dolphin-26.08.0.tar.xz",
+    "hash": "sha256-p+TsCcJcuXHQmIdcjT2x8K3tadmV/V7Ddp4YVI6yrX4="
   },
   "dolphin-plugins": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/dolphin-plugins-26.04.3.tar.xz",
-    "hash": "sha256-Nf6egixqYWCOoZTsm5SbScRLKzt3qHdFSEejBdeWMlI="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/dolphin-plugins-26.08.0.tar.xz",
+    "hash": "sha256-COkYqR6kONDTD2rMUWdFHlcZncS1t76sUYBcnEkE9wM="
   },
   "dragon": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/dragon-26.04.3.tar.xz",
-    "hash": "sha256-Jj//WcfvWM/oh7+ufJU64iP84Uvk+FVlZbQ63HAmeZ4="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/dragon-26.08.0.tar.xz",
+    "hash": "sha256-UxxgjM+dqWLRCiZkspNxDhy2zKWOrBWCA17eTXVEIic="
   },
   "elisa": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/elisa-26.04.3.tar.xz",
-    "hash": "sha256-Nh5PW/43PzQOGOgP41uNfBtsj2WXC4Z6LifoEQPOJdU="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/elisa-26.08.0.tar.xz",
+    "hash": "sha256-CAh2b9otESdMypQ7/tI0fYnnqFIl4GBrtyTrbVDwpDQ="
   },
   "eventviews": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/eventviews-26.04.3.tar.xz",
-    "hash": "sha256-hPw5AfMg9DW7/3yUhZ7rhPBWg50a7qxcY5CnXcxiTS8="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/eventviews-26.08.0.tar.xz",
+    "hash": "sha256-qk2Mi5aPgE3JTI6jzMs3l0WxtJaz+reEkROlUZtHJHc="
   },
   "falkon": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/falkon-26.04.3.tar.xz",
-    "hash": "sha256-3JJIVMqozOqleN6gg+RGMOxIzz0LT2OL18kse67KuQ8="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/falkon-26.08.0.tar.xz",
+    "hash": "sha256-Ci0Vm09RLIhVerhVb1UMe1SSQ3FU5nKb/uEpB9F48MM="
   },
   "ffmpegthumbs": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/ffmpegthumbs-26.04.3.tar.xz",
-    "hash": "sha256-ptehKlfyQRN4kgNBPUCkNVzkwK/1FjhOzSxUjOQvOJs="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/ffmpegthumbs-26.08.0.tar.xz",
+    "hash": "sha256-7E0eclXo7SO0+5E9J2oCs8QcXg1+YkNpR/B0pk7qdjg="
   },
   "filelight": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/filelight-26.04.3.tar.xz",
-    "hash": "sha256-s/spRyU1Zr2kKhXBEczx3wz/cAPpDCms+gX1Csm8A/Y="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/filelight-26.08.0.tar.xz",
+    "hash": "sha256-ApqyjNxmFdLlB0EzTR/SnOsRkYQBnQ1Wbc6C9l+NE18="
   },
   "francis": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/francis-26.04.3.tar.xz",
-    "hash": "sha256-Ifgsk6jMto07t3gamnYHVV//njrkdlHrsKCL9JKpH2k="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/francis-26.08.0.tar.xz",
+    "hash": "sha256-Nr1uEWY4nazvkNlSaXrcnGscgeBL8GhcqH7ZOJlACvE="
   },
   "ghostwriter": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/ghostwriter-26.04.3.tar.xz",
-    "hash": "sha256-yUiSPZDIqz1cIqQmpKAu//Zjrq7sg2v1mp3Pmj44p78="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/ghostwriter-26.08.0.tar.xz",
+    "hash": "sha256-VUW+pHb9+SOnifRp60rMJ7fDayGvUCYJoBUYdNzuZ+8="
   },
   "granatier": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/granatier-26.04.3.tar.xz",
-    "hash": "sha256-1hRTGI1rvrY2xpmwpaW/OyjbxMXf15nia9/ltxAPVU0="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/granatier-26.08.0.tar.xz",
+    "hash": "sha256-gJz0+pR5+wxDVbxxFZBRIeFFlgXnRKhj/epCFZHE5sc="
   },
   "grantlee-editor": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/grantlee-editor-26.04.3.tar.xz",
-    "hash": "sha256-Hh87CGxHAfcO9tcz7FdetNs4bBUlgqVOfm+zrrQa66Q="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/grantlee-editor-26.08.0.tar.xz",
+    "hash": "sha256-ov7Mb8+oJYult3/6aYG09to47BZ3CYUR26QG/hEKUms="
   },
   "grantleetheme": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/grantleetheme-26.04.3.tar.xz",
-    "hash": "sha256-KPkzO4pzJ8ZcUTr72dmkEbeZ/1iDtMmqr8IqznnZRwI="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/grantleetheme-26.08.0.tar.xz",
+    "hash": "sha256-U9W8j7HiGQd/+eKIp5LQ2d4LP1TPIP3Qu3XmHgt5tXA="
   },
   "gwenview": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/gwenview-26.04.3.tar.xz",
-    "hash": "sha256-2r1I4XLPePS0LedCPeVu1HTSQauwgLTStjLF1NTo268="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/gwenview-26.08.0.tar.xz",
+    "hash": "sha256-9zgeDOFsZygKN007AnmffKztHhx2QBNpRduadfEty88="
   },
   "incidenceeditor": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/incidenceeditor-26.04.3.tar.xz",
-    "hash": "sha256-oUNCu8RTEVOALXTTQF30WfRhFVRXH1WYJIEeUrKIbTY="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/incidenceeditor-26.08.0.tar.xz",
+    "hash": "sha256-efF5Bq+fgyikCqtcxP6khqBx3YZ/ZCvXGh7kSTsubvE="
   },
   "isoimagewriter": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/isoimagewriter-26.04.3.tar.xz",
-    "hash": "sha256-xPiQRaDScgd7L9FgFhlUGeWMciivfUdnhCj9fxLB7jg="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/isoimagewriter-26.08.0.tar.xz",
+    "hash": "sha256-VI7ckutElqIuAlLU3OCdct4775uhaFzTx6m6FRDVb0Q="
   },
   "itinerary": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/itinerary-26.04.3.tar.xz",
-    "hash": "sha256-mtWpIozqUELik+Aai7YfZD6l7+bqTf3386Yr9PWwcpM="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/itinerary-26.08.0.tar.xz",
+    "hash": "sha256-Id9lAfbrcj6wUi5zqRk0aEenFDg6VfJB1bxvKlBhiS4="
   },
   "juk": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/juk-26.04.3.tar.xz",
-    "hash": "sha256-k5Y+x1EdhUR39UvM+mzFhMxpNbl3pJiFHPq2aUbouBM="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/juk-26.08.0.tar.xz",
+    "hash": "sha256-H9XUUWyJixMkweXkJZq9CZ4j5arkwyQXsmoJRAG1FqM="
   },
   "k3b": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/k3b-26.04.3.tar.xz",
-    "hash": "sha256-1cruzKG2KnLWzZwJUmKUscXN5KJbuxR9p3Iaj8zyMX4="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/k3b-26.08.0.tar.xz",
+    "hash": "sha256-ZGcOA46EjwJ1/uMAZS2PVwGchCc7/wdrqGroGWybzDM="
   },
   "kaccounts-integration": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kaccounts-integration-26.04.3.tar.xz",
-    "hash": "sha256-79+fFPf6kXhj7/1HsMfr0LSWh+kgUEn/jLhoQF8WM0w="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kaccounts-integration-26.08.0.tar.xz",
+    "hash": "sha256-hEtJQV6LzIjgLHz4WwWIZpCdnl1zEx7+EK0j7sHXGig="
   },
   "kaccounts-providers": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kaccounts-providers-26.04.3.tar.xz",
-    "hash": "sha256-ezZOdaViBSky2LLo+uy3zYcWo15xd+QJ424+Yx4fZ3U="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kaccounts-providers-26.08.0.tar.xz",
+    "hash": "sha256-HiSlFnSdGQVkTG03IC/5vojziDpM/BkF3vrpXzJYLBo="
   },
   "kaddressbook": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kaddressbook-26.04.3.tar.xz",
-    "hash": "sha256-MA4xMgXW64Osm6E0+dMzdB6W7RUYNCzWPQagI07T2dw="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kaddressbook-26.08.0.tar.xz",
+    "hash": "sha256-QCJjYB/dWTwsDtTpbv7Pe0oSOPSRKnF/a/ivlpVWd9Y="
   },
   "kajongg": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kajongg-26.04.3.tar.xz",
-    "hash": "sha256-7RbN3MIsHTZqbcUGdO5ycdaK+ZlaKeltDVWf/FutHsI="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kajongg-26.08.0.tar.xz",
+    "hash": "sha256-lyxdtWZAIAzvSeRG/suF4w7g7R5ioF9v7kf0zRoPGW8="
   },
   "kalarm": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kalarm-26.04.3.tar.xz",
-    "hash": "sha256-a76SrA6ajqQ6RshQ4zRLc13uYKhvX7jMZmoQsPEjxIA="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kalarm-26.08.0.tar.xz",
+    "hash": "sha256-yNQpRShLnWdH1AuTgp4V/jW0B1CdhYBHelK//tzmbyg="
   },
   "kalgebra": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kalgebra-26.04.3.tar.xz",
-    "hash": "sha256-UZAbRAf7XWx65D307yJLBnIzmn04NKe8Rw/rLxabs7Y="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kalgebra-26.08.0.tar.xz",
+    "hash": "sha256-Jg2bk6WuemzdtCh4mU/ye92spfKLeh/LCWotrLoGb7o="
   },
   "kalk": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kalk-26.04.3.tar.xz",
-    "hash": "sha256-9WND+/nBmEg9pGN15/F/QLj5KCoC+YExxSrUZq3PWpI="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kalk-26.08.0.tar.xz",
+    "hash": "sha256-CVLA2Rj6liAV+4wPl3e+ubhdjrCioDUXl6GcGngVqIs="
   },
   "kalm": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kalm-26.04.3.tar.xz",
-    "hash": "sha256-6RqwjmvKsFYtTe+m25+710c2Bpk4L17BK5NuOQPyPVQ="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kalm-26.08.0.tar.xz",
+    "hash": "sha256-m4w/krAuRiJOaaRh7v2srNEjjlzxzDuojpwt/NUNFfA="
   },
   "kalzium": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kalzium-26.04.3.tar.xz",
-    "hash": "sha256-15EUpC/DWClivshawth3IXcIqUkdUfcxsWbDbIftGiM="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kalzium-26.08.0.tar.xz",
+    "hash": "sha256-xwXgFVXEWsyeP2JMaQ0s+9r/xaCW05h3ksP/3Q4dZK8="
   },
   "kamera": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kamera-26.04.3.tar.xz",
-    "hash": "sha256-a2lTgri/J97qGQxIspxj/+rkFvhNoBTeEFzI+Gt6euY="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kamera-26.08.0.tar.xz",
+    "hash": "sha256-88x/f8gZ1xa8KlPPT9nXEXHPo/m/pQ5F2OamA4hYeZQ="
   },
   "kamoso": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kamoso-26.04.3.tar.xz",
-    "hash": "sha256-EcNhkjdk5dM9tSTiBLRbg9GoTSI7z2BcK9nItlPpy2Y="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kamoso-26.08.0.tar.xz",
+    "hash": "sha256-YMoTjJI3V+jgrJ3pV+5FxYE2I9h9kRfKBiBkfLc98Nc="
   },
   "kanagram": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kanagram-26.04.3.tar.xz",
-    "hash": "sha256-7wjqPtJAwqFj4rKr8aGfz72gecjwAPndHhT6tEhR/Q0="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kanagram-26.08.0.tar.xz",
+    "hash": "sha256-zPm2ahnl63XYdyAhD3aXab78Yl4oDv5IBddREbzA9Lo="
   },
   "kapman": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kapman-26.04.3.tar.xz",
-    "hash": "sha256-GAOtTPY+EDs2lwRwpml0FAw6f25gyP0d5PR9kwAEo28="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kapman-26.08.0.tar.xz",
+    "hash": "sha256-XYgC9TjaLW02Bmlvg57jKw8avH2j3ZRDVfkX/ZUfClE="
   },
   "kapptemplate": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kapptemplate-26.04.3.tar.xz",
-    "hash": "sha256-6Rel436Me5KDrzD80BdDOglm2dQjbkAh+Bes0nI6VCY="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kapptemplate-26.08.0.tar.xz",
+    "hash": "sha256-Xa/rXvfjtDdAOzb28tkDV+aZTWyD9UG/kK9oLQkewBw="
   },
   "kasts": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kasts-26.04.3.tar.xz",
-    "hash": "sha256-CG5hodBblKUOJ7VBKwGzXIkVjCf/hgH51Z6UxS6TGl4="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kasts-26.08.0.tar.xz",
+    "hash": "sha256-C//HJ9y2FSH9qcRzTATWCtKHR9oY3mJ9I+R+ragMR8g="
   },
   "kate": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kate-26.04.3.tar.xz",
-    "hash": "sha256-y5VCbLoXD5lHYeUJ40LVI+U6YqgKJSJIs478voq/9iM="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kate-26.08.0.tar.xz",
+    "hash": "sha256-q+bOuBFV6qTARvv/Id6u0qHNOwMfcyrPuVqig+aND1I="
   },
   "katomic": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/katomic-26.04.3.tar.xz",
-    "hash": "sha256-k2Jlp17sf4bGYeJ7ADUz2ohOd/You903aW0LmnbzqMs="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/katomic-26.08.0.tar.xz",
+    "hash": "sha256-JDhLSwSuzIgrqV34sZAxWaH1HLpuwhSvOBuNWeRxKFU="
   },
   "kbackup": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kbackup-26.04.3.tar.xz",
-    "hash": "sha256-ldQxOTgonlIKlLfvVMeOXVudGg/7YXrlu4YwAmfpoHU="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kbackup-26.08.0.tar.xz",
+    "hash": "sha256-pYJUzqAkGDoA24nbiTeHaiZ7r21iM8Uv9k1pcSFFeds="
   },
   "kblackbox": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kblackbox-26.04.3.tar.xz",
-    "hash": "sha256-OtYZnJdxdmK0Km2CqKjzMlQ3IZ4Gr/9DKluhYiExYK4="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kblackbox-26.08.0.tar.xz",
+    "hash": "sha256-NW4Z6pTQlc3jX0HM18XzMLdREN/CZMHBuQ4Mi62h7Is="
   },
   "kblocks": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kblocks-26.04.3.tar.xz",
-    "hash": "sha256-Uep+IsAGkEYHw0EW1xB+d631m3Z/K+f/QHP7xxfD5Wg="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kblocks-26.08.0.tar.xz",
+    "hash": "sha256-5frp6/PIAP3FE0+DqWZ5CZGXcq9xVW2wHQ/cRuCXrHg="
   },
   "kbounce": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kbounce-26.04.3.tar.xz",
-    "hash": "sha256-lnDl0Tm1JkPt9rAp4UeOOnAFIDhmOQoMtDhcZ5N+SNE="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kbounce-26.08.0.tar.xz",
+    "hash": "sha256-HZlcTWQ8dKha16CWuIPTbYoZrgd6AtFgoEDaznZEtGI="
   },
   "kbreakout": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kbreakout-26.04.3.tar.xz",
-    "hash": "sha256-noExTm9qLR3XHPQkezvoqjPUcjz1RqMaV13TOGhNzJs="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kbreakout-26.08.0.tar.xz",
+    "hash": "sha256-bk7ZfjUDvKGx3djN8kgJsgYSTzkRwC3NBCLnUinR9tU="
   },
   "kbruch": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kbruch-26.04.3.tar.xz",
-    "hash": "sha256-Pq4/mpnq10zVCfh9fJ6cbNkZd+yLbuaM8MgDcda14nM="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kbruch-26.08.0.tar.xz",
+    "hash": "sha256-xJhJ5HDXmIHjisieNnImdFBifoMzan7CrjfFG3zELgE="
   },
   "kcachegrind": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kcachegrind-26.04.3.tar.xz",
-    "hash": "sha256-WgcUgq9MmZCB7KDaeYxFfbM8/HkcEzhZ6MmHfOvSJXc="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kcachegrind-26.08.0.tar.xz",
+    "hash": "sha256-dgKWlW8Szta7UabbK+gTvkJe5gvCBL02qcQqJz5coN8="
   },
   "kcalc": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kcalc-26.04.3.tar.xz",
-    "hash": "sha256-Rb1j43kervQhp+AXLOJvXfjaW+X10QUssjvnLiVoUgg="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kcalc-26.08.0.tar.xz",
+    "hash": "sha256-vXXT2Dxu8wDy8ekb2jBhuFvhYXqjHYiQoWH2MPG2g+g="
   },
   "kcalutils": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kcalutils-26.04.3.tar.xz",
-    "hash": "sha256-qCLRzIwrCK55RMaldPMvkavjobhq3s9w6L6ks1PeiPY="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kcalutils-26.08.0.tar.xz",
+    "hash": "sha256-lujK81pubOat/6qURM+t782BUaBcTJKdI9qypUKifhk="
   },
   "kcharselect": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kcharselect-26.04.3.tar.xz",
-    "hash": "sha256-N2oxvwPqLWojH9wBLHk/YI9IwBcuNUO4SkTg6bh6ZlE="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kcharselect-26.08.0.tar.xz",
+    "hash": "sha256-jn2dPRvge0BRIUtE61qqPvkhJFFUka3Su0H8rUArC4g="
   },
   "kclock": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kclock-26.04.3.tar.xz",
-    "hash": "sha256-jcZK0w90hJQMG76tfFG7SivjseVucW2m8ZM04Po3Rbg="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kclock-26.08.0.tar.xz",
+    "hash": "sha256-TBBK+lkQId6aafeA4nSmwMZtHbF0TYbzsoOOHybUjYA="
   },
   "kcolorchooser": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kcolorchooser-26.04.3.tar.xz",
-    "hash": "sha256-6zny7tL8/diRuJomrVHApDXbQraP+aTZWSEdlm3mUbY="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kcolorchooser-26.08.0.tar.xz",
+    "hash": "sha256-NnbD6qxVX5fJKLvVTIw9++J3p8h5O82umQ8cCO6ahBA="
   },
   "kcron": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kcron-26.04.3.tar.xz",
-    "hash": "sha256-0QiYCP94nbDVYVhRMXdToKRG9catuUfJ3dPwSW0l7ak="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kcron-26.08.0.tar.xz",
+    "hash": "sha256-urOxDBrQ3Mi6OddQXiB3Tnh79YzKISXD5aTE7WMKznU="
   },
   "kde-dev-scripts": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kde-dev-scripts-26.04.3.tar.xz",
-    "hash": "sha256-RpejaLZsKSy30cipG46FHN0LYaTmS7+rBHH3XFGKTR8="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kde-dev-scripts-26.08.0.tar.xz",
+    "hash": "sha256-TJYsU3fBNt1VG4IvlsmX4Nk7AiNzgfX2leepdIJCcd0="
   },
   "kde-dev-utils": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kde-dev-utils-26.04.3.tar.xz",
-    "hash": "sha256-/QPkpOl0kgYFPYG3HTo7Rwgd88Vwy47E9L8Y6OsootY="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kde-dev-utils-26.08.0.tar.xz",
+    "hash": "sha256-zlWatQtxJRr9dRaE5i0V1MQCri0oR8WJJlUmWAGdhDM="
   },
   "kde-inotify-survey": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kde-inotify-survey-26.04.3.tar.xz",
-    "hash": "sha256-bl9ijVuS2378qR+/8cFkfpRlS0PQnoYidqPMeM+SVZo="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kde-inotify-survey-26.08.0.tar.xz",
+    "hash": "sha256-XysddVrgxRwqmJVNXSikl886q/0JEcJO5o0aJ3+bUsg="
   },
   "kdebugsettings": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kdebugsettings-26.04.3.tar.xz",
-    "hash": "sha256-E+5dv5L7udegN+evDU2OgoIZFUW+3EhDQ0ypo4yu3uk="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kdebugsettings-26.08.0.tar.xz",
+    "hash": "sha256-lU8tuxE1Qx56p1k5KC5wUgS0hqxpkS8eqPwPIMUCTUc="
   },
   "kdeconnect-kde": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kdeconnect-kde-26.04.3.tar.xz",
-    "hash": "sha256-UFtYtSYwpmKo9qLFDFjtod5md5diwx1epSR7SLulJWE="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kdeconnect-kde-26.08.0.tar.xz",
+    "hash": "sha256-ms8um+1FN+2mzQCezPyczoDa++L5v9uAVMLw6/ktC/w="
   },
   "kdeedu-data": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kdeedu-data-26.04.3.tar.xz",
-    "hash": "sha256-57f5CqI+5bK1lDADo3b5b6dVkXFst9maIrXvCAIPpRk="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kdeedu-data-26.08.0.tar.xz",
+    "hash": "sha256-KabbfcAf2KZAL+uvdOVBNrh1Td85OOAdsTmoARwfLC4="
   },
   "kdegraphics-mobipocket": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kdegraphics-mobipocket-26.04.3.tar.xz",
-    "hash": "sha256-Js8FjUQewaI3aKRwJpYKC3t3ykDcfeUciam01GOFH5I="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kdegraphics-mobipocket-26.08.0.tar.xz",
+    "hash": "sha256-QiPVjH8TezlYh53pbvGHC/9zSOK+Zxx8qrGq0XV/h9M="
   },
   "kdegraphics-thumbnailers": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kdegraphics-thumbnailers-26.04.3.tar.xz",
-    "hash": "sha256-vUTEwT4i3Gk2bnbQWz1lYp0HUHo45bpC1gJndW1z7c8="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kdegraphics-thumbnailers-26.08.0.tar.xz",
+    "hash": "sha256-Dzvds2YxE6cKM/u149BHKdRWzHMYH614WrwiUnNYEW4="
   },
   "kdenetwork-filesharing": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kdenetwork-filesharing-26.04.3.tar.xz",
-    "hash": "sha256-9WNQIUPilGM6ad3Y/syb7ZGvbGiUyoMeYJN+32sFWDs="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kdenetwork-filesharing-26.08.0.tar.xz",
+    "hash": "sha256-V+9klI9TJ24F8KhnypNxU7DWWNMEijZlnE2gI8uQU0A="
   },
   "kdenlive": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kdenlive-26.04.3.tar.xz",
-    "hash": "sha256-yNvIj2wPtznjj6OEDzISoONqqdwnORG8Gevdsfg/Lk4="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kdenlive-26.08.0.tar.xz",
+    "hash": "sha256-dU4bPiiPhSmyc5z+jOcC04gPPzI5sNc/Ku8siKykmxI="
   },
   "kdepim-addons": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kdepim-addons-26.04.3.tar.xz",
-    "hash": "sha256-A7LjertoM32SsZS8sMcu84BBzocmwKxPinx+0RUAdUY="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kdepim-addons-26.08.0.tar.xz",
+    "hash": "sha256-WX4lliWOfkhjx0VKMiRbBSJK34EkgeIjHr+S2uc40L8="
   },
   "kdepim-runtime": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kdepim-runtime-26.04.3.tar.xz",
-    "hash": "sha256-SYdEIo8iUXZiT6+6soOBW2hyNR9tFbuTXi0CwaZE3UM="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kdepim-runtime-26.08.0.tar.xz",
+    "hash": "sha256-1jtLtK/00EOfz0OE9/prCYafBfGJ5nwc4Wf2J7Ru3BQ="
   },
   "kdesdk-kio": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kdesdk-kio-26.04.3.tar.xz",
-    "hash": "sha256-5zz/MLUEJAzgJXMmqjdq10c8vCXxlbuS84PHjdjKgmg="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kdesdk-kio-26.08.0.tar.xz",
+    "hash": "sha256-vyskAGIpaJo4vnltZ1kO+lZ31u5EOTUZGf1gccMBZvI="
   },
   "kdesdk-thumbnailers": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kdesdk-thumbnailers-26.04.3.tar.xz",
-    "hash": "sha256-IGPG314t0hbSRL0w6e73/JT66X8EIN3CDi3a+VghO6c="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kdesdk-thumbnailers-26.08.0.tar.xz",
+    "hash": "sha256-E9lsbAe951otgMe1kqtaYeELmgYpSRyHSuzwFWg095Y="
   },
   "kdev-php": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kdev-php-26.04.3.tar.xz",
-    "hash": "sha256-0l1Ow8IPptRWmrbwvraxi9M7NZFJVzSKHV6o4J9KFpM="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kdev-php-26.08.0.tar.xz",
+    "hash": "sha256-TTErgRve5wFvYnPfjDVfftibYKoMiOumZqiA2ZexQPQ="
   },
   "kdev-python": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kdev-python-26.04.3.tar.xz",
-    "hash": "sha256-GtJuzP0cwotM9f+5GyUnObG5VNmpiURuHggJ7NqMWlI="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kdev-python-26.08.0.tar.xz",
+    "hash": "sha256-mp+C9ADC2s6n3bsp+3kc/1m8AoY2DZqFplPXnFkxgtA="
   },
   "kdevelop": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kdevelop-26.04.3.tar.xz",
-    "hash": "sha256-qUCoOwdSV4+wS3ALjSdAROI1Q6aIUMvESNvcuHSudfQ="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kdevelop-26.08.0.tar.xz",
+    "hash": "sha256-4nd524MXCygDgZNOsnbS0crtRSKEKJ6Tcc0rnB/R8po="
   },
   "kdf": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kdf-26.04.3.tar.xz",
-    "hash": "sha256-nVmBXLzH5hxzDfV5RBEgFHhbcC1scVpj4ZuicfsPy44="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kdf-26.08.0.tar.xz",
+    "hash": "sha256-e0hRmbv7hwljv4lCSGrKo24hl4WZHu55f2LxdSklQgk="
   },
   "kdialog": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kdialog-26.04.3.tar.xz",
-    "hash": "sha256-6LbdT1S2udAFGlAUrwaTMjJ3F8Dja7w2Qw7dy7dvIm4="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kdialog-26.08.0.tar.xz",
+    "hash": "sha256-Uj391VyfRlCB6iACPjyaVSK5SOv8dY5mRUuAj2OTH1I="
   },
   "kdiamond": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kdiamond-26.04.3.tar.xz",
-    "hash": "sha256-R/guXVT3kyLUrV62z5GKIfNKgzFu0sd4/l8L60yTep0="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kdiamond-26.08.0.tar.xz",
+    "hash": "sha256-s57vDbWyfBgbkBMbyenP0m7KdvS19rZk29ZJu7yy61k="
+  },
+  "kdominate": {
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kdominate-26.08.0.tar.xz",
+    "hash": "sha256-efDVbbmQGZF1gWPrtlv/WOhZ6UbwrDsfqRdFXir/v+w="
   },
   "keditbookmarks": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/keditbookmarks-26.04.3.tar.xz",
-    "hash": "sha256-Q00wYBIUsGRTZkSN6Tl+bw4BO63jtJyxr4RfanQcTdA="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/keditbookmarks-26.08.0.tar.xz",
+    "hash": "sha256-NYDjNwvIm1XCvYjHGz61rpj7OqVlSTPriXxwXXgaBns="
+  },
+  "keepsecret": {
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/keepsecret-26.08.0.tar.xz",
+    "hash": "sha256-zgOR5bCbRKW7iKCNXms5Emz4gEBPTZAEQFf/CfEKONg="
   },
   "keysmith": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/keysmith-26.04.3.tar.xz",
-    "hash": "sha256-z70ANRKulNwXeOZlXOqdd8+1yGC1vzAWAV+ChiBVc7U="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/keysmith-26.08.0.tar.xz",
+    "hash": "sha256-RVLmsRbnaxX9QpxYSjQlcgZtvXljV+xgcuY1G2y2XXw="
   },
   "kfind": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kfind-26.04.3.tar.xz",
-    "hash": "sha256-Ibecg7YL0ULyDt8s84DDd8D8qio0tydAGQWraWIcJ9g="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kfind-26.08.0.tar.xz",
+    "hash": "sha256-JrqbsrL9xkXcmGP7qbp4qkpe+Goskfgq+lqMpq/T+mY="
   },
   "kfourinline": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kfourinline-26.04.3.tar.xz",
-    "hash": "sha256-CfHoD/OhHjfgp6J87PiG0NCzkFYKnakwK3kPdLNcGdY="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kfourinline-26.08.0.tar.xz",
+    "hash": "sha256-VZ8RHsjEz3LTe7vuYDWruB0oBupCu2U0dXiJ9zsifw8="
   },
   "kgeography": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kgeography-26.04.3.tar.xz",
-    "hash": "sha256-YQBEIw30gnGO2UdsZpBaUgDkDXjWSE6Iux1h73pNauI="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kgeography-26.08.0.tar.xz",
+    "hash": "sha256-NMz8TixMnNQuIDBk2QrUQ8iFl+UBzi1mLPp+RF0XWVM="
   },
   "kget": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kget-26.04.3.tar.xz",
-    "hash": "sha256-WQ3Ln0D59bsSpnwbHGkNwp0YPJUtotdqqT+J2LicQdg="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kget-26.08.0.tar.xz",
+    "hash": "sha256-MB4ZBfl+x+Ls8d9YKCLK8x9vak40niAfHTGXKB/pOAk="
   },
   "kgoldrunner": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kgoldrunner-26.04.3.tar.xz",
-    "hash": "sha256-GcCpBxsp9k3HBe8I4uH9b8QN9VNekYkXYvh9U0JepUg="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kgoldrunner-26.08.0.tar.xz",
+    "hash": "sha256-Yp2cQx4IjhBDW2JsxF8DyIg2EMy9DkS8BLTXzH9/mMM="
   },
   "kgpg": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kgpg-26.04.3.tar.xz",
-    "hash": "sha256-71ORhRCkudMqXqUkyEy2YhLT9wBnv3IX70NVsIHrmwQ="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kgpg-26.08.0.tar.xz",
+    "hash": "sha256-aqlOhy3GKbImovYYAhwrnlOHAj2IvM8232mkvK1Am9A="
   },
   "kgraphviewer": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kgraphviewer-26.04.3.tar.xz",
-    "hash": "sha256-0QJm9qmO4CNOXt8vPdsnKlCMtyZ5VT0AMP/ryz5Ambk="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kgraphviewer-26.08.0.tar.xz",
+    "hash": "sha256-lV3XyBGQFdlg3Yg//mYBf3ZuxbXzoAkCV+iYPG34o4E="
   },
   "khangman": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/khangman-26.04.3.tar.xz",
-    "hash": "sha256-xb4Kcz6RBoLQ1nptsyNr4sutQtoWw+fBp3CWqz0rgfA="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/khangman-26.08.0.tar.xz",
+    "hash": "sha256-JY2W5P3T+WVO81HRroU+t50hDi0AbUzYgqJ7PK5tQvg="
   },
   "khealthcertificate": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/khealthcertificate-26.04.3.tar.xz",
-    "hash": "sha256-tD12cQWj8ae7ilsbqJ/rhQQ5EDt8aFlJqe758b9BJEI="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/khealthcertificate-26.08.0.tar.xz",
+    "hash": "sha256-ESuC/xXMPeL7fOe2XEtBEm801MkPkFnH0vSlcSJ+8pU="
   },
   "khelpcenter": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/khelpcenter-26.04.3.tar.xz",
-    "hash": "sha256-sRAaEM7mmcws/Ovdosf9DQtESZilCIaEWuBXrN3KbHk="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/khelpcenter-26.08.0.tar.xz",
+    "hash": "sha256-EcjhOWDk72VdTZobkJuvPmqoXZuWtrZXoiDQktW70t8="
   },
   "kidentitymanagement": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kidentitymanagement-26.04.3.tar.xz",
-    "hash": "sha256-Q5nbOVc+WSGMqLwDsK330evd23z4f25vVTkKtPoO2q0="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kidentitymanagement-26.08.0.tar.xz",
+    "hash": "sha256-Mmart1h8K7SldP+o0Nifwqn+pHkoKKCkAbkwvWVLQoc="
   },
   "kig": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kig-26.04.3.tar.xz",
-    "hash": "sha256-41fl6JC9laGkTQ1b6LqO7IdF4BjdTlKR93i5YtHxXuA="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kig-26.08.0.tar.xz",
+    "hash": "sha256-rwRQsj0xWr8hopDs8vdVB21CvdaNc8U70sErQNk64L0="
   },
   "kigo": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kigo-26.04.3.tar.xz",
-    "hash": "sha256-colMjWI5rhgoQ6HPWWXWg6e86jCS9OyI5WAtLX8F208="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kigo-26.08.0.tar.xz",
+    "hash": "sha256-66xyat9tk5nan9HtUFmJED3r4dkIPkbDj3lyS6qfOsw="
   },
   "killbots": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/killbots-26.04.3.tar.xz",
-    "hash": "sha256-Z9KfgeuiE6OZ50YUjgxVcfxjIW2jL6w9S4eRlcLDevM="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/killbots-26.08.0.tar.xz",
+    "hash": "sha256-T+JX5U2wHs4Ybp7jLuG54uNjkti6/KqbDGiDkJFgYmw="
   },
   "kimagemapeditor": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kimagemapeditor-26.04.3.tar.xz",
-    "hash": "sha256-U/hnBkdbbCyspqD3fmGNYFSXrLuNuDRYZfOFbX/AGfw="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kimagemapeditor-26.08.0.tar.xz",
+    "hash": "sha256-CP7lyqRdpxQtvCoJ/2IS+SWicfBk99c/cesmtNfZV18="
   },
   "kimap": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kimap-26.04.3.tar.xz",
-    "hash": "sha256-IIvfe1y5fCsuMo6X0Qe6wAvFNoWZi+vGS6HiAzw+fs8="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kimap-26.08.0.tar.xz",
+    "hash": "sha256-8R3/oYTH6+VeGiIbAV9LxR+MZrXehFecadgsFR0kf1c="
   },
   "kio-admin": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kio-admin-26.04.3.tar.xz",
-    "hash": "sha256-s93giTYlv2hm5A5ClTRMZH1JaLP0dxHRWsHBNBluQBQ="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kio-admin-26.08.0.tar.xz",
+    "hash": "sha256-TX3+cSAE8QQUgcwKdSwBxJSYOt+H9t94VounGY99xfY="
   },
   "kio-extras": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kio-extras-26.04.3.tar.xz",
-    "hash": "sha256-hEgHX97dHlrkO4ZTN/WsPKOQN3Jt0N6qBheX+oTTHWM="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kio-extras-26.08.0.tar.xz",
+    "hash": "sha256-OttPkYm0uR1Xt40KiUho2DgkURNLz8xPI1An8j2xOz0="
   },
   "kio-gdrive": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kio-gdrive-26.04.3.tar.xz",
-    "hash": "sha256-J4H32SAYbJ5z+yafWWLuIiTRMIsZHMs9IPCBcirII4c="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kio-gdrive-26.08.0.tar.xz",
+    "hash": "sha256-OdXdxVuQCA0PbjRxSwjLcnnuP965awZYovNS800Rbbc="
   },
   "kio-zeroconf": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kio-zeroconf-26.04.3.tar.xz",
-    "hash": "sha256-gsCRgZrEIYi3AyE4BodZpWz2b8BvOpo/4Blfns+UPts="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kio-zeroconf-26.08.0.tar.xz",
+    "hash": "sha256-z1fpxc1ySP10pZ/DGOhVSmohmHVvRED7V3ZIoJZZ840="
   },
   "kirigami-gallery": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kirigami-gallery-26.04.3.tar.xz",
-    "hash": "sha256-IWEZ4IjGPWxv7ntIse2UpwqbIXKZu63sRDUMnIGVAc0="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kirigami-gallery-26.08.0.tar.xz",
+    "hash": "sha256-29+73P85/e4l/vZOVlX9qB11wYYf3TC+qa5vygSxJrU="
   },
   "kiriki": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kiriki-26.04.3.tar.xz",
-    "hash": "sha256-Yi34Ly1JmlDsMVv/TClrG+gZ/LI0eYrC5amiMdOe2fE="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kiriki-26.08.0.tar.xz",
+    "hash": "sha256-vhWmfQ56wc+8uybqIzhuCJR9WG0CkA0zT+lkU85uUS0="
   },
   "kiten": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kiten-26.04.3.tar.xz",
-    "hash": "sha256-R6Kb03uK6+RrX3+gEaUR2+AlKBO80C/k/67/pk9EGM8="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kiten-26.08.0.tar.xz",
+    "hash": "sha256-F+Y5V3nG6jNburiZEHOPjjxqIkoaBCdbPsy69oubDfg="
   },
   "kitinerary": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kitinerary-26.04.3.tar.xz",
-    "hash": "sha256-KgcmUFCKlamWR9CtfSPmWNCSJwQSVz9fgZNyFJy0n4w="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kitinerary-26.08.0.tar.xz",
+    "hash": "sha256-uQ7roVB9meDZEQZpVQMYVCc5OP8eTzn5zUFz9KVJUVw="
   },
   "kjournald": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kjournald-26.04.3.tar.xz",
-    "hash": "sha256-apesdsAG3NDM2zOTOrccYRt5zJriBmbeuAdKisQ5k84="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kjournald-26.08.0.tar.xz",
+    "hash": "sha256-nuT70qwBwi9dSqKKHxxtHP6TrKGzAvkctW2hjmLMDYY="
   },
   "kjumpingcube": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kjumpingcube-26.04.3.tar.xz",
-    "hash": "sha256-3Gy9ZuwRTYN5YhvjUspT9xJXAeDFw2Q0FwPnI+Tnfh0="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kjumpingcube-26.08.0.tar.xz",
+    "hash": "sha256-zIUeyXBItSy2lbtb0gitVOcLKxiYxs8I9GNp6uVTVcE="
   },
   "kldap": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kldap-26.04.3.tar.xz",
-    "hash": "sha256-UND2Z1wTMjAj/EMFzlFtN4hOJEIx/4Kwm+ADJObJvb4="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kldap-26.08.0.tar.xz",
+    "hash": "sha256-1v6ENp21CmE3HF3LJo7+FwW8Rd7NTv8Av3yM7PBCN70="
   },
   "kleopatra": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kleopatra-26.04.3.tar.xz",
-    "hash": "sha256-Z9HDeGB23hnxAF0LPXX2tEz9ICenNhVlkJPhkrnfjhs="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kleopatra-26.08.0.tar.xz",
+    "hash": "sha256-y9Oh4ZJJzVAzc0L3YlTjuHDQALTGUHep9WDJ5X1kE1c="
   },
   "klettres": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/klettres-26.04.3.tar.xz",
-    "hash": "sha256-flLYIV34zUfJG2T3DfR0ZYt4MlgGCqYef/+iWxsRUME="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/klettres-26.08.0.tar.xz",
+    "hash": "sha256-lgBvPR89uf6KI23ZW74Kz13f836KKJAEyN1GhAkwb+Y="
   },
   "klickety": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/klickety-26.04.3.tar.xz",
-    "hash": "sha256-xO6rXk4uzmypkpJU5q6iX/8bT19xPpabSuQflrWWOUE="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/klickety-26.08.0.tar.xz",
+    "hash": "sha256-3yl/Ps2ZHdaKLhvIAxOYNhBJDQIgAl8HP7Lux3xQCJ8="
   },
   "klines": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/klines-26.04.3.tar.xz",
-    "hash": "sha256-lBJYP22tVY18nHn0SFc3J3wpW8Zu5YTLeKtvrKSERGc="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/klines-26.08.0.tar.xz",
+    "hash": "sha256-Pajg/kyGBM21pmJcVBiy48vPImzEd25OaFFPJfFa+kA="
   },
   "kmag": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kmag-26.04.3.tar.xz",
-    "hash": "sha256-QqAkWBnGcfPvI/gLHXVmYEXJgwuyhxFPxzs71wLQhew="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kmag-26.08.0.tar.xz",
+    "hash": "sha256-RWXYsug4YrmXcq6KpDl6YOdaXtLYVGNQ8++ikEE216g="
   },
   "kmahjongg": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kmahjongg-26.04.3.tar.xz",
-    "hash": "sha256-jkV1pQ03piWbfEOBxCQ9CgXWSEfGIMWvWMNKg65s44s="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kmahjongg-26.08.0.tar.xz",
+    "hash": "sha256-HKwwO7rSCAvMznt1uYTKB/s3YsLJqoghNyA3aU3n9Vs="
   },
   "kmail": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kmail-26.04.3.tar.xz",
-    "hash": "sha256-er0sDoh3nxjv8167T3L2RH4lwNtoZ6Ht+UU2BSoa6VI="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kmail-26.08.0.tar.xz",
+    "hash": "sha256-Th2T+1fEuOeb+Zh0OYUleXnj3yCGEIovyCwCN9FuLk8="
   },
   "kmail-account-wizard": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kmail-account-wizard-26.04.3.tar.xz",
-    "hash": "sha256-a8VNtwV+X9ToP3HWgXqBvTY3ekHMc04Hn1XfNhnnBGE="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kmail-account-wizard-26.08.0.tar.xz",
+    "hash": "sha256-QjJhHbMvzzl24e4Nf2wMQyHqaIzDItre79eRTd0t1sI="
   },
   "kmailtransport": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kmailtransport-26.04.3.tar.xz",
-    "hash": "sha256-/qfNEH3cIZnowQTroA64Rp/6rM1nzk5AOReXHSPkxnU="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kmailtransport-26.08.0.tar.xz",
+    "hash": "sha256-dvJPf/0DfkMeiBPNRATQ8LYcSgxP2hjZKFWoyufqdwY="
   },
   "kmbox": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kmbox-26.04.3.tar.xz",
-    "hash": "sha256-/znWYW+dVqMYy7TgKb1Clg+KEVV5vc53heCvbx/l7lk="
-  },
-  "kmime": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kmime-26.04.3.tar.xz",
-    "hash": "sha256-oRiw07OtLrs19zxnXP//V1zRs2/1h11Pn9S86IS7roo="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kmbox-26.08.0.tar.xz",
+    "hash": "sha256-WuRt6UQbSvV+FGQ/+oTkDd5Wm8EnN9FD01u76Xe2+eQ="
   },
   "kmines": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kmines-26.04.3.tar.xz",
-    "hash": "sha256-obp7NdqLipv1HyJ4OEhbjZ0kJLPASNRTklb0/QsvyCU="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kmines-26.08.0.tar.xz",
+    "hash": "sha256-cl+A1K8fr9VYculry2n8fixa3750pnisTHxDv3PJ25w="
   },
   "kmix": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kmix-26.04.3.tar.xz",
-    "hash": "sha256-a808fZoJP6k8nWz68aE7aR1z3pG5vOr33i8A3E1es60="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kmix-26.08.0.tar.xz",
+    "hash": "sha256-Ln1m6gbpHfCZzcDpeVlSKQGMo9CPHAToDquLa8tJIPM="
   },
   "kmousetool": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kmousetool-26.04.3.tar.xz",
-    "hash": "sha256-sTqQ7ukakfsCmWbxKGVvTkYSar9xG2FOdAgAh+BtD/8="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kmousetool-26.08.0.tar.xz",
+    "hash": "sha256-eHKicxomYvr0FAVxxl3B1RefssoD6lI+5+xpp/sV0eA="
   },
   "kmouth": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kmouth-26.04.3.tar.xz",
-    "hash": "sha256-pggQXdj1GcU9gf/IqeZXizHjELbJMzxC02lQe41f4cE="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kmouth-26.08.0.tar.xz",
+    "hash": "sha256-mHX9EVOOoQllM487iqSNwmvFJRZPrgh0+F5vE+1mApY="
   },
   "kmplot": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kmplot-26.04.3.tar.xz",
-    "hash": "sha256-JZ9yzOlJzDFmJ18tImbbNDImPqLFp68OKpzztaLIoN4="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kmplot-26.08.0.tar.xz",
+    "hash": "sha256-0k6gSxE8LOhaKdvip8DfuR8l/dh3D0PYBVUFdDVuNbI="
   },
   "knavalbattle": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/knavalbattle-26.04.3.tar.xz",
-    "hash": "sha256-v3CkbNScx8Yy1tXp7W9KKFeDrhSDKAxUtafop1gjyYI="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/knavalbattle-26.08.0.tar.xz",
+    "hash": "sha256-oOw+HFUm5F7M1kwRgsgrpVIVK7ZOVT8ZD/V4rzfzrqo="
   },
   "knetwalk": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/knetwalk-26.04.3.tar.xz",
-    "hash": "sha256-/Ir7ctVFXdAWEEkx0nM1vr7+yW0emTaW5wURVyn7cO4="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/knetwalk-26.08.0.tar.xz",
+    "hash": "sha256-Hd3pu2YAuxci4cWJfeZ+HTP0WyuH7fDxALpUiW48Vwg="
   },
   "knights": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/knights-26.04.3.tar.xz",
-    "hash": "sha256-YnIK2fABd+g2sWFvdsrapVoaEmNv1MfW2Uue4f6bTF0="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/knights-26.08.0.tar.xz",
+    "hash": "sha256-Jmsc3u7BWRNL9CMPSu7+gofgXof01nqQPAmDIzDr4CE="
   },
   "koko": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/koko-26.04.3.tar.xz",
-    "hash": "sha256-/ZELgtDwjjw5rIo1iLWnhRbQcxxqNqfZMCZE4731WsQ="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/koko-26.08.0.tar.xz",
+    "hash": "sha256-Z0yZMOTd5EhjjC8q4bbfJWN1cQZlLMvmf5CoCZnBSRc="
   },
   "kolf": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kolf-26.04.3.tar.xz",
-    "hash": "sha256-+/Y3yItzUxGaPCLYbMTpe3FSg++qqUHN7MLHZ3EDLXM="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kolf-26.08.0.tar.xz",
+    "hash": "sha256-mPkYZIrufJs0LLStw9+d4T6EwnRuOfvvbUS9RltCWsU="
   },
   "kollision": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kollision-26.04.3.tar.xz",
-    "hash": "sha256-qyMarIO7VRp2tdHBsRgmp+rXyCdFXZf7y+7uSBNmfJo="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kollision-26.08.0.tar.xz",
+    "hash": "sha256-dFFKj0q7ko/A1HxBkbLB1UoNTCgO/7IoemgvFJdw9dA="
   },
   "kolourpaint": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kolourpaint-26.04.3.tar.xz",
-    "hash": "sha256-/s4QPFKSkCEsx6ZunyLolOsDTQRXkzKhfX9sDo7aYGk="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kolourpaint-26.08.0.tar.xz",
+    "hash": "sha256-95HejDp+O/eqbMT0huXchrVG//4dIh/SvvRPG4dn89k="
   },
   "kompare": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kompare-26.04.3.tar.xz",
-    "hash": "sha256-/BKZs8/K2B7ISIpeol8Yn+fPcn75EkKXLMBOZjXVIAU="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kompare-26.08.0.tar.xz",
+    "hash": "sha256-cFCEpTt4eQrgVU7QJ2X6BH0B1nDnMbnUTA1NTED/vks="
   },
   "kongress": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kongress-26.04.3.tar.xz",
-    "hash": "sha256-JY/kaQ9u6rM98keRKAXBPmb55JpMEYs9lWYhsevF9/8="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kongress-26.08.0.tar.xz",
+    "hash": "sha256-EN4FGFNRz38j109v2Y19MDQ6zb6eq85rW4szz80d+zQ="
   },
   "konqueror": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/konqueror-26.04.3.tar.xz",
-    "hash": "sha256-xa1OcA+fQ/nGR+PAEdeRiRHPXA5NeBGHWWfLN6NGkuM="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/konqueror-26.08.0.tar.xz",
+    "hash": "sha256-wEAbZhli9D6G6lEdomZU6XwMAAcAqbL5MC/lJPyUn4Q="
   },
   "konquest": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/konquest-26.04.3.tar.xz",
-    "hash": "sha256-siTBCST4KcOkh1VEUkEGW4z4E21nAx3NqnLrS7GFUHc="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/konquest-26.08.0.tar.xz",
+    "hash": "sha256-4n07fOwW3LnC9v8RM8zlFEnUSHv4gIh/ZcjMJPvNgQw="
   },
   "konsole": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/konsole-26.04.3.tar.xz",
-    "hash": "sha256-/lTQKXwkpSsuyOv0W/dbInNvZTAWY4RrjzU5BElD4aw="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/konsole-26.08.0.tar.xz",
+    "hash": "sha256-GdkJpvGEQLKNxkkulxcqoHCjrEJdlNi7uJoBl5os5mY="
   },
   "kontact": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kontact-26.04.3.tar.xz",
-    "hash": "sha256-KO/Yl9RoJemrZrBQqAdmY9anSihv1KH4GD/BJpWy9NU="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kontact-26.08.0.tar.xz",
+    "hash": "sha256-nBD1Ufq6K8Mgin9zDUoNebuMa+Czz5U2NItMkkQXZAw="
   },
   "kontactinterface": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kontactinterface-26.04.3.tar.xz",
-    "hash": "sha256-7Geq1iPT2Av60RV6e+hj2Peg7tPoxiDFnFzX/ydrt2o="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kontactinterface-26.08.0.tar.xz",
+    "hash": "sha256-cON/uP0TqJ6PNO00tp2NdyDW4WnSH5gtzk132IVpUc0="
   },
   "kontrast": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kontrast-26.04.3.tar.xz",
-    "hash": "sha256-BK7aexYgXDzR9loOSpyZyM31iXrHJJTbVd7AG3Kce7M="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kontrast-26.08.0.tar.xz",
+    "hash": "sha256-8gXHPuIfZubs1VDmSs1g69qGw3JhUyYxbPz6Umw+VMM="
   },
   "konversation": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/konversation-26.04.3.tar.xz",
-    "hash": "sha256-2ddwgNTYdW74zGdn2+flnvBV63Y4z0OxKe5dtiNX+nc="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/konversation-26.08.0.tar.xz",
+    "hash": "sha256-Een2vTaM+OtZ+1q2uDrlCQOrV5K5NaD8WuN73RVZG78="
   },
   "kopeninghours": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kopeninghours-26.04.3.tar.xz",
-    "hash": "sha256-MJzeXZye4UGGf+5uylIIhjpvqxOxzdj4myhQ0W4BfvY="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kopeninghours-26.08.0.tar.xz",
+    "hash": "sha256-tT6VT2C968//HldEscpizZYGXwGyXv+PmXbHWxgnhiw="
   },
   "korganizer": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/korganizer-26.04.3.tar.xz",
-    "hash": "sha256-iaEdRKpMRv4+PKZPKzj9gGz82yMmLGPMdkxearngTUg="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/korganizer-26.08.0.tar.xz",
+    "hash": "sha256-oqVS7Vb8BE/wORcRXuUuz+59amLvLXJTkZ39uvHpHBc="
   },
   "kosmindoormap": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kosmindoormap-26.04.3.tar.xz",
-    "hash": "sha256-c6apMmslAl0CgsV1K84iPdMpL9WS9D1WbFEoYFXLZoo="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kosmindoormap-26.08.0.tar.xz",
+    "hash": "sha256-w34/U38Slk867syeKs9+WWGK/CMKPGnKAtU1Bwmfd2E="
   },
   "kpat": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kpat-26.04.3.tar.xz",
-    "hash": "sha256-Viq3QEO/t37FeXD3V/EH3tnY4/4TdIMkAJcgB3rXGcs="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kpat-26.08.0.tar.xz",
+    "hash": "sha256-ksYyR4gSR4HSmxNvDswtudnD71hvgKk5VADAUtSy/Kc="
   },
   "kpimtextedit": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kpimtextedit-26.04.3.tar.xz",
-    "hash": "sha256-Te0ZCt66zdAk3RL3MKJtz5FZxdyyH4rxjNqXPHjKw7k="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kpimtextedit-26.08.0.tar.xz",
+    "hash": "sha256-+MW9wbHNiUFTOEUp4BGXM+7EfqjZoz30ctcePeIexWU="
   },
   "kpkpass": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kpkpass-26.04.3.tar.xz",
-    "hash": "sha256-+wOwT6fZuQl/81cKRcoDqv1dpfM+rRflzuy3s+zFy4c="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kpkpass-26.08.0.tar.xz",
+    "hash": "sha256-AgQRiHMw/zviRVcCsYtmOUDlVh6yMqADygOjuLsDSLs="
   },
   "kpmcore": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kpmcore-26.04.3.tar.xz",
-    "hash": "sha256-CAGNlGX8yvn1bugXjyqjQZ1rz+9mcwi7VY44dRYhbm0="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kpmcore-26.08.0.tar.xz",
+    "hash": "sha256-M2f1gSlDY/5FDwiRUY9/B7fQxlYsc0gjbZAAgGX3nlA="
   },
   "kpublictransport": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kpublictransport-26.04.3.tar.xz",
-    "hash": "sha256-rqw+wPo5omz5us2How9djPKWgRbKmZAoc0mbbNRfmxc="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kpublictransport-26.08.0.tar.xz",
+    "hash": "sha256-AshOAa4LSDiiw9QKy4sdQUiZcTH+4wWikumP1M0X3nE="
   },
   "kqtquickcharts": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kqtquickcharts-26.04.3.tar.xz",
-    "hash": "sha256-+LXzo3ofLF5sDx63SZF9ZCs0FQLBscW6Wwgu3oDyrvg="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kqtquickcharts-26.08.0.tar.xz",
+    "hash": "sha256-KO8j9KSBnvOQYUipJYudxuF9tEtnBdGWlwEdy2TDwoM="
   },
   "krdc": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/krdc-26.04.3.tar.xz",
-    "hash": "sha256-dM1+VfKgpyqCEQQxIr2q8dFf6Dk0Zrqle1k/6zrh/QQ="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/krdc-26.08.0.tar.xz",
+    "hash": "sha256-iM46vzAMObr1j6J9jtLxq9r02kHmRZgvYsQdRE9ppmo="
   },
   "krecorder": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/krecorder-26.04.3.tar.xz",
-    "hash": "sha256-r3peZ3cwBuJSYWyhZUBWVNZJCJeHvGRrST+RrSWAomA="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/krecorder-26.08.0.tar.xz",
+    "hash": "sha256-nEetGD0iJQDot23IXnhBrcfQ8b+Qfw0f+io7PJhf20c="
   },
   "kreversi": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kreversi-26.04.3.tar.xz",
-    "hash": "sha256-QCwu5x7N1hYFQfif+d0UA1ynQwJcBCkslH62JNDwzlI="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kreversi-26.08.0.tar.xz",
+    "hash": "sha256-O8BfYokjEs2pOeySq5Abar8BMAiJydBjvjDGNlpdsTQ="
   },
   "krfb": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/krfb-26.04.3.tar.xz",
-    "hash": "sha256-+ioNTHBY//cpousE0qX0ajqRkqb0curD5mnHLWKrPPc="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/krfb-26.08.0.tar.xz",
+    "hash": "sha256-dE/CmOXtoiMFUKgkEZX3OoJMcDrP7JPJRIDne+0OtQA="
   },
   "kruler": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kruler-26.04.3.tar.xz",
-    "hash": "sha256-Y0sVTQXbUmpNBQJec1iwGSm3xZOGAkd/aICxnGunmhM="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kruler-26.08.0.tar.xz",
+    "hash": "sha256-ksvNGHlaF3wmE6Axa1wptxO7yJxkc6HY9+pW9s6qkV8="
   },
   "ksanecore": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/ksanecore-26.04.3.tar.xz",
-    "hash": "sha256-5cloQLoh56+m4GNbIcwRdVKJixRijZVV8qYAx3iEdH0="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/ksanecore-26.08.0.tar.xz",
+    "hash": "sha256-QPX6mboPDzRZ2WcSGRAN5rGtFw/OFYJ8zXnFsoVeswM="
   },
   "kshisen": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kshisen-26.04.3.tar.xz",
-    "hash": "sha256-JHmnOuwaSu7EUcMeG1hY11cSNWFc0+PeXxNERaxc6FM="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kshisen-26.08.0.tar.xz",
+    "hash": "sha256-pcRswYsSzn4KCeYu+QJTyyA/0mD8tYdxTljVI9EoItA="
   },
   "ksirk": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/ksirk-26.04.3.tar.xz",
-    "hash": "sha256-7hbq8MKGd6BRYo2aqPQmyJmdv3hGIGlmKsOhaVPIMj0="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/ksirk-26.08.0.tar.xz",
+    "hash": "sha256-VKLJlxyMPgfENTcCGYBoLrj79HlXQT4xd2LvXA1lQKs="
   },
   "ksmtp": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/ksmtp-26.04.3.tar.xz",
-    "hash": "sha256-bhvLEJSzj1NsiefBAFpJPCZ7JALzpPRWGBdpvy8wCZI="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/ksmtp-26.08.0.tar.xz",
+    "hash": "sha256-A5NWG1DDpETbbFnfGVIn5BdE9m3FLImYEX1ovO2dUp0="
   },
   "ksnakeduel": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/ksnakeduel-26.04.3.tar.xz",
-    "hash": "sha256-UX1mouoNGVS0IF03NXzQPCEmrPjgQ9e5XD2fWYuUojE="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/ksnakeduel-26.08.0.tar.xz",
+    "hash": "sha256-R96GvJeOEmQKLo+vwpCgMe8RBIt3M0sTdFqXrqUMtVI="
   },
   "kspaceduel": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kspaceduel-26.04.3.tar.xz",
-    "hash": "sha256-gj+ISk1+9VjhrabWlWIG8ergaKsQV3uIBzjnOEr8YK8="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kspaceduel-26.08.0.tar.xz",
+    "hash": "sha256-B+JQx+qhog6IyIkJoEo1g+8M3CWMo4tdAzo+tg4HkIA="
   },
   "ksquares": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/ksquares-26.04.3.tar.xz",
-    "hash": "sha256-iiN+V9uiXpYLCxuGF7KsnliRUjpQEW5pAo68p+cdxBA="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/ksquares-26.08.0.tar.xz",
+    "hash": "sha256-Mf2mpwUvO6LtXNhHTtt1SsTMZp4GwJmWP8N8iMmR0IQ="
   },
   "ksudoku": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/ksudoku-26.04.3.tar.xz",
-    "hash": "sha256-rfYPq6P7Co8FLl1J7zdzvfR86Vgf/0wdeQ308eG5oN8="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/ksudoku-26.08.0.tar.xz",
+    "hash": "sha256-/B3WWRRLWgAL4TGSmomDg3Q5ycLUYEqbxVNoJIp4UW4="
   },
   "ksystemlog": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/ksystemlog-26.04.3.tar.xz",
-    "hash": "sha256-qTuEw5i+D4XuW01UIU8wb4byHBaPk3kceoCfYQjSjII="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/ksystemlog-26.08.0.tar.xz",
+    "hash": "sha256-TK8mU+oVyrchnI0fW9IFeDxfGFuS9avMbT6AP8jTqC4="
   },
   "kteatime": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kteatime-26.04.3.tar.xz",
-    "hash": "sha256-Ar9G3QzHvsN8t3Jtt7VceDSuDlMpVb8jlHYJZH7Rbuk="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kteatime-26.08.0.tar.xz",
+    "hash": "sha256-n/IpbTwZ8j1xs9syB0yg4dOyUI3c/L0I06Z8gGqnaSQ="
   },
   "ktimer": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/ktimer-26.04.3.tar.xz",
-    "hash": "sha256-Fri3SIWREv7/OGAiu1s5kRmfNVUnLEawGTLewwKccBE="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/ktimer-26.08.0.tar.xz",
+    "hash": "sha256-hh2yp6d4kEteOPUouJg93b4SCIyQU5zYbHuvjnZ067U="
   },
   "ktnef": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/ktnef-26.04.3.tar.xz",
-    "hash": "sha256-CdRfvUB6uanssbRdIDcyp0YOJek6o7XzCx3xmPPwzig="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/ktnef-26.08.0.tar.xz",
+    "hash": "sha256-t/a+Zh9FaVWW+I6WSwXvTbXY+HjfGpyFL7jdZey04l4="
   },
   "ktorrent": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/ktorrent-26.04.3.tar.xz",
-    "hash": "sha256-XTwUPisVensRshT6ldZ8Ti09NmWApi+WXH8QufFSP8k="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/ktorrent-26.08.0.tar.xz",
+    "hash": "sha256-s1JFbAjHhrCMnBL7L5so2O46AEkbU2n2zlf/jO88AqY="
   },
   "ktouch": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/ktouch-26.04.3.tar.xz",
-    "hash": "sha256-00YGQt8945NOuUxB2TQjTVOnqvQpqPuVU1x1T25M1oo="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/ktouch-26.08.0.tar.xz",
+    "hash": "sha256-ijIj7h2q8VGVddH6WrV3GgiYj70QCl+uFH7wxyOjW8w="
   },
   "ktrip": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/ktrip-26.04.3.tar.xz",
-    "hash": "sha256-mdWKm/K/H/TuNX4fkQ65lXGTUNL/i8xtb6JQRE8QHUI="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/ktrip-26.08.0.tar.xz",
+    "hash": "sha256-23Ff4vnBov2XEII4stTB5d2g3ClxUe/xTAZdYU7rTk8="
   },
   "ktuberling": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/ktuberling-26.04.3.tar.xz",
-    "hash": "sha256-L94juBg3BxNtepshCEi8tPAXQlVYzNGHaPfLw/YuxUg="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/ktuberling-26.08.0.tar.xz",
+    "hash": "sha256-DOQL8T4DOM2W6iP0hs+UniH+4ZIhQrfRGG7YG9467f8="
   },
   "kturtle": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kturtle-26.04.3.tar.xz",
-    "hash": "sha256-1XNu+tI0Smk27hg2fgzSwbD5jLtu2JEGFEoKfVBH7Pc="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kturtle-26.08.0.tar.xz",
+    "hash": "sha256-RTcGkICEHOblWS372UIabLJ+62KPVxu/iNDMlNGCZUk="
   },
   "kubrick": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kubrick-26.04.3.tar.xz",
-    "hash": "sha256-pvC2mvhZtMfHYjdcQHDtJy/fsiydT42Ro/qCgIOtKdA="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kubrick-26.08.0.tar.xz",
+    "hash": "sha256-NDXTtpeicML6Y+F7OmAso8MBmLERUBG7Ibzma/4ayao="
   },
   "kunifiedpush": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kunifiedpush-26.04.3.tar.xz",
-    "hash": "sha256-JHzMe8xCd+L8Y6dTw2fQyhDv47SRb2CkTZyi2kA8T+U="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kunifiedpush-26.08.0.tar.xz",
+    "hash": "sha256-q9Smd5hCgCOROlND3nR+xA/HsqGe1KTxhlDfnHVavYA="
   },
   "kwalletmanager": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kwalletmanager-26.04.3.tar.xz",
-    "hash": "sha256-44kl/1FMqPwhl2Kg2Ctikg9N9iyrAlr5UDX/WvQp30s="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kwalletmanager-26.08.0.tar.xz",
+    "hash": "sha256-jKnKf/pWG59yEbZ488320aoxCUS38YKQBTR6YLedaTc="
   },
   "kwave": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kwave-26.04.3.tar.xz",
-    "hash": "sha256-7HgAMm1aSHgKWLu7k482Tv1Q37T6Pj1kZWUEpMi+V0I="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kwave-26.08.0.tar.xz",
+    "hash": "sha256-IYGxz4eh7losJe/yApaSu57LhcjNZAwxzalGQrhbHAQ="
   },
   "kweather": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kweather-26.04.3.tar.xz",
-    "hash": "sha256-PSLUAXQnFTM8JWb9s5AvgtVh7h519nf+lY6fFhz5Aho="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kweather-26.08.0.tar.xz",
+    "hash": "sha256-gScmuvHo330RF2q1HD/h4ciV5FYO1pQt8MZFu7uNzQw="
   },
   "kweathercore": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kweathercore-26.04.3.tar.xz",
-    "hash": "sha256-W0awhBdX7kmP08Va09AdXj0/QNDIA5s7Lhap5Fndm0s="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kweathercore-26.08.0.tar.xz",
+    "hash": "sha256-mpYkFUl4pHOjyedjN0qclQDXniHdgBJfwjQqAA8CU8s="
   },
   "kwordquiz": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/kwordquiz-26.04.3.tar.xz",
-    "hash": "sha256-CLETWdHQquFtyU+qKkE5XW/uRoOioKjR5DN+qV9l8+U="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/kwordquiz-26.08.0.tar.xz",
+    "hash": "sha256-uQE5WvNmrl3+muwq1iKhIVS2CSwqdNztljOgOSd6TjU="
   },
   "libgravatar": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/libgravatar-26.04.3.tar.xz",
-    "hash": "sha256-TkasvSHCqBckf+pf9mqJ66srgkRm6JOefcVl8pndmoE="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/libgravatar-26.08.0.tar.xz",
+    "hash": "sha256-AXhWQgUhwZtrBm6AQ/3iJtSMfZGXauQK7VJBh/ZTtdo="
   },
   "libkcddb": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/libkcddb-26.04.3.tar.xz",
-    "hash": "sha256-xa8hq/yGQ4xXbISEb5XYlcEOm+nV9AusXfRQALmTw40="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/libkcddb-26.08.0.tar.xz",
+    "hash": "sha256-yn4lz/tdN+Sh4lbYW7lUV3vR72RAcRsP/Q/HYNZIQro="
   },
   "libkdcraw": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/libkdcraw-26.04.3.tar.xz",
-    "hash": "sha256-e8Y1keH8E1IXeEmmmYAw3KL8qY6QKlUYav7FWt0yb08="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/libkdcraw-26.08.0.tar.xz",
+    "hash": "sha256-y0oh6UrbKtxKx/Jn0ONcBEl4ZRS9ksKL/bdZQdecjn4="
   },
   "libkdegames": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/libkdegames-26.04.3.tar.xz",
-    "hash": "sha256-+5ohmcHX1a2CdYTtsGPdluQaqKk3mA1kHh/6Ei0ezMM="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/libkdegames-26.08.0.tar.xz",
+    "hash": "sha256-3+kt8Jg9g0S6ZUT+AHGor+d7mvCHy05CsuTp1w7tic8="
   },
   "libkdepim": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/libkdepim-26.04.3.tar.xz",
-    "hash": "sha256-CJ8bJIOaZrI06Yf563Gsqe/iDC6djdc4fyTBTL/ze/U="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/libkdepim-26.08.0.tar.xz",
+    "hash": "sha256-ETSYoAtS+Nv9yjqALgLqeAco03Tu3HPuX5TiMYQQdCE="
   },
   "libkeduvocdocument": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/libkeduvocdocument-26.04.3.tar.xz",
-    "hash": "sha256-AjybtpqY3biXvBXdDlJvmIF/IKy2zzQGioOC2FAAO2Q="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/libkeduvocdocument-26.08.0.tar.xz",
+    "hash": "sha256-oqYu5b4daq4xgNy+vzEUdajnuOtGrAWPTfGieCjVigk="
   },
   "libkexiv2": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/libkexiv2-26.04.3.tar.xz",
-    "hash": "sha256-3V3b8QfdmlFFSug7BTfKgM4x5l2mScCo23ReNW0NAGQ="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/libkexiv2-26.08.0.tar.xz",
+    "hash": "sha256-mOjPRo1EOIJjtN07PSno7YueIE280wQLSnOwh8PSh7k="
   },
   "libkgapi": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/libkgapi-26.04.3.tar.xz",
-    "hash": "sha256-rUOnandM0hye2Jn76klZBC1mdHKW4eUh7CsxNxOxK+4="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/libkgapi-26.08.0.tar.xz",
+    "hash": "sha256-JGrEtuXM46edzx5dgm2F2VRDNaRe2BeHLVGeEL4kt54="
   },
   "libkleo": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/libkleo-26.04.3.tar.xz",
-    "hash": "sha256-R3ciEb5hoxlHR0+HHhkPNjRKh97+x7yXpGjtahW1DAk="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/libkleo-26.08.0.tar.xz",
+    "hash": "sha256-a/vRPnDaZgpL51ghCDoC+2JzmqIbPyBosGebMopXGCY="
   },
   "libkmahjongg": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/libkmahjongg-26.04.3.tar.xz",
-    "hash": "sha256-GRTHgBYNiRPdZJ/dGwdgtEVSPAm1cvRc6ZwIGW4px+g="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/libkmahjongg-26.08.0.tar.xz",
+    "hash": "sha256-WHxGVO3V35n0kHhmKZzMPL+hAR6XYD6jSztQ1sRWhT8="
   },
   "libkomparediff2": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/libkomparediff2-26.04.3.tar.xz",
-    "hash": "sha256-3XdSmpOsP5rv5XGWHo96sUxBbzFkpSTGWIKEvMGsgXs="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/libkomparediff2-26.08.0.tar.xz",
+    "hash": "sha256-e5LfkiSnH8nE5+VuNLt8HLHOZVg6FUb23u4pdNRyTws="
   },
   "libksane": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/libksane-26.04.3.tar.xz",
-    "hash": "sha256-yobkkjKCYsxticGxMROe3ra04e6xW4T7qKFy/gmiX3A="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/libksane-26.08.0.tar.xz",
+    "hash": "sha256-mH+1ox8jBJdgGIVq+tR7fpKqn1cvCrmB0UGNp5MCwgc="
   },
   "libksieve": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/libksieve-26.04.3.tar.xz",
-    "hash": "sha256-tJtG+7Q8ikt8Tpo4M4mtk3GRlBQOfZENJfIWX2a5Gtk="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/libksieve-26.08.0.tar.xz",
+    "hash": "sha256-Uc1xtlp7Gk85os4Fz0RzPfXzvsA6rcDlhGt7c20rln8="
   },
   "libktorrent": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/libktorrent-26.04.3.tar.xz",
-    "hash": "sha256-0FnT+CpPypKSzZfRE44wwitYddCppZOkIR0vAlUug2E="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/libktorrent-26.08.0.tar.xz",
+    "hash": "sha256-EjCO6x5hzbo4DRC6hbbmStRPPjjMT2To8PHSaU6HGb4="
   },
   "lokalize": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/lokalize-26.04.3.tar.xz",
-    "hash": "sha256-wjrEv17GMQCCOFX3L5xuRzBQKCNhsUYAcrsV0ZPs5d0="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/lokalize-26.08.0.tar.xz",
+    "hash": "sha256-m5c4dLZUTAFyCGY2oQVYhz0uRVccadhuGEMpfyG/y/I="
   },
   "lskat": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/lskat-26.04.3.tar.xz",
-    "hash": "sha256-zGnNURQ2lLE+W1+YNQbboVyANkIMXBbXld5daYlyx1Y="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/lskat-26.08.0.tar.xz",
+    "hash": "sha256-2FJ0ymjKveQQE97mFm3jN085nX+5LGUJO5QJIeg/SO4="
   },
   "mailcommon": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/mailcommon-26.04.3.tar.xz",
-    "hash": "sha256-mqSGpl8xHE5rQBP6RGeA8IvIiWWHJODFHEeb352UWns="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/mailcommon-26.08.0.tar.xz",
+    "hash": "sha256-QMhXoXHm6o5YpO6OdXZ0UGZhzdWUaDolodLg9gy4+S8="
   },
   "mailimporter": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/mailimporter-26.04.3.tar.xz",
-    "hash": "sha256-R/rOHo8LKtcVj2ofAzM4hWhIpVmfr1ooaIfGm+gRS2k="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/mailimporter-26.08.0.tar.xz",
+    "hash": "sha256-xhQCrdf+EbJJ5WX4y+dXT4axcOiaZn3ggz1AqfQJhGU="
   },
   "marble": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/marble-26.04.3.tar.xz",
-    "hash": "sha256-dSQrQBmy6HOrgtDl0BSSNnefTpkxeCvwzVxrZ7y2kgg="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/marble-26.08.0.tar.xz",
+    "hash": "sha256-2RUG8JYp50RTGRDyselbHewzc3cjkOIFlx3l+ZXNxuU="
   },
   "markdownpart": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/markdownpart-26.04.3.tar.xz",
-    "hash": "sha256-VzuRaNu0GEBAxru9yTvSHptsQ2BsXeoj3aMN76Ne6rk="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/markdownpart-26.08.0.tar.xz",
+    "hash": "sha256-5437lTrA3VOhACwbCch6EOCgy0ImxnPQsUxoF2uqoN0="
   },
   "massif-visualizer": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/massif-visualizer-26.04.3.tar.xz",
-    "hash": "sha256-Y0lrqIEPk413xWvJfBrOI71CKsZEBdaPCUsAFU0zReM="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/massif-visualizer-26.08.0.tar.xz",
+    "hash": "sha256-RtCA805xzWphhlAXG4+KuLEShme8mCNy4H/Jwm6kokM="
   },
   "mbox-importer": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/mbox-importer-26.04.3.tar.xz",
-    "hash": "sha256-96iiLas3InEXUWJZXKyMOKFkXFSwk1zAXcnfTqUARQg="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/mbox-importer-26.08.0.tar.xz",
+    "hash": "sha256-6yxBbOh2yfSInrfEpxJ5gOJw9C8okQU1USAz2mPjuoU="
   },
   "merkuro": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/merkuro-26.04.3.tar.xz",
-    "hash": "sha256-E21j7NQYBWnlArcf1aw/gVTuAVq9ZcD0BaA1F1wax/A="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/merkuro-26.08.0.tar.xz",
+    "hash": "sha256-QfaA+LzWHsbiNAyJlRNzYi2R+sOq7I2eamtXdD4NZl0="
   },
   "messagelib": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/messagelib-26.04.3.tar.xz",
-    "hash": "sha256-RbbnyTO8Y2iOv6ZDp1x/C42CdXepd7WXkx2a+bu8wc8="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/messagelib-26.08.0.tar.xz",
+    "hash": "sha256-oPSLhuiZX0mwTcBFj2t7oOo1zRxFLusZ9Irv8Buo9Tc="
   },
   "mimetreeparser": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/mimetreeparser-26.04.3.tar.xz",
-    "hash": "sha256-iHUEKTEOncYOH5Ytydfljhk26HjbVKpBy39cS0/FJNw="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/mimetreeparser-26.08.0.tar.xz",
+    "hash": "sha256-PD2ljQPXicH2eoPC9hjPsNIVOhbGfyOllAnySq31Xh4="
   },
   "minuet": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/minuet-26.04.3.tar.xz",
-    "hash": "sha256-L9vCH4AJAnQYG++ACxXmw1g8U1dowaWmapsAQX9kYrE="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/minuet-26.08.0.tar.xz",
+    "hash": "sha256-CyNSs0XVoH86iz9WbghKDDh9uvpi312gQW4pKpEbobY="
   },
   "neochat": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/neochat-26.04.3.tar.xz",
-    "hash": "sha256-eBMQaHi95ShvRcAFZHBIIXsuRkRMisLvdkgKLeiOfw8="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/neochat-26.08.0.tar.xz",
+    "hash": "sha256-/DCVLGnljAm7xwnDXYvFkEvFofy4I/8zBha6VbX8Bcc="
   },
   "okular": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/okular-26.04.3.tar.xz",
-    "hash": "sha256-puSlcazTtwu2fuxHaDSwCfcQVAt5MJH1H3B7U7b6y8o="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/okular-26.08.0.tar.xz",
+    "hash": "sha256-I16Odh+Um4GVNYLj/25FuIMtDVUbcb0bUJjBrWY1EeQ="
   },
   "palapeli": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/palapeli-26.04.3.tar.xz",
-    "hash": "sha256-Tm1njPjdOGbIKa4AbQG9B/LgRcA/VncifS4g/XuGrQU="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/palapeli-26.08.0.tar.xz",
+    "hash": "sha256-qtoPzp68n8v/g1xKkOLzHZVfyQMNARkyzs+OOAsEs3Q="
   },
   "parley": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/parley-26.04.3.tar.xz",
-    "hash": "sha256-zsu7Ew7yA7O8U7dYuwY1tMmEOpFAVtcmhVTjaTxYnLw="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/parley-26.08.0.tar.xz",
+    "hash": "sha256-0cO3owlhgeZpxgrZi3s10IzRapu8dCR4HkfaeMr7D2I="
   },
   "partitionmanager": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/partitionmanager-26.04.3.tar.xz",
-    "hash": "sha256-4TrzXivHmR1Af3Cr3ELDq3o3ibKLsC4kGubO54mID20="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/partitionmanager-26.08.0.tar.xz",
+    "hash": "sha256-znIoLvqKj99bl7NY5Ajbqo8yainQx5L/fPjm2oBVPtY="
   },
   "picmi": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/picmi-26.04.3.tar.xz",
-    "hash": "sha256-KDcJFWI8co/IUZf/3KGMig2SuvN1h2VJ8s5pk7i3KKI="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/picmi-26.08.0.tar.xz",
+    "hash": "sha256-MNBIxXLNbbDgpOS3sWIj6u5Six6WqwO5X6Z3IQ9koeY="
   },
   "pim-data-exporter": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/pim-data-exporter-26.04.3.tar.xz",
-    "hash": "sha256-LA7PuIMmf1wY/d4lTHcCwo+7XFedJjO/Yiwt5tUMlWA="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/pim-data-exporter-26.08.0.tar.xz",
+    "hash": "sha256-7c+rbImPQnjbPx2GEs608IteTeym0u2FNS5AgyWJJZg="
   },
   "pim-sieve-editor": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/pim-sieve-editor-26.04.3.tar.xz",
-    "hash": "sha256-Ts0ldK3LiV/5AheLs/ZuAjPiSa87i88SkgG7JakxybY="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/pim-sieve-editor-26.08.0.tar.xz",
+    "hash": "sha256-H8sY0pAZGmb0/sSWY14vyrPF9HWQvLtfm3gpsl1HZGk="
   },
   "pimcommon": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/pimcommon-26.04.3.tar.xz",
-    "hash": "sha256-KgSm4lFNmN6pd+u0xvCRymu5lAQTbL7gAR8Z/7cRss8="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/pimcommon-26.08.0.tar.xz",
+    "hash": "sha256-wTfqTlf1yvmSa9KevTimHEev/v0+GdkhSZwrpgz47cc="
   },
   "plasma-camera": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/plasma-camera-26.04.3.tar.xz",
-    "hash": "sha256-RLjyAzpa7Ul4uL3AFXsIyDMvt5AGQke+tKppSc3QD+k="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/plasma-camera-26.08.0.tar.xz",
+    "hash": "sha256-is9uqg+l/6zY8pbZQqK9SprAeWT6jWn9ALXbBywdcCM="
   },
   "plasma-phonebook": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/plasma-phonebook-26.04.3.tar.xz",
-    "hash": "sha256-DOm2F4iU67Scv+2uumPCHh4n3ggR4D3a1Xw+ecy3xzA="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/plasma-phonebook-26.08.0.tar.xz",
+    "hash": "sha256-kgEVvEw67W06E7vtih1csp+o6iNgn+kHZQLl4OOxbQc="
   },
   "plasma-settings": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/plasma-settings-26.04.3.tar.xz",
-    "hash": "sha256-WYpfjyh4UUjH5SeAI5gBFmDb1y4cTFYo0pFnkGnQBTA="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/plasma-settings-26.08.0.tar.xz",
+    "hash": "sha256-7i6RO7shF7skrrz2DAVC0fnfPy9IwT5UY9ks5Lj0XtE="
   },
   "plasmatube": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/plasmatube-26.04.3.tar.xz",
-    "hash": "sha256-kamX5A98Idou0IEFDN3osAdiZie40ddMIK1rihfhpZc="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/plasmatube-26.08.0.tar.xz",
+    "hash": "sha256-snwWeOvRny9ez0ayUxdWJmmcPp6rxFfhCvSHyMfgThk="
   },
   "poxml": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/poxml-26.04.3.tar.xz",
-    "hash": "sha256-w7PJcZ1Q5N3oH2fnXOI27xW56BGHII87OERwfM52xEg="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/poxml-26.08.0.tar.xz",
+    "hash": "sha256-vJSwbIvS6ESJwJu5LdmtlLv05dg/VwfAYlzVq4GoNx8="
   },
   "qmlkonsole": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/qmlkonsole-26.04.3.tar.xz",
-    "hash": "sha256-oK450RwMes0etcyk6jTkQO1Zr3xXD/lmTTqvjStShQA="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/qmlkonsole-26.08.0.tar.xz",
+    "hash": "sha256-VaDRSOtzX+4+9seXYjGY/eFddBWY3f5sSjwSKopty2o="
   },
   "qrca": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/qrca-26.04.3.tar.xz",
-    "hash": "sha256-1n0vo7ptlu9z4DNczZlmHGzUeemb/8Hjsh3bI6whFI4="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/qrca-26.08.0.tar.xz",
+    "hash": "sha256-Nn9hW7iCo+JQf7WS4zO1EAI9Iz0/tnEToFKbv5fncMw="
   },
   "rocs": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/rocs-26.04.3.tar.xz",
-    "hash": "sha256-YDt4OC/uFk3SDqKwMZ7GjOcFVscgqMCQCs3bMVipHd4="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/rocs-26.08.0.tar.xz",
+    "hash": "sha256-rJI/IeQjwGP2tfp32KIWR8g/Tal8WREHd0IMxwabErM="
   },
   "signon-kwallet-extension": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/signon-kwallet-extension-26.04.3.tar.xz",
-    "hash": "sha256-MpvZvFBQTra9fUMffbZyUoeDJVDWD3GJ740CAQknU8c="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/signon-kwallet-extension-26.08.0.tar.xz",
+    "hash": "sha256-rY6lpOQM5/JIHGlP9EgiuJq1cnRsSmpVKgA5BB4uqdc="
   },
   "skanlite": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/skanlite-26.04.3.tar.xz",
-    "hash": "sha256-2sdXRRtDAZKgDu96kKrRT15Z2UYOn/X7FikiykdANBc="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/skanlite-26.08.0.tar.xz",
+    "hash": "sha256-Pa4T24qMKAp/xjKxgD+ilY8ywBu0HRnahuwmqKqMfzA="
   },
   "skanpage": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/skanpage-26.04.3.tar.xz",
-    "hash": "sha256-fkenR4d+6J1Qbv0wdNOShwuRcXSbe6YPWsof0a1UJKI="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/skanpage-26.08.0.tar.xz",
+    "hash": "sha256-puARae5w9yhyDN9zMsYDgMKeC80iZdFOz/hXVBfXjy4="
   },
   "skladnik": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/skladnik-26.04.3.tar.xz",
-    "hash": "sha256-YrfxqDG9UMriUTdNsv6bwY4og1zIPX9iAiaPx5C4vLc="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/skladnik-26.08.0.tar.xz",
+    "hash": "sha256-bSin2aXr3hloXUnOoiRoshEcgiuVEkjp4cCgXOcu2M8="
   },
   "step": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/step-26.04.3.tar.xz",
-    "hash": "sha256-N6vDjX8ZMYQtK5EO4o+HiLQNigIakmxKG5t/Cu3QX6Q="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/step-26.08.0.tar.xz",
+    "hash": "sha256-2JBhtm1SV0zSrSVL47/lkk74roxtwaOAdm+eH3ms5RY="
   },
   "svgpart": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/svgpart-26.04.3.tar.xz",
-    "hash": "sha256-+8aNzfkQcxatJhJtisKts4Lk7muMAYT+sTAGhsOpxwI="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/svgpart-26.08.0.tar.xz",
+    "hash": "sha256-o+uWXTgmxpBGE75HRhhHxownB8Rg+qYnTrR7uhVX/go="
   },
   "sweeper": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/sweeper-26.04.3.tar.xz",
-    "hash": "sha256-edr+IU58oSVuz8SrUdE9tGLddzbMZW2kCCLrALxyl80="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/sweeper-26.08.0.tar.xz",
+    "hash": "sha256-jCmi87OjLh7XJ3k0jBm1Cbj8PHlM/Nxq9Tg/Iq/jGJA="
   },
   "telly-skout": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/telly-skout-26.04.3.tar.xz",
-    "hash": "sha256-p3WlqmbTJlZihFButp6T6LUdrWPyt7VhQ9BlKZWFo4U="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/telly-skout-26.08.0.tar.xz",
+    "hash": "sha256-epg3ocogy1UgEQdSv78sjKAPpfmonth/iYk2VuAwVBE="
   },
   "tokodon": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/tokodon-26.04.3.tar.xz",
-    "hash": "sha256-ecPqOQL/8gcF4/zaEE8Z9bDBuUx1Gg/umVBo8X/iUk8="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/tokodon-26.08.0.tar.xz",
+    "hash": "sha256-AcQuJegqAOuIoE7vk+ckoOT5rmAohtQxLCW+ApXk/DI="
   },
   "umbrello": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/umbrello-26.04.3.tar.xz",
-    "hash": "sha256-SPxi7bWL88Zcxdiej9SSf0QZAqFj5HpV/xttS37UDVY="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/umbrello-26.08.0.tar.xz",
+    "hash": "sha256-+p5PI185xpd6PgNNlb4ti2rzZl5jl0dK680bJE2fC/o="
   },
   "yakuake": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/yakuake-26.04.3.tar.xz",
-    "hash": "sha256-7VZ2pl7Znle3v9c/vTH5Pn9ajU3FRVHTwqZmj3i1tbI="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/yakuake-26.08.0.tar.xz",
+    "hash": "sha256-fOcHqjYJoxi9ZVM7P8Coy8sXEzcqi3ab8Jh29RZSaG4="
   },
   "zanshin": {
-    "version": "26.04.3",
-    "url": "mirror://kde/stable/release-service/26.04.3/src/zanshin-26.04.3.tar.xz",
-    "hash": "sha256-qAXpoguCQMVS6j19FYZBkDe/Q6q5Q6sc1I8Aw7Xcl5I="
+    "version": "26.08.0",
+    "url": "mirror://kde/stable/release-service/26.08.0/src/zanshin-26.08.0.tar.xz",
+    "hash": "sha256-RJJduM6dVaoLmhI8FqDksIdDJ0zGCxDF+B6vNmN9xIg="
   }
 }
\ No newline at end of file
diff --git a/pkgs/kde/misc/alpaka/default.nix b/pkgs/kde/misc/alpaka/default.nix
index a19a4ac91836..c82f12c93bb1 100644
--- a/pkgs/kde/misc/alpaka/default.nix
+++ b/pkgs/kde/misc/alpaka/default.nix
@@ -5,14 +5,14 @@
 }:
 mkKdeDerivation {
   pname = "alpaka";
-  version = "0-unstable-2024-02-27";
+  version = "0-unstable-2026-07-28";
 
   src = fetchFromGitLab {
     domain = "invent.kde.org";
     owner = "utilities";
     repo = "alpaka";
-    rev = "64ef70f062920e2d62b5a9337485ccbf0eb86b97";
-    hash = "sha256-YDn86+byjvCK525EQsGTCKf88Ovhvii848nTJHGP1bg=";
+    rev = "443f7f923e9512a3aa765d68bbe7da04d25adb47";
+    hash = "sha256-ovKP/yMZPmZ1YCQHwQwNqded0o0z67Ub+1RrPnd99XU=";
   };
 
   meta.license = with lib.licenses; [
