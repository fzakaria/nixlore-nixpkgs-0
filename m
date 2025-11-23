From: "Mostly Void" <7rat13@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cronopete: init at 4.18.0
Date: Sun, 23 Nov 2025 15:20:23 +0000
Message-ID: <464297.patch.04a9e2a2d623@nixpkgs.nixlore.dev>
In-Reply-To: <464297@nixpkgs.nixlore.dev>
References: <464297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464297/commits/04a9e2a2d62341cfce104f57fe56130d4758a23a
X-GitHub-Login: jmastr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Julian Strobl <jmastr@mailbox.org>
---
 .../cr/cronopete/fix-hardcoded-paths.patch    | 28 ++++++
 pkgs/by-name/cr/cronopete/package.nix         | 97 +++++++++++++++++++
 2 files changed, 125 insertions(+)
 create mode 100644 pkgs/by-name/cr/cronopete/fix-hardcoded-paths.patch
 create mode 100644 pkgs/by-name/cr/cronopete/package.nix

diff --git a/pkgs/by-name/cr/cronopete/fix-hardcoded-paths.patch b/pkgs/by-name/cr/cronopete/fix-hardcoded-paths.patch
new file mode 100644
index 000000000000..e34898fc0913
--- /dev/null
+++ b/pkgs/by-name/cr/cronopete/fix-hardcoded-paths.patch
@@ -0,0 +1,28 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index ae90d4e..1f658fd 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -56,10 +56,6 @@ set(MODULES_TO_CHECK ${MODULES_TO_CHECK} udisks2)
+ 
+ pkg_check_modules(DEPS REQUIRED ${MODULES_TO_CHECK})
+ 
+-if ( (NOT EXISTS "/usr/bin/rsync"))
+-	message(FATAL_ERROR "Can't find any of the files /usr/bin/rsync")
+-endif()
+-
+ find_program ( WHERE_gtk_update_icon_cache gtk-update-icon-cache )
+ if ( NOT WHERE_gtk_update_icon_cache )
+ 	find_program ( WHERE_gtk_update_icon_cache gtk-update-icon-cache.3.0 )
+diff --git a/data/CMakeLists.txt b/data/CMakeLists.txt
+index a73a639..b57bcee 100644
+--- a/data/CMakeLists.txt
++++ b/data/CMakeLists.txt
+@@ -6,7 +6,7 @@ install(PROGRAMS ${CMAKE_CURRENT_SOURCE_DIR}/cronopete_restore.sh DESTINATION ${
+ install(FILES ${CMAKE_CURRENT_SOURCE_DIR}/cronopete_preferences.desktop DESTINATION ${CMAKE_INSTALL_DATAROOTDIR}/applications/ )
+ install(FILES ${CMAKE_CURRENT_SOURCE_DIR}/cronopete_restore.desktop DESTINATION ${CMAKE_INSTALL_DATAROOTDIR}/applications/ )
+ if( NOT ( ${CMAKE_INSTALL_PREFIX} MATCHES "^/home/" ) )
+-	install(FILES ${CMAKE_CURRENT_SOURCE_DIR}/cronopete.desktop DESTINATION /etc/xdg/autostart/ )
++	install(FILES ${CMAKE_CURRENT_SOURCE_DIR}/cronopete.desktop DESTINATION ${CMAKE_INSTALL_PREFIX}/share/applications)
+ else()
+ 	MESSAGE(STATUS "[33mAutostart file data/cronopete.desktop will not be installed. You must create your own .desktop file and put it at ~/.config/autostart[39m")
+ endif()
diff --git a/pkgs/by-name/cr/cronopete/package.nix b/pkgs/by-name/cr/cronopete/package.nix
new file mode 100644
index 000000000000..05168065eb35
--- /dev/null
+++ b/pkgs/by-name/cr/cronopete/package.nix
@@ -0,0 +1,97 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  cmake,
+  meson,
+  ninja,
+  pkg-config,
+
+  cairo,
+  gdk-pixbuf,
+  gobject-introspection,
+  gtk3,
+  libXdmcp,
+  libXtst,
+  libayatana-appindicator,
+  libdatrie,
+  libepoxy,
+  libgee,
+  libnotify,
+  libselinux,
+  libsepol,
+  libthai,
+  libxkbcommon,
+  pango,
+  pcre,
+  pcre2,
+  udisks,
+  util-linuxMinimal,
+  rsync,
+  vala,
+  wrapGAppsHook4,
+  makeWrapper,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "cronopete";
+  version = "4.18.0";
+
+  src = fetchFromGitLab {
+    owner = "rastersoft";
+    repo = "cronopete";
+    tag = finalAttrs.version;
+    hash = "sha256-UCYewGxPYq7oZGJ/NZC+rTygGy2+8xNsUBPS7h6+8pE=";
+  };
+
+  patches = [
+    ./fix-hardcoded-paths.patch
+  ];
+
+  strictDeps = true;
+
+  buildInputs = [
+    cairo
+    gdk-pixbuf
+    gtk3
+    udisks
+    gobject-introspection
+    libnotify
+    pango
+    libayatana-appindicator
+    libgee
+    pcre2
+    util-linuxMinimal # provides libmount
+    libselinux
+    libsepol
+    pcre
+    libthai
+    libdatrie
+    libXdmcp
+    libxkbcommon
+    libepoxy
+    libXtst
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    meson
+    ninja
+    pkg-config
+    vala
+    makeWrapper
+    wrapGAppsHook4
+  ];
+
+  postInstall = ''
+    wrapProgram $out/bin/cronopete --prefix PATH : ${lib.makeBinPath [ rsync ]}
+  '';
+
+  meta = {
+    description = "An Apple's TimeMachine clone for Linux";
+    homepage = "https://gitlab.com/rastersoft/cronopete";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ dit7ya ];
+    mainProgram = "cronopete";
+  };
+})
