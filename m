From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] x2gokdriveclient: migrate to pkgs/by-name
Date: Sat, 30 May 2026 14:11:12 +0000
Message-ID: <525967.patch.fef158bc4224@nixpkgs.nixlore.dev>
In-Reply-To: <525967@nixpkgs.nixlore.dev>
References: <525967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525967/commits/fef158bc4224b13d873482bd98ca9a331a558ab9
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../remote/x2gokdriveclient/default.nix       | 78 -------------------
 pkgs/by-name/x2/x2gokdriveclient/package.nix  | 74 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 74 insertions(+), 80 deletions(-)
 delete mode 100644 pkgs/applications/networking/remote/x2gokdriveclient/default.nix
 create mode 100644 pkgs/by-name/x2/x2gokdriveclient/package.nix

diff --git a/pkgs/applications/networking/remote/x2gokdriveclient/default.nix b/pkgs/applications/networking/remote/x2gokdriveclient/default.nix
deleted file mode 100644
index 162f0fe8c8b7..000000000000
--- a/pkgs/applications/networking/remote/x2gokdriveclient/default.nix
+++ /dev/null
@@ -1,78 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchgit,
-  qt5,
-  qtbase,
-  qtx11extras,
-  qttools,
-  zlib,
-  gnumake,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "x2gokdriveclient";
-  version = "0.0.0.1-unstable-2024-09-10";
-
-  src = fetchgit {
-    #url = "https://code.x2go.org/git/x2gokdriveclient.git";
-
-    # in reference to https://github.com/NixOS/nixpkgs/tree/master/pkgs#sources
-    # I am aware that this is bad practice. The HTTPS url above responds with a 500 and is hopelessly
-    # overloaded. the X2Go project doesn't seem to maintain a good and healthy code repository on github
-    # either.
-    url = "git://code.x2go.org/x2gokdriveclient.git";
-    rev = "ed53784a236ef4fe00adce726be492c4bf227d73";
-    hash = "sha256-hWPM0bye4I34T7y2ipZOULY2+ehVanmTj4V80+lc+iw=";
-  };
-
-  buildInputs = [
-    qtbase
-    qtx11extras
-    qttools
-    zlib
-  ];
-
-  nativeBuildInputs = [
-    qt5.wrapQtAppsHook
-  ];
-
-  postPatch = ''
-    substituteInPlace Makefile \
-      --replace-fail "SHELL=/bin/bash" "SHELL=$SHELL" \
-      --replace-fail "MAKEOVERRIDES" "NOMAKEOVERRIDES " \
-      --replace-fail ".MAKEFLAGS" ".NOFLAGS " \
-      --replace-fail "qmake" "${qtbase.dev}/bin/qmake" \
-      --replace-fail "-o root -g root" ""
-    substituteInPlace \
-      VERSION.x2gokdriveclient \
-      x2gokdriveclient.spec \
-      man/man1/x2gokdriveclient.1 \
-      --replace-fail "0.0.0.2" "${finalAttrs.version}"
-  '';
-
-  makeFlags = [
-    "PREFIX=$(out)"
-    "ETCDIR=$(out)/etc"
-    "build_client"
-    "build_man"
-  ];
-
-  installTargets = [
-    "install_client"
-    "install_man"
-  ];
-
-  qtWrapperArgs = [
-    "--set QT_QPA_PLATFORM xcb"
-  ];
-
-  meta = {
-    description = "Graphical NoMachine NX3 remote desktop client (KDrive client)";
-    mainProgram = "x2gokdriveclient";
-    homepage = "https://x2go.org/";
-    maintainers = with lib.maintainers; [ juliabru ];
-    license = lib.licenses.gpl3;
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/by-name/x2/x2gokdriveclient/package.nix b/pkgs/by-name/x2/x2gokdriveclient/package.nix
new file mode 100644
index 000000000000..e339c39a3a21
--- /dev/null
+++ b/pkgs/by-name/x2/x2gokdriveclient/package.nix
@@ -0,0 +1,74 @@
+{
+  stdenv,
+  lib,
+  fetchgit,
+  qt5,
+  zlib,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "x2gokdriveclient";
+  version = "0.0.0.1-unstable-2024-09-10";
+
+  src = fetchgit {
+    #url = "https://code.x2go.org/git/x2gokdriveclient.git";
+
+    # in reference to https://github.com/NixOS/nixpkgs/tree/master/pkgs#sources
+    # I am aware that this is bad practice. The HTTPS url above responds with a 500 and is hopelessly
+    # overloaded. the X2Go project doesn't seem to maintain a good and healthy code repository on github
+    # either.
+    url = "git://code.x2go.org/x2gokdriveclient.git";
+    rev = "ed53784a236ef4fe00adce726be492c4bf227d73";
+    hash = "sha256-hWPM0bye4I34T7y2ipZOULY2+ehVanmTj4V80+lc+iw=";
+  };
+
+  buildInputs = [
+    qt5.qtbase
+    qt5.qtx11extras
+    qt5.qttools
+    zlib
+  ];
+
+  nativeBuildInputs = [
+    qt5.wrapQtAppsHook
+  ];
+
+  postPatch = ''
+    substituteInPlace Makefile \
+      --replace-fail "SHELL=/bin/bash" "SHELL=$SHELL" \
+      --replace-fail "MAKEOVERRIDES" "NOMAKEOVERRIDES " \
+      --replace-fail ".MAKEFLAGS" ".NOFLAGS " \
+      --replace-fail "qmake" "${qt5.qtbase.dev}/bin/qmake" \
+      --replace-fail "-o root -g root" ""
+    substituteInPlace \
+      VERSION.x2gokdriveclient \
+      x2gokdriveclient.spec \
+      man/man1/x2gokdriveclient.1 \
+      --replace-fail "0.0.0.2" "${finalAttrs.version}"
+  '';
+
+  makeFlags = [
+    "PREFIX=$(out)"
+    "ETCDIR=$(out)/etc"
+    "build_client"
+    "build_man"
+  ];
+
+  installTargets = [
+    "install_client"
+    "install_man"
+  ];
+
+  qtWrapperArgs = [
+    "--set QT_QPA_PLATFORM xcb"
+  ];
+
+  meta = {
+    description = "Graphical NoMachine NX3 remote desktop client (KDrive client)";
+    mainProgram = "x2gokdriveclient";
+    homepage = "https://x2go.org/";
+    maintainers = with lib.maintainers; [ juliabru ];
+    license = lib.licenses.gpl3;
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8d0e11e21108..89e71edf7bca 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10340,8 +10340,6 @@ with pkgs;
 
   wrapThunderbird = callPackage ../applications/networking/mailreaders/thunderbird/wrapper.nix { };
 
-  x2gokdriveclient = libsForQt5.callPackage ../applications/networking/remote/x2gokdriveclient { };
-
   x32edit = callPackage ../applications/audio/midas/x32edit.nix { };
 
   kodiPackages = recurseIntoAttrs (kodi.packages);
