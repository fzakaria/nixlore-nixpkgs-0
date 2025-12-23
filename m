From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] xfce4-dev-tools: Move to top-level
Date: Tue, 23 Dec 2025 14:18:55 +0000
Message-ID: <473588.patch.d70f91bff4eb@nixpkgs.nixlore.dev>
In-Reply-To: <473588@nixpkgs.nixlore.dev>
References: <473588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473588/commits/d70f91bff4ebd078d034c56beb60e7a9793fe31c
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/hooks/xfce4-dev-tools.section.md          |  2 +-
 .../li/lightdm-gtk-greeter/package.nix        |  4 +-
 pkgs/by-name/pr/pragha/package.nix            |  3 +-
 pkgs/by-name/xf/xfce4-dev-tools/package.nix   | 76 +++++++++++++++++++
 pkgs/by-name/xf/xfce4-dev-tools/setup-hook.sh |  8 ++
 .../xfce/core/xfce4-dev-tools/default.nix     | 76 -------------------
 .../xfce/core/xfce4-dev-tools/setup-hook.sh   |  8 --
 pkgs/desktops/xfce/default.nix                |  6 +-
 8 files changed, 93 insertions(+), 90 deletions(-)
 create mode 100644 pkgs/by-name/xf/xfce4-dev-tools/package.nix
 create mode 100644 pkgs/by-name/xf/xfce4-dev-tools/setup-hook.sh
 delete mode 100644 pkgs/desktops/xfce/core/xfce4-dev-tools/default.nix
 delete mode 100644 pkgs/desktops/xfce/core/xfce4-dev-tools/setup-hook.sh

diff --git a/doc/hooks/xfce4-dev-tools.section.md b/doc/hooks/xfce4-dev-tools.section.md
index 6c0d54a0b005..a18295f4db67 100644
--- a/doc/hooks/xfce4-dev-tools.section.md
+++ b/doc/hooks/xfce4-dev-tools.section.md
@@ -1,4 +1,4 @@
-# `xfce.xfce4-dev-tools` {#xfce4-dev-tools}
+# `xfce4-dev-tools` {#xfce4-dev-tools}
 
 This setup hook attempts to run `xdt-autogen` in `xdtAutogenPhase`, which is part of `preConfigurePhases`.
 
diff --git a/pkgs/by-name/li/lightdm-gtk-greeter/package.nix b/pkgs/by-name/li/lightdm-gtk-greeter/package.nix
index b6b62599d139..1279d447353a 100644
--- a/pkgs/by-name/li/lightdm-gtk-greeter/package.nix
+++ b/pkgs/by-name/li/lightdm-gtk-greeter/package.nix
@@ -9,7 +9,7 @@
   linkFarm,
   wrapGAppsHook3,
   gtk3,
-  xfce,
+  xfce4-dev-tools,
   at-spi2-core,
   librsvg,
   hicolor-icon-theme,
@@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     pkg-config
     intltool
-    xfce.xfce4-dev-tools
+    xfce4-dev-tools
     wrapGAppsHook3
   ];
 
diff --git a/pkgs/by-name/pr/pragha/package.nix b/pkgs/by-name/pr/pragha/package.nix
index 067359851eb7..5e92f657a67f 100644
--- a/pkgs/by-name/pr/pragha/package.nix
+++ b/pkgs/by-name/pr/pragha/package.nix
@@ -35,6 +35,7 @@
   libmtp,
   withMtp ? false, # experimental
   xfce,
+  xfce4-dev-tools,
   withXfce4ui ? false,
   totem-pl-parser,
   withTotemPlParser ? false,
@@ -59,7 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     intltool
     pkg-config
-    xfce.xfce4-dev-tools
+    xfce4-dev-tools
     desktop-file-utils
     installShellFiles
     libsForQt5.wrapQtAppsHook
diff --git a/pkgs/by-name/xf/xfce4-dev-tools/package.nix b/pkgs/by-name/xf/xfce4-dev-tools/package.nix
new file mode 100644
index 000000000000..aeca6fa97280
--- /dev/null
+++ b/pkgs/by-name/xf/xfce4-dev-tools/package.nix
@@ -0,0 +1,76 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitLab,
+  autoreconfHook,
+  docbook_xsl,
+  libxslt,
+  meson,
+  pkg-config,
+  wrapGAppsHook3,
+  python3,
+  autoconf,
+  automake,
+  glib,
+  gtk-doc,
+  libtool,
+  intltool,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xfce4-dev-tools";
+  version = "4.20.0";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.xfce.org";
+    owner = "xfce";
+    repo = "xfce4-dev-tools";
+    rev = "xfce4-dev-tools-${finalAttrs.version}";
+    hash = "sha256-eUfNa/9ksLCKtVwBRtHaVl7Yl95tukUaDdoLNfeR+Ew=";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    docbook_xsl
+    libxslt # for xsltproc
+    # x-d-t itself is not a meson project, but the xfce-do-release script wants
+    # `meson rewrite kwargs`, thus this is checked by `AC_CHECK_PROGS`.
+    meson
+    pkg-config
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    python3 # for xdt-gen-visibility
+  ];
+
+  propagatedBuildInputs = [
+    autoconf
+    automake
+    glib
+    gtk-doc
+    intltool
+    libtool
+  ];
+
+  dontUseMesonConfigure = true;
+  configureFlags = [ "--enable-maintainer-mode" ];
+
+  enableParallelBuilding = true;
+
+  setupHook = ./setup-hook.sh;
+
+  passthru.updateScript = gitUpdater {
+    rev-prefix = "xfce4-dev-tools-";
+    odd-unstable = true;
+  };
+
+  meta = {
+    homepage = "https://gitlab.xfce.org/xfce/xfce4-dev-tools";
+    description = "Autoconf macros and scripts to augment app build systems";
+    license = lib.licenses.gpl2Plus;
+    teams = [ lib.teams.xfce ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/by-name/xf/xfce4-dev-tools/setup-hook.sh b/pkgs/by-name/xf/xfce4-dev-tools/setup-hook.sh
new file mode 100644
index 000000000000..586d6f21e160
--- /dev/null
+++ b/pkgs/by-name/xf/xfce4-dev-tools/setup-hook.sh
@@ -0,0 +1,8 @@
+xdtAutogenPhase() {
+    mkdir -p m4
+    NOCONFIGURE=1 xdt-autogen
+}
+
+if [ -z "${dontUseXdtAutogenPhase-}" ]; then
+    appendToVar preConfigurePhases xdtAutogenPhase
+fi
diff --git a/pkgs/desktops/xfce/core/xfce4-dev-tools/default.nix b/pkgs/desktops/xfce/core/xfce4-dev-tools/default.nix
deleted file mode 100644
index aeca6fa97280..000000000000
--- a/pkgs/desktops/xfce/core/xfce4-dev-tools/default.nix
+++ /dev/null
@@ -1,76 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitLab,
-  autoreconfHook,
-  docbook_xsl,
-  libxslt,
-  meson,
-  pkg-config,
-  wrapGAppsHook3,
-  python3,
-  autoconf,
-  automake,
-  glib,
-  gtk-doc,
-  libtool,
-  intltool,
-  gitUpdater,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "xfce4-dev-tools";
-  version = "4.20.0";
-
-  src = fetchFromGitLab {
-    domain = "gitlab.xfce.org";
-    owner = "xfce";
-    repo = "xfce4-dev-tools";
-    rev = "xfce4-dev-tools-${finalAttrs.version}";
-    hash = "sha256-eUfNa/9ksLCKtVwBRtHaVl7Yl95tukUaDdoLNfeR+Ew=";
-  };
-
-  nativeBuildInputs = [
-    autoreconfHook
-    docbook_xsl
-    libxslt # for xsltproc
-    # x-d-t itself is not a meson project, but the xfce-do-release script wants
-    # `meson rewrite kwargs`, thus this is checked by `AC_CHECK_PROGS`.
-    meson
-    pkg-config
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [
-    python3 # for xdt-gen-visibility
-  ];
-
-  propagatedBuildInputs = [
-    autoconf
-    automake
-    glib
-    gtk-doc
-    intltool
-    libtool
-  ];
-
-  dontUseMesonConfigure = true;
-  configureFlags = [ "--enable-maintainer-mode" ];
-
-  enableParallelBuilding = true;
-
-  setupHook = ./setup-hook.sh;
-
-  passthru.updateScript = gitUpdater {
-    rev-prefix = "xfce4-dev-tools-";
-    odd-unstable = true;
-  };
-
-  meta = {
-    homepage = "https://gitlab.xfce.org/xfce/xfce4-dev-tools";
-    description = "Autoconf macros and scripts to augment app build systems";
-    license = lib.licenses.gpl2Plus;
-    teams = [ lib.teams.xfce ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/desktops/xfce/core/xfce4-dev-tools/setup-hook.sh b/pkgs/desktops/xfce/core/xfce4-dev-tools/setup-hook.sh
deleted file mode 100644
index 586d6f21e160..000000000000
--- a/pkgs/desktops/xfce/core/xfce4-dev-tools/setup-hook.sh
+++ /dev/null
@@ -1,8 +0,0 @@
-xdtAutogenPhase() {
-    mkdir -p m4
-    NOCONFIGURE=1 xdt-autogen
-}
-
-if [ -z "${dontUseXdtAutogenPhase-}" ]; then
-    appendToVar preConfigurePhases xdtAutogenPhase
-fi
diff --git a/pkgs/desktops/xfce/default.nix b/pkgs/desktops/xfce/default.nix
index 50f81008705a..f1d1fb001a37 100644
--- a/pkgs/desktops/xfce/default.nix
+++ b/pkgs/desktops/xfce/default.nix
@@ -59,8 +59,6 @@ makeScopeWithSplicing' {
 
       xfce4-appfinder = callPackage ./core/xfce4-appfinder { };
 
-      xfce4-dev-tools = callPackage ./core/xfce4-dev-tools { };
-
       #### APPLICATIONS
 
       catfish = callPackage ./applications/catfish { };
@@ -176,3 +174,7 @@ makeScopeWithSplicing' {
     }
   );
 }
+// lib.optionalAttrs config.allowAliases {
+  # These aliases need to be placed outside the scope or they will shadow the attributes from parent scope.
+  xfce4-dev-tools = lib.warnOnInstantiate "‘xfce.xfce4-dev-tools’ was moved to top-level. Please use ‘pkgs.xfce4-dev-tools’ directly" pkgs.xfce4-dev-tools; # Added on 2025-12-23
+}
