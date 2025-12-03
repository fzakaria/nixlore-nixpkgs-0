From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] httpraqt: migrate to by-name
Date: Wed, 03 Dec 2025 23:54:33 +0000
Message-ID: <467648.patch.2a64d8e712fd@nixpkgs.nixlore.dev>
In-Reply-To: <467648@nixpkgs.nixlore.dev>
References: <467648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467648/commits/2a64d8e712fd983fab61b1b5f07329e3dda41f43
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ht/httraqt/package.nix | 64 +++++++++++++++++++++++++++++
 pkgs/tools/backup/httrack/qt.nix    | 64 -----------------------------
 pkgs/top-level/all-packages.nix     |  2 -
 3 files changed, 64 insertions(+), 66 deletions(-)
 create mode 100644 pkgs/by-name/ht/httraqt/package.nix
 delete mode 100644 pkgs/tools/backup/httrack/qt.nix

diff --git a/pkgs/by-name/ht/httraqt/package.nix b/pkgs/by-name/ht/httraqt/package.nix
new file mode 100644
index 000000000000..3d78d877600c
--- /dev/null
+++ b/pkgs/by-name/ht/httraqt/package.nix
@@ -0,0 +1,64 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  cmake,
+  pkg-config,
+  httrack,
+  libsForQt5,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "httraqt";
+  version = "1.4.9";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/httraqt/${finalAttrs.pname}-${finalAttrs.version}.tar.gz";
+    sha256 = "0pjxqnqchpbla4xiq4rklc06484n46cpahnjy03n9rghwwcad25b";
+  };
+
+  buildInputs = [
+    httrack
+    libsForQt5.qtbase
+    libsForQt5.qtmultimedia
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    libsForQt5.wrapQtAppsHook
+  ];
+
+  prePatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "CMAKE_MINIMUM_REQUIRED(VERSION 2.6 FATAL_ERROR)" \
+        "CMAKE_MINIMUM_REQUIRED(VERSION 3.10 FATAL_ERROR)" \
+      --replace-fail "CMAKE_POLICY(SET CMP0003 OLD)" "" \
+      --replace-fail "CMAKE_POLICY(SET CMP0015 OLD)" ""
+
+    substituteInPlace cmake/HTTRAQTFindHttrack.cmake \
+      --replace-fail /usr/include/httrack/ ${httrack}/include/httrack/
+
+    substituteInPlace distribution/posix/CMakeLists.txt \
+      --replace-fail /usr/share $out/share
+
+    substituteInPlace desktop/httraqt.desktop \
+      --replace-fail Exec=httraqt Exec=$out/bin/httraqt
+
+    substituteInPlace sources/main/httraqt.cpp \
+      --replace-fail /usr/share/httraqt/ $out/share/httraqt
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    broken = stdenv.hostPlatform.isDarwin;
+    description = "Easy-to-use offline browser / website mirroring utility - QT frontend";
+    mainProgram = "httraqt";
+    homepage = "https://httraqt.sourceforge.net";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ peterhoeg ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/tools/backup/httrack/qt.nix b/pkgs/tools/backup/httrack/qt.nix
deleted file mode 100644
index 389ef9ad734d..000000000000
--- a/pkgs/tools/backup/httrack/qt.nix
+++ /dev/null
@@ -1,64 +0,0 @@
-{
-  stdenv,
-  mkDerivation,
-  lib,
-  fetchurl,
-  cmake,
-  pkg-config,
-  makeWrapper,
-  httrack,
-  qtbase,
-  qtmultimedia,
-}:
-
-mkDerivation rec {
-  pname = "httraqt";
-  version = "1.4.9";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/httraqt/${pname}-${version}.tar.gz";
-    sha256 = "0pjxqnqchpbla4xiq4rklc06484n46cpahnjy03n9rghwwcad25b";
-  };
-
-  buildInputs = [
-    httrack
-    qtbase
-    qtmultimedia
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    makeWrapper
-    pkg-config
-  ];
-
-  prePatch = ''
-    substituteInPlace CMakeLists.txt \
-      --replace-fail "CMAKE_MINIMUM_REQUIRED(VERSION 2.6 FATAL_ERROR)" \
-        "CMAKE_MINIMUM_REQUIRED(VERSION 3.10 FATAL_ERROR)" \
-      --replace-fail "CMAKE_POLICY(SET CMP0003 OLD)" "" \
-      --replace-fail "CMAKE_POLICY(SET CMP0015 OLD)" ""
-
-    substituteInPlace cmake/HTTRAQTFindHttrack.cmake \
-      --replace /usr/include/httrack/ ${httrack}/include/httrack/
-
-    substituteInPlace distribution/posix/CMakeLists.txt \
-      --replace /usr/share $out/share
-
-    substituteInPlace desktop/httraqt.desktop \
-      --replace Exec=httraqt Exec=$out/bin/httraqt
-
-    substituteInPlace sources/main/httraqt.cpp \
-      --replace /usr/share/httraqt/ $out/share/httraqt
-  '';
-
-  meta = with lib; {
-    broken = stdenv.hostPlatform.isDarwin;
-    description = "Easy-to-use offline browser / website mirroring utility - QT frontend";
-    mainProgram = "httraqt";
-    homepage = "http://www.httrack.com";
-    license = licenses.gpl3;
-    maintainers = with maintainers; [ peterhoeg ];
-    platforms = with platforms; unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0ff2404eb4ca..52cb34987a0c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14261,8 +14261,6 @@ with pkgs;
 
   dartHooks = recurseIntoAttrs (callPackage ../build-support/dart/build-dart-application/hooks { });
 
-  httraqt = libsForQt5.callPackage ../tools/backup/httrack/qt.nix { };
-
   inherit (callPackage ../applications/networking/instant-messengers/discord { })
     discord
     discord-ptb
