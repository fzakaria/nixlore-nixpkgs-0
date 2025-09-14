From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rofi{,-unwrapped}: move to pkgs/by-name
Date: Sun, 14 Sep 2025 07:36:20 +0000
Message-ID: <442832.patch.0a18aee1960f@nixpkgs.nixlore.dev>
In-Reply-To: <442832@nixpkgs.nixlore.dev>
References: <442832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442832/commits/0a18aee1960fb812d2565f1fbd3236acd8ae50ee
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/rofi/default.nix    | 112 ---------------------
 pkgs/applications/misc/rofi/wrapper.nix    |  60 -----------
 pkgs/by-name/ro/rofi-unwrapped/package.nix | 112 +++++++++++++++++++++
 pkgs/by-name/ro/rofi/package.nix           |  60 +++++++++++
 pkgs/top-level/all-packages.nix            |   3 -
 5 files changed, 172 insertions(+), 175 deletions(-)
 delete mode 100644 pkgs/applications/misc/rofi/default.nix
 delete mode 100644 pkgs/applications/misc/rofi/wrapper.nix
 create mode 100644 pkgs/by-name/ro/rofi-unwrapped/package.nix
 create mode 100644 pkgs/by-name/ro/rofi/package.nix

diff --git a/pkgs/applications/misc/rofi/default.nix b/pkgs/applications/misc/rofi/default.nix
deleted file mode 100644
index 4524d3fab92a..000000000000
--- a/pkgs/applications/misc/rofi/default.nix
+++ /dev/null
@@ -1,112 +0,0 @@
-{
-  lib,
-  stdenv,
-  bison,
-  buildPackages,
-  cairo,
-  check,
-  fetchFromGitHub,
-  flex,
-  git,
-  glib,
-  librsvg,
-  libstartup_notification,
-  libxcb,
-  libxkbcommon,
-  meson,
-  ninja,
-  pandoc,
-  pango,
-  pkg-config,
-  wayland,
-  wayland-protocols,
-  wayland-scanner,
-  which,
-  xcb-imdkit,
-  xcbutil,
-  xcb-util-cursor,
-  xcbutilkeysyms,
-  xcbutilwm,
-  xcbutilxrm,
-  waylandSupport ? true,
-  x11Support ? true,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "rofi-unwrapped";
-  version = "2.0.0";
-
-  src = fetchFromGitHub {
-    owner = "davatorium";
-    repo = "rofi";
-    rev = version;
-    fetchSubmodules = true;
-    hash = "sha256-akKwIYH9OoCh4ZE/bxKPCppxXsUhplvfRjSGsdthFk4=";
-  };
-
-  preConfigure = ''
-    patchShebangs "script"
-    # root not present in build /etc/passwd
-    sed -i 's/~root/~nobody/g' test/helper-expand.c
-  '';
-
-  depsBuildBuild = [
-    buildPackages.stdenv.cc
-    glib
-    pkg-config
-  ];
-  nativeBuildInputs = [
-    bison
-    flex
-    meson
-    ninja
-    pandoc
-    pkg-config
-  ]
-  ++ lib.optionals waylandSupport [
-    wayland-protocols
-    wayland-scanner
-  ];
-  buildInputs = [
-    cairo
-    check
-    git
-    librsvg
-    libstartup_notification
-    libxkbcommon
-    pango
-    which
-  ]
-  ++ lib.optionals waylandSupport [
-    wayland
-    wayland-protocols
-  ]
-  ++ lib.optionals x11Support [
-    libxcb
-    xcb-imdkit
-    xcbutil
-    xcb-util-cursor
-    xcbutilkeysyms
-    xcbutilwm
-    xcbutilxrm
-  ];
-
-  mesonFlags =
-    lib.optionals x11Support [ "-Dimdkit=true" ]
-    ++ lib.optionals (!waylandSupport) [ "-Dwayland=disabled" ]
-    ++ lib.optionals (!x11Support) [ "-Dxcb=disabled" ];
-
-  doCheck = false;
-
-  meta = with lib; {
-    description = "Window switcher, run dialog and dmenu replacement";
-    homepage = "https://github.com/davatorium/rofi";
-    license = licenses.mit;
-    maintainers = with maintainers; [
-      bew
-      SchweGELBin
-    ];
-    platforms = with platforms; linux;
-    mainProgram = "rofi";
-  };
-}
diff --git a/pkgs/applications/misc/rofi/wrapper.nix b/pkgs/applications/misc/rofi/wrapper.nix
deleted file mode 100644
index 4b72f3f43f8d..000000000000
--- a/pkgs/applications/misc/rofi/wrapper.nix
+++ /dev/null
@@ -1,60 +0,0 @@
-{
-  symlinkJoin,
-  lib,
-  rofi-unwrapped,
-  makeWrapper,
-  wrapGAppsHook3,
-  gdk-pixbuf,
-  hicolor-icon-theme,
-  theme ? null,
-  plugins ? [ ],
-  symlink-dmenu ? false,
-}:
-
-symlinkJoin {
-  name = "rofi-${rofi-unwrapped.version}";
-
-  paths = [
-    rofi-unwrapped.out
-  ]
-  ++ (lib.forEach plugins (p: p.out));
-
-  nativeBuildInputs = [
-    makeWrapper
-    wrapGAppsHook3
-  ];
-  buildInputs = [ gdk-pixbuf ];
-
-  preferLocalBuild = true;
-  passthru.unwrapped = rofi-unwrapped;
-
-  dontWrapGApps = true;
-
-  postBuild = ''
-    rm -rf $out/bin
-    mkdir $out/bin
-    ln -s ${rofi-unwrapped}/bin/* $out/bin
-    rm $out/bin/rofi
-
-    gappsWrapperArgsHook
-    makeWrapper ${rofi-unwrapped}/bin/rofi $out/bin/rofi \
-      ''${gappsWrapperArgs[@]} \
-      --prefix XDG_DATA_DIRS : ${hicolor-icon-theme}/share \
-      ${
-        lib.optionalString (plugins != [ ])
-          ''--prefix XDG_DATA_DIRS : ${lib.concatStringsSep ":" (lib.forEach plugins (p: "${p.out}/share"))}''
-      } \
-      ${lib.optionalString (theme != null) ''--add-flags "-theme ${theme}"''} \
-      ${lib.optionalString (plugins != [ ]) ''--add-flags "-plugin-path $out/lib/rofi"''}
-
-    ${lib.optionalString symlink-dmenu "ln -s ${rofi-unwrapped}/bin/rofi $out/bin/dmenu"}
-
-    rm $out/bin/rofi-theme-selector
-    makeWrapper ${rofi-unwrapped}/bin/rofi-theme-selector $out/bin/rofi-theme-selector \
-      --prefix XDG_DATA_DIRS : $out/share
-  '';
-
-  meta = rofi-unwrapped.meta // {
-    priority = (rofi-unwrapped.meta.priority or lib.meta.defaultPriority) - 1;
-  };
-}
diff --git a/pkgs/by-name/ro/rofi-unwrapped/package.nix b/pkgs/by-name/ro/rofi-unwrapped/package.nix
new file mode 100644
index 000000000000..4524d3fab92a
--- /dev/null
+++ b/pkgs/by-name/ro/rofi-unwrapped/package.nix
@@ -0,0 +1,112 @@
+{
+  lib,
+  stdenv,
+  bison,
+  buildPackages,
+  cairo,
+  check,
+  fetchFromGitHub,
+  flex,
+  git,
+  glib,
+  librsvg,
+  libstartup_notification,
+  libxcb,
+  libxkbcommon,
+  meson,
+  ninja,
+  pandoc,
+  pango,
+  pkg-config,
+  wayland,
+  wayland-protocols,
+  wayland-scanner,
+  which,
+  xcb-imdkit,
+  xcbutil,
+  xcb-util-cursor,
+  xcbutilkeysyms,
+  xcbutilwm,
+  xcbutilxrm,
+  waylandSupport ? true,
+  x11Support ? true,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "rofi-unwrapped";
+  version = "2.0.0";
+
+  src = fetchFromGitHub {
+    owner = "davatorium";
+    repo = "rofi";
+    rev = version;
+    fetchSubmodules = true;
+    hash = "sha256-akKwIYH9OoCh4ZE/bxKPCppxXsUhplvfRjSGsdthFk4=";
+  };
+
+  preConfigure = ''
+    patchShebangs "script"
+    # root not present in build /etc/passwd
+    sed -i 's/~root/~nobody/g' test/helper-expand.c
+  '';
+
+  depsBuildBuild = [
+    buildPackages.stdenv.cc
+    glib
+    pkg-config
+  ];
+  nativeBuildInputs = [
+    bison
+    flex
+    meson
+    ninja
+    pandoc
+    pkg-config
+  ]
+  ++ lib.optionals waylandSupport [
+    wayland-protocols
+    wayland-scanner
+  ];
+  buildInputs = [
+    cairo
+    check
+    git
+    librsvg
+    libstartup_notification
+    libxkbcommon
+    pango
+    which
+  ]
+  ++ lib.optionals waylandSupport [
+    wayland
+    wayland-protocols
+  ]
+  ++ lib.optionals x11Support [
+    libxcb
+    xcb-imdkit
+    xcbutil
+    xcb-util-cursor
+    xcbutilkeysyms
+    xcbutilwm
+    xcbutilxrm
+  ];
+
+  mesonFlags =
+    lib.optionals x11Support [ "-Dimdkit=true" ]
+    ++ lib.optionals (!waylandSupport) [ "-Dwayland=disabled" ]
+    ++ lib.optionals (!x11Support) [ "-Dxcb=disabled" ];
+
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Window switcher, run dialog and dmenu replacement";
+    homepage = "https://github.com/davatorium/rofi";
+    license = licenses.mit;
+    maintainers = with maintainers; [
+      bew
+      SchweGELBin
+    ];
+    platforms = with platforms; linux;
+    mainProgram = "rofi";
+  };
+}
diff --git a/pkgs/by-name/ro/rofi/package.nix b/pkgs/by-name/ro/rofi/package.nix
new file mode 100644
index 000000000000..4b72f3f43f8d
--- /dev/null
+++ b/pkgs/by-name/ro/rofi/package.nix
@@ -0,0 +1,60 @@
+{
+  symlinkJoin,
+  lib,
+  rofi-unwrapped,
+  makeWrapper,
+  wrapGAppsHook3,
+  gdk-pixbuf,
+  hicolor-icon-theme,
+  theme ? null,
+  plugins ? [ ],
+  symlink-dmenu ? false,
+}:
+
+symlinkJoin {
+  name = "rofi-${rofi-unwrapped.version}";
+
+  paths = [
+    rofi-unwrapped.out
+  ]
+  ++ (lib.forEach plugins (p: p.out));
+
+  nativeBuildInputs = [
+    makeWrapper
+    wrapGAppsHook3
+  ];
+  buildInputs = [ gdk-pixbuf ];
+
+  preferLocalBuild = true;
+  passthru.unwrapped = rofi-unwrapped;
+
+  dontWrapGApps = true;
+
+  postBuild = ''
+    rm -rf $out/bin
+    mkdir $out/bin
+    ln -s ${rofi-unwrapped}/bin/* $out/bin
+    rm $out/bin/rofi
+
+    gappsWrapperArgsHook
+    makeWrapper ${rofi-unwrapped}/bin/rofi $out/bin/rofi \
+      ''${gappsWrapperArgs[@]} \
+      --prefix XDG_DATA_DIRS : ${hicolor-icon-theme}/share \
+      ${
+        lib.optionalString (plugins != [ ])
+          ''--prefix XDG_DATA_DIRS : ${lib.concatStringsSep ":" (lib.forEach plugins (p: "${p.out}/share"))}''
+      } \
+      ${lib.optionalString (theme != null) ''--add-flags "-theme ${theme}"''} \
+      ${lib.optionalString (plugins != [ ]) ''--add-flags "-plugin-path $out/lib/rofi"''}
+
+    ${lib.optionalString symlink-dmenu "ln -s ${rofi-unwrapped}/bin/rofi $out/bin/dmenu"}
+
+    rm $out/bin/rofi-theme-selector
+    makeWrapper ${rofi-unwrapped}/bin/rofi-theme-selector $out/bin/rofi-theme-selector \
+      --prefix XDG_DATA_DIRS : $out/share
+  '';
+
+  meta = rofi-unwrapped.meta // {
+    priority = (rofi-unwrapped.meta.priority or lib.meta.defaultPriority) - 1;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3e869a50d2c8..ca0fca5c32a3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12826,9 +12826,6 @@ with pkgs;
     ;
   rke2 = rke2_stable;
 
-  rofi-unwrapped = callPackage ../applications/misc/rofi { };
-  rofi = callPackage ../applications/misc/rofi/wrapper.nix { };
-
   rofi-pass = callPackage ../tools/security/pass/rofi-pass.nix { };
   rofi-pass-wayland = callPackage ../tools/security/pass/rofi-pass.nix {
     backend = "wayland";
