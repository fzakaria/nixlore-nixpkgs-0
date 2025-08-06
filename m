From: "linsui" <36977733+linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] jami: use md4c, html-tidy, hunspell and zxing-cpp from nixpkgs
Date: Wed, 06 Aug 2025 14:41:36 +0000
Message-ID: <431474.patch.225cbfd411d3@nixpkgs.nixlore.dev>
In-Reply-To: <431474@nixpkgs.nixlore.dev>
References: <431474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431474/commits/225cbfd411d3082eb59052653af1628db10f810f
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/jami/default.nix     | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/applications/networking/instant-messengers/jami/default.nix b/pkgs/applications/networking/instant-messengers/jami/default.nix
index 9dbc67d77a4f..26ca498f87ba 100644
--- a/pkgs/applications/networking/instant-messengers/jami/default.nix
+++ b/pkgs/applications/networking/instant-messengers/jami/default.nix
@@ -45,6 +45,9 @@
   qttools, # for translations
   wrapQtAppsHook,
   libnotify,
+  md4c,
+  html-tidy,
+  hunspell,
   qt5compat,
   qtbase,
   qtdeclarative,
@@ -56,6 +59,7 @@
   qtwebengine,
   qtwebchannel,
   wrapGAppsHook3,
+  zxing-cpp,
   withWebengine ? true,
 
   # for pjsip
@@ -241,6 +245,8 @@ stdenv.mkDerivation rec {
     sed -i -e '/GIT_REPOSITORY/,+1c SOURCE_DIR ''${CMAKE_CURRENT_SOURCE_DIR}/qwindowkit' extras/build/cmake/contrib_tools.cmake
     sed -i -e 's/if(DISTRO_NEEDS_QMSETUP_PATCH)/if(TRUE)/' CMakeLists.txt
     cp -R --no-preserve=mode,ownership ${qwindowkit-src} qwindowkit
+    substituteInPlace CMakeLists.txt \
+      --replace-fail 'add_subdirectory(3rdparty/zxing-cpp EXCLUDE_FROM_ALL)' 'find_package(ZXing)'
   '';
 
   preConfigure = ''
@@ -265,7 +271,10 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     ffmpeg_6
+    html-tidy
+    hunspell
     libnotify
+    md4c
     networkmanager
     qtbase
     qt5compat
@@ -276,6 +285,7 @@ stdenv.mkDerivation rec {
     qtpositioning
     qtsvg
     qtwebchannel
+    zxing-cpp
   ]
   ++ lib.optionals withWebengine [ qtwebengine ];
 
