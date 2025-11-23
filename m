From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lightdm-gtk-greeter: move to pkgs/by-name
Date: Sun, 23 Nov 2025 18:32:36 +0000
Message-ID: <464348.patch.f874f8c5fe55@nixpkgs.nixlore.dev>
In-Reply-To: <464348@nixpkgs.nixlore.dev>
References: <464348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464348/commits/f874f8c5fe559634e0ad7bfa000023d2dbcdf1ba
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../display-managers/lightdm/gtk-greeter.nix  | 83 -------------------
 .../li/lightdm-gtk-greeter/package.nix        | 83 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 -
 3 files changed, 83 insertions(+), 87 deletions(-)
 delete mode 100644 pkgs/applications/display-managers/lightdm/gtk-greeter.nix
 create mode 100644 pkgs/by-name/li/lightdm-gtk-greeter/package.nix

diff --git a/pkgs/applications/display-managers/lightdm/gtk-greeter.nix b/pkgs/applications/display-managers/lightdm/gtk-greeter.nix
deleted file mode 100644
index 3c8b6d886dc5..000000000000
--- a/pkgs/applications/display-managers/lightdm/gtk-greeter.nix
+++ /dev/null
@@ -1,83 +0,0 @@
-{
-  stdenv,
-  lib,
-  lightdm-gtk-greeter,
-  fetchurl,
-  lightdm,
-  pkg-config,
-  intltool,
-  linkFarm,
-  wrapGAppsHook3,
-  gtk3,
-  xfce4-dev-tools,
-  at-spi2-core,
-  librsvg,
-  hicolor-icon-theme,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "lightdm-gtk-greeter";
-  version = "2.0.9";
-
-  src = fetchurl {
-    # Release tarball differs from source tarball.
-    url = "https://github.com/Xubuntu/lightdm-gtk-greeter/releases/download/lightdm-gtk-greeter-${version}/lightdm-gtk-greeter-${version}.tar.gz";
-    hash = "sha256-yP3xmKqaP50NrQtI3+I8Ine3kQfo/PxillKQ8QgfZF0=";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    intltool
-    xfce4-dev-tools
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [
-    lightdm
-    librsvg
-    hicolor-icon-theme
-    gtk3
-  ];
-
-  configureFlags = [
-    "--localstatedir=/var"
-    "--sysconfdir=/etc"
-    "--disable-indicator-services-command"
-    "--sbindir=${placeholder "out"}/bin" # for wrapGAppsHook3 to wrap automatically
-  ];
-
-  postPatch = ''
-    # https://github.com/Xubuntu/lightdm-gtk-greeter/pull/178
-    cp data/badges/xfce{,-wayland}_badge-symbolic.svg
-  '';
-
-  preConfigure = ''
-    configureFlagsArray+=( --enable-at-spi-command="${at-spi2-core}/libexec/at-spi-bus-launcher --launch-immediately" )
-  '';
-
-  installFlags = [
-    "localstatedir=\${TMPDIR}"
-    "sysconfdir=${placeholder "out"}/etc"
-  ];
-
-  postInstall = ''
-    substituteInPlace "$out/share/xgreeters/lightdm-gtk-greeter.desktop" \
-      --replace-fail "Exec=lightdm-gtk-greeter" "Exec=$out/bin/lightdm-gtk-greeter"
-  '';
-
-  passthru.xgreeters = linkFarm "lightdm-gtk-greeter-xgreeters" [
-    {
-      path = "${lightdm-gtk-greeter}/share/xgreeters/lightdm-gtk-greeter.desktop";
-      name = "lightdm-gtk-greeter.desktop";
-    }
-  ];
-
-  meta = with lib; {
-    homepage = "https://github.com/Xubuntu/lightdm-gtk-greeter";
-    description = "GTK greeter for LightDM";
-    mainProgram = "lightdm-gtk-greeter";
-    platforms = platforms.linux;
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ bobby285271 ];
-  };
-}
diff --git a/pkgs/by-name/li/lightdm-gtk-greeter/package.nix b/pkgs/by-name/li/lightdm-gtk-greeter/package.nix
new file mode 100644
index 000000000000..b6b62599d139
--- /dev/null
+++ b/pkgs/by-name/li/lightdm-gtk-greeter/package.nix
@@ -0,0 +1,83 @@
+{
+  stdenv,
+  lib,
+  lightdm-gtk-greeter,
+  fetchurl,
+  lightdm,
+  pkg-config,
+  intltool,
+  linkFarm,
+  wrapGAppsHook3,
+  gtk3,
+  xfce,
+  at-spi2-core,
+  librsvg,
+  hicolor-icon-theme,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "lightdm-gtk-greeter";
+  version = "2.0.9";
+
+  src = fetchurl {
+    # Release tarball differs from source tarball.
+    url = "https://github.com/Xubuntu/lightdm-gtk-greeter/releases/download/lightdm-gtk-greeter-${finalAttrs.version}/lightdm-gtk-greeter-${finalAttrs.version}.tar.gz";
+    hash = "sha256-yP3xmKqaP50NrQtI3+I8Ine3kQfo/PxillKQ8QgfZF0=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    intltool
+    xfce.xfce4-dev-tools
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    lightdm
+    librsvg
+    hicolor-icon-theme
+    gtk3
+  ];
+
+  configureFlags = [
+    "--localstatedir=/var"
+    "--sysconfdir=/etc"
+    "--disable-indicator-services-command"
+    "--sbindir=${placeholder "out"}/bin" # for wrapGAppsHook3 to wrap automatically
+  ];
+
+  postPatch = ''
+    # https://github.com/Xubuntu/lightdm-gtk-greeter/pull/178
+    cp data/badges/xfce{,-wayland}_badge-symbolic.svg
+  '';
+
+  preConfigure = ''
+    configureFlagsArray+=( --enable-at-spi-command="${at-spi2-core}/libexec/at-spi-bus-launcher --launch-immediately" )
+  '';
+
+  installFlags = [
+    "localstatedir=\${TMPDIR}"
+    "sysconfdir=${placeholder "out"}/etc"
+  ];
+
+  postInstall = ''
+    substituteInPlace "$out/share/xgreeters/lightdm-gtk-greeter.desktop" \
+      --replace-fail "Exec=lightdm-gtk-greeter" "Exec=$out/bin/lightdm-gtk-greeter"
+  '';
+
+  passthru.xgreeters = linkFarm "lightdm-gtk-greeter-xgreeters" [
+    {
+      path = "${lightdm-gtk-greeter}/share/xgreeters/lightdm-gtk-greeter.desktop";
+      name = "lightdm-gtk-greeter.desktop";
+    }
+  ];
+
+  meta = {
+    homepage = "https://github.com/Xubuntu/lightdm-gtk-greeter";
+    description = "GTK greeter for LightDM";
+    mainProgram = "lightdm-gtk-greeter";
+    platforms = lib.platforms.linux;
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ bobby285271 ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 15d6f79d95a0..5b39838bbb31 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12164,10 +12164,6 @@ with pkgs;
 
   lightdm_qt = lightdm.override { withQt5 = true; };
 
-  lightdm-gtk-greeter = callPackage ../applications/display-managers/lightdm/gtk-greeter.nix {
-    inherit (xfce) xfce4-dev-tools;
-  };
-
   curaengine_stable = callPackage ../applications/misc/curaengine/stable.nix { };
 
   curaengine = callPackage ../applications/misc/curaengine {
