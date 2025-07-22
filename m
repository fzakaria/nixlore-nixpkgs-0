From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] greetd.*: move to 'pkgs/by-name' and top level
Date: Tue, 22 Jul 2025 19:14:04 +0000
Message-ID: <427540.patch.3d98a4985618@nixpkgs.nixlore.dev>
In-Reply-To: <427540@nixpkgs.nixlore.dev>
References: <427540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427540/commits/3d98a4985618ad4c76c006b3c4942beb1a9aabfb
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2511.section.md          |  2 +
 .../services/display-managers/greetd.nix      |  4 +-
 nixos/tests/greetd-no-shadow.nix              |  2 +-
 .../display-managers/greetd/default.nix       | 53 --------------
 .../display-managers/greetd/gtkgreet.nix      | 65 -----------------
 .../display-managers/greetd/qtgreet.nix       | 59 ---------------
 .../display-managers/greetd/regreet.nix       | 47 ------------
 .../display-managers/greetd/tuigreet.nix      | 41 -----------
 .../display-managers/greetd/wlgreet.nix       | 41 -----------
 pkgs/by-name/gr/greetd/package.nix            | 72 +++++++++++++++++++
 pkgs/by-name/gt/gtkgreet/package.nix          | 65 +++++++++++++++++
 pkgs/by-name/qt/qtgreet/package.nix           | 59 +++++++++++++++
 pkgs/by-name/re/regreet/package.nix           | 47 ++++++++++++
 pkgs/by-name/tu/tuigreet/package.nix          | 41 +++++++++++
 pkgs/by-name/wl/wlgreet/package.nix           | 41 +++++++++++
 pkgs/top-level/all-packages.nix               | 14 ----
 16 files changed, 330 insertions(+), 323 deletions(-)
 delete mode 100644 pkgs/applications/display-managers/greetd/default.nix
 delete mode 100644 pkgs/applications/display-managers/greetd/gtkgreet.nix
 delete mode 100644 pkgs/applications/display-managers/greetd/qtgreet.nix
 delete mode 100644 pkgs/applications/display-managers/greetd/regreet.nix
 delete mode 100644 pkgs/applications/display-managers/greetd/tuigreet.nix
 delete mode 100644 pkgs/applications/display-managers/greetd/wlgreet.nix
 create mode 100644 pkgs/by-name/gr/greetd/package.nix
 create mode 100644 pkgs/by-name/gt/gtkgreet/package.nix
 create mode 100644 pkgs/by-name/qt/qtgreet/package.nix
 create mode 100644 pkgs/by-name/re/regreet/package.nix
 create mode 100644 pkgs/by-name/tu/tuigreet/package.nix
 create mode 100644 pkgs/by-name/wl/wlgreet/package.nix

diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
index bb8943416017..47d89812633e 100644
--- a/doc/release-notes/rl-2511.section.md
+++ b/doc/release-notes/rl-2511.section.md
@@ -35,6 +35,8 @@
 
 - `stalwart-mail` since `0.13.0` "introduces a significant redesign of the MTA’s delivery and queueing subsystem". See [the upgrading announcement for the `0.13.0` release](https://github.com/stalwartlabs/stalwart/blob/89b561b5ca1c5a11f2a768b4a2cfef0f473b7a01/UPGRADING.md#upgrading-from-v012x-and-v011x-to-v013x).
 
+- Greetd and its original greeters (`tuigreet`, `gtkgreet`, `qtgreet`, `regreet`, `wlgreet`) were moved from `greetd` namespace to top level (`greetd.tuigreet` -> `tuigreet`, `greetd.greetd` -> `greetd`, etc). The original attrs are available for compatibility as passthrus of `greetd`, but will emit a warning. They will be removed in future releases.
+
 - The `archipelago-minecraft` package was removed, as upstream no longer provides support for the Minecraft APWorld.
 
 - `navidrome` 0.58.0 introduces [multi-library support](https://www.navidrome.org/docs/usage/multi-library/)
diff --git a/nixos/modules/services/display-managers/greetd.nix b/nixos/modules/services/display-managers/greetd.nix
index 8d0580187d0e..9c967ac71696 100644
--- a/nixos/modules/services/display-managers/greetd.nix
+++ b/nixos/modules/services/display-managers/greetd.nix
@@ -21,14 +21,14 @@ in
   options.services.greetd = {
     enable = lib.mkEnableOption "greetd, a minimal and flexible login manager daemon";
 
-    package = lib.mkPackageOption pkgs [ "greetd" "greetd" ] { };
+    package = lib.mkPackageOption pkgs "greetd" { };
 
     settings = lib.mkOption {
       type = settingsFormat.type;
       example = lib.literalExpression ''
         {
           default_session = {
-            command = "''${pkgs.greetd.greetd}/bin/agreety --cmd sway";
+            command = "''${pkgs.greetd}/bin/agreety --cmd sway";
           };
         }
       '';
diff --git a/nixos/tests/greetd-no-shadow.nix b/nixos/tests/greetd-no-shadow.nix
index c4cb028ff6eb..947271716b0b 100644
--- a/nixos/tests/greetd-no-shadow.nix
+++ b/nixos/tests/greetd-no-shadow.nix
@@ -27,7 +27,7 @@
         enable = true;
         settings = {
           default_session = {
-            command = "${pkgs.greetd.greetd}/bin/agreety --cmd bash";
+            command = "${pkgs.greetd}/bin/agreety --cmd bash";
           };
         };
       };
diff --git a/pkgs/applications/display-managers/greetd/default.nix b/pkgs/applications/display-managers/greetd/default.nix
deleted file mode 100644
index b1e1dca24f6e..000000000000
--- a/pkgs/applications/display-managers/greetd/default.nix
+++ /dev/null
@@ -1,53 +0,0 @@
-{
-  rustPlatform,
-  lib,
-  fetchFromSourcehut,
-  pam,
-  scdoc,
-  installShellFiles,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "greetd";
-  version = "0.10.3";
-
-  src = fetchFromSourcehut {
-    owner = "~kennylevinsen";
-    repo = pname;
-    rev = version;
-    sha256 = "sha256-jgvYnjt7j4uubpBxrYM3YiUfF1PWuHAN1kwnv6Y+bMg=";
-  };
-
-  cargoHash = "sha256-JwTLZawY9+M09IDbMPoNUcNrnW1C2OVlEVn1n7ol6dY=";
-
-  nativeBuildInputs = [
-    scdoc
-    installShellFiles
-  ];
-
-  buildInputs = [
-    pam
-  ];
-
-  postInstall = ''
-    for f in man/*; do
-      scdoc < "$f" > "$(sed 's/-\([0-9]\)\.scd$/.\1/' <<< "$f")"
-      rm "$f"
-    done
-    installManPage man/*
-  '';
-
-  meta = with lib; {
-    description = "Minimal and flexible login manager daemon";
-    longDescription = ''
-      greetd is a minimal and flexible login manager daemon
-      that makes no assumptions about what you want to launch.
-      Comes with agreety, a simple, text-based greeter.
-    '';
-    homepage = "https://sr.ht/~kennylevinsen/greetd/";
-    mainProgram = "greetd";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/applications/display-managers/greetd/gtkgreet.nix b/pkgs/applications/display-managers/greetd/gtkgreet.nix
deleted file mode 100644
index 425e4c1790b3..000000000000
--- a/pkgs/applications/display-managers/greetd/gtkgreet.nix
+++ /dev/null
@@ -1,65 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromSourcehut,
-  wrapGAppsHook3,
-  pkg-config,
-  cmake,
-  meson,
-  ninja,
-  gtk3,
-  gtk-layer-shell,
-  json_c,
-  librsvg,
-  scdoc,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "gtkgreet";
-  version = "0.8";
-
-  src = fetchFromSourcehut {
-    owner = "~kennylevinsen";
-    repo = pname;
-    rev = version;
-    sha256 = "sha256-GKBYql0hzqB6uY87SsAqHwf3qLAr7xznMnAjRtP4HS8=";
-  };
-
-  depsBuildBuild = [ pkg-config ];
-  nativeBuildInputs = [
-    pkg-config
-    meson
-    ninja
-    cmake
-    scdoc
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [
-    gtk3
-    gtk-layer-shell
-    json_c
-    librsvg
-  ];
-
-  mesonFlags = [
-    "-Dlayershell=enabled"
-  ];
-
-  postPatch = ''
-    substituteInPlace meson.build \
-      --replace "dependency('scdoc'," "dependency('scdoc', native:true,"
-  '';
-
-  # G_APPLICATION_FLAGS_NONE is deprecated in GLib 2.73.3+.
-  env.NIX_CFLAGS_COMPILE = "-Wno-error=deprecated-declarations";
-
-  meta = with lib; {
-    description = "GTK based greeter for greetd, to be run under cage or similar";
-    homepage = "https://git.sr.ht/~kennylevinsen/gtkgreet";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ ];
-    platforms = platforms.linux;
-    mainProgram = "gtkgreet";
-  };
-}
diff --git a/pkgs/applications/display-managers/greetd/qtgreet.nix b/pkgs/applications/display-managers/greetd/qtgreet.nix
deleted file mode 100644
index 40068bec30ec..000000000000
--- a/pkgs/applications/display-managers/greetd/qtgreet.nix
+++ /dev/null
@@ -1,59 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitLab,
-  meson,
-  ninja,
-  pkg-config,
-  kdePackages,
-  qt6,
-  dfl-ipc,
-  dfl-utils,
-  dfl-applications,
-  dfl-login1,
-  mpvSupport ? true,
-  mpv,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "qtgreet";
-  version = "2.0.4";
-
-  src = fetchFromGitLab {
-    owner = "marcusbritanicus";
-    repo = "QtGreet";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-5csKvBiffW+yHuNyFqxOE5bcsTWlyoLwFxuPH0WlFAE=";
-  };
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-    qt6.wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    kdePackages.wayqt
-    qt6.qtbase
-    dfl-ipc
-    dfl-utils
-    dfl-applications
-    dfl-login1
-  ]
-  ++ lib.optionals mpvSupport [ mpv ];
-
-  mesonFlags = [
-    (lib.mesonOption "dynpath" "${placeholder "out"}/var/lib/qtgreet")
-  ];
-
-  meta = {
-    description = "Qt based greeter for greetd, to be run under wayfire or similar wlr-based compositors";
-    homepage = "https://gitlab.com/marcusbritanicus/QtGreet";
-    changelog = "https://gitlab.com/marcusbritanicus/QtGreet/-/blob/${finalAttrs.src.rev}/Changelog";
-    license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ arthsmn ];
-    mainProgram = "qtgreet";
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/applications/display-managers/greetd/regreet.nix b/pkgs/applications/display-managers/greetd/regreet.nix
deleted file mode 100644
index 0872941b8cb3..000000000000
--- a/pkgs/applications/display-managers/greetd/regreet.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{
-  lib,
-  rustPlatform,
-  fetchFromGitHub,
-  pkg-config,
-  wrapGAppsHook4,
-  glib,
-  gtk4,
-  pango,
-  librsvg,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "regreet";
-  version = "0.2.0";
-
-  src = fetchFromGitHub {
-    owner = "rharish101";
-    repo = "ReGreet";
-    rev = version;
-    hash = "sha256-f8Xvno5QqmWz4SUiFYDvs8lFU1ZaqQ8gpTaVzWxW4T8=";
-  };
-
-  cargoHash = "sha256-abCQ3RsnZ/a1DbjQFOiA7Xs7bbqSJxwNps8yV6Q4FIw=";
-
-  buildFeatures = [ "gtk4_8" ];
-
-  nativeBuildInputs = [
-    pkg-config
-    wrapGAppsHook4
-  ];
-  buildInputs = [
-    glib
-    gtk4
-    pango
-    librsvg
-  ];
-
-  meta = with lib; {
-    description = "Clean and customizable greeter for greetd";
-    homepage = "https://github.com/rharish101/ReGreet";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ fufexan ];
-    platforms = platforms.linux;
-    mainProgram = "regreet";
-  };
-}
diff --git a/pkgs/applications/display-managers/greetd/tuigreet.nix b/pkgs/applications/display-managers/greetd/tuigreet.nix
deleted file mode 100644
index 19ca3c8b592d..000000000000
--- a/pkgs/applications/display-managers/greetd/tuigreet.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{
-  lib,
-  rustPlatform,
-  fetchFromGitHub,
-
-  installShellFiles,
-  scdoc,
-}:
-rustPlatform.buildRustPackage rec {
-  pname = "tuigreet";
-  version = "0.9.1";
-
-  src = fetchFromGitHub {
-    owner = "apognu";
-    repo = "tuigreet";
-    rev = "refs/tags/${version}";
-    sha256 = "sha256-e0YtpakEaaWdgu+bMr2VFoUc6+SUMFk4hYtSyk5aApY=";
-  };
-
-  cargoHash = "sha256-w6ZOqpwogKoN4oqqI1gFqY8xAnfvhEBVaL8/6JXpKXs=";
-
-  nativeBuildInputs = [
-    installShellFiles
-    scdoc
-  ];
-
-  postInstall = ''
-    scdoc < contrib/man/tuigreet-1.scd > tuigreet.1
-    installManPage tuigreet.1
-  '';
-
-  meta = {
-    description = "Graphical console greeter for greetd";
-    homepage = "https://github.com/apognu/tuigreet";
-    changelog = "https://github.com/apognu/tuigreet/releases/tag/${version}";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ ];
-    platforms = lib.platforms.linux;
-    mainProgram = "tuigreet";
-  };
-}
diff --git a/pkgs/applications/display-managers/greetd/wlgreet.nix b/pkgs/applications/display-managers/greetd/wlgreet.nix
deleted file mode 100644
index 9f5820148b32..000000000000
--- a/pkgs/applications/display-managers/greetd/wlgreet.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{
-  lib,
-  rustPlatform,
-  fetchFromSourcehut,
-  autoPatchelfHook,
-  gcc-unwrapped,
-  wayland,
-  libxkbcommon,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "wlgreet";
-  version = "0.5.0";
-
-  src = fetchFromSourcehut {
-    owner = "~kennylevinsen";
-    repo = pname;
-    rev = version;
-    hash = "sha256-TQTHFBOTxtSuzrAG4cjZ9oirl80xc0rPdYeLJ0t39DQ=";
-  };
-
-  cargoHash = "sha256-ITo9qvcT5aOybWLV7kn9BZbux6uxx1RwRGWCGQYdZ2I=";
-
-  nativeBuildInputs = [ autoPatchelfHook ];
-  buildInputs = [ gcc-unwrapped ];
-
-  runtimeDependencies = map lib.getLib [
-    gcc-unwrapped
-    wayland
-    libxkbcommon
-  ];
-
-  meta = with lib; {
-    description = "Raw wayland greeter for greetd, to be run under sway or similar";
-    mainProgram = "wlgreet";
-    homepage = "https://git.sr.ht/~kennylevinsen/wlgreet";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/by-name/gr/greetd/package.nix b/pkgs/by-name/gr/greetd/package.nix
new file mode 100644
index 000000000000..52a9d87f9c5e
--- /dev/null
+++ b/pkgs/by-name/gr/greetd/package.nix
@@ -0,0 +1,72 @@
+{
+  rustPlatform,
+  lib,
+  fetchFromSourcehut,
+  pam,
+  scdoc,
+  installShellFiles,
+  # legacy passthrus
+  greetd,
+  gtkgreet,
+  qtgreet,
+  regreet,
+  tuigreet,
+  wlgreet,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "greetd";
+  version = "0.10.3";
+
+  src = fetchFromSourcehut {
+    owner = "~kennylevinsen";
+    repo = pname;
+    rev = version;
+    sha256 = "sha256-jgvYnjt7j4uubpBxrYM3YiUfF1PWuHAN1kwnv6Y+bMg=";
+  };
+
+  cargoHash = "sha256-JwTLZawY9+M09IDbMPoNUcNrnW1C2OVlEVn1n7ol6dY=";
+
+  nativeBuildInputs = [
+    scdoc
+    installShellFiles
+  ];
+
+  buildInputs = [
+    pam
+  ];
+
+  postInstall = ''
+    for f in man/*; do
+      scdoc < "$f" > "$(sed 's/-\([0-9]\)\.scd$/.\1/' <<< "$f")"
+      rm "$f"
+    done
+    installManPage man/*
+  '';
+
+  # Added 2025-07-23. To be deleted on 26.05
+  passthru = lib.mapAttrs (k: lib.warnOnInstantiate "`greetd.${k}` was renamed to `${k}`") {
+    inherit
+      greetd
+      gtkgreet
+      qtgreet
+      regreet
+      tuigreet
+      wlgreet
+      ;
+  };
+
+  meta = with lib; {
+    description = "Minimal and flexible login manager daemon";
+    longDescription = ''
+      greetd is a minimal and flexible login manager daemon
+      that makes no assumptions about what you want to launch.
+      Comes with agreety, a simple, text-based greeter.
+    '';
+    homepage = "https://sr.ht/~kennylevinsen/greetd/";
+    mainProgram = "greetd";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/by-name/gt/gtkgreet/package.nix b/pkgs/by-name/gt/gtkgreet/package.nix
new file mode 100644
index 000000000000..425e4c1790b3
--- /dev/null
+++ b/pkgs/by-name/gt/gtkgreet/package.nix
@@ -0,0 +1,65 @@
+{
+  stdenv,
+  lib,
+  fetchFromSourcehut,
+  wrapGAppsHook3,
+  pkg-config,
+  cmake,
+  meson,
+  ninja,
+  gtk3,
+  gtk-layer-shell,
+  json_c,
+  librsvg,
+  scdoc,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "gtkgreet";
+  version = "0.8";
+
+  src = fetchFromSourcehut {
+    owner = "~kennylevinsen";
+    repo = pname;
+    rev = version;
+    sha256 = "sha256-GKBYql0hzqB6uY87SsAqHwf3qLAr7xznMnAjRtP4HS8=";
+  };
+
+  depsBuildBuild = [ pkg-config ];
+  nativeBuildInputs = [
+    pkg-config
+    meson
+    ninja
+    cmake
+    scdoc
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    gtk3
+    gtk-layer-shell
+    json_c
+    librsvg
+  ];
+
+  mesonFlags = [
+    "-Dlayershell=enabled"
+  ];
+
+  postPatch = ''
+    substituteInPlace meson.build \
+      --replace "dependency('scdoc'," "dependency('scdoc', native:true,"
+  '';
+
+  # G_APPLICATION_FLAGS_NONE is deprecated in GLib 2.73.3+.
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=deprecated-declarations";
+
+  meta = with lib; {
+    description = "GTK based greeter for greetd, to be run under cage or similar";
+    homepage = "https://git.sr.ht/~kennylevinsen/gtkgreet";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ ];
+    platforms = platforms.linux;
+    mainProgram = "gtkgreet";
+  };
+}
diff --git a/pkgs/by-name/qt/qtgreet/package.nix b/pkgs/by-name/qt/qtgreet/package.nix
new file mode 100644
index 000000000000..40068bec30ec
--- /dev/null
+++ b/pkgs/by-name/qt/qtgreet/package.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  meson,
+  ninja,
+  pkg-config,
+  kdePackages,
+  qt6,
+  dfl-ipc,
+  dfl-utils,
+  dfl-applications,
+  dfl-login1,
+  mpvSupport ? true,
+  mpv,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "qtgreet";
+  version = "2.0.4";
+
+  src = fetchFromGitLab {
+    owner = "marcusbritanicus";
+    repo = "QtGreet";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-5csKvBiffW+yHuNyFqxOE5bcsTWlyoLwFxuPH0WlFAE=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    qt6.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    kdePackages.wayqt
+    qt6.qtbase
+    dfl-ipc
+    dfl-utils
+    dfl-applications
+    dfl-login1
+  ]
+  ++ lib.optionals mpvSupport [ mpv ];
+
+  mesonFlags = [
+    (lib.mesonOption "dynpath" "${placeholder "out"}/var/lib/qtgreet")
+  ];
+
+  meta = {
+    description = "Qt based greeter for greetd, to be run under wayfire or similar wlr-based compositors";
+    homepage = "https://gitlab.com/marcusbritanicus/QtGreet";
+    changelog = "https://gitlab.com/marcusbritanicus/QtGreet/-/blob/${finalAttrs.src.rev}/Changelog";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ arthsmn ];
+    mainProgram = "qtgreet";
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/by-name/re/regreet/package.nix b/pkgs/by-name/re/regreet/package.nix
new file mode 100644
index 000000000000..0872941b8cb3
--- /dev/null
+++ b/pkgs/by-name/re/regreet/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  wrapGAppsHook4,
+  glib,
+  gtk4,
+  pango,
+  librsvg,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "regreet";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "rharish101";
+    repo = "ReGreet";
+    rev = version;
+    hash = "sha256-f8Xvno5QqmWz4SUiFYDvs8lFU1ZaqQ8gpTaVzWxW4T8=";
+  };
+
+  cargoHash = "sha256-abCQ3RsnZ/a1DbjQFOiA7Xs7bbqSJxwNps8yV6Q4FIw=";
+
+  buildFeatures = [ "gtk4_8" ];
+
+  nativeBuildInputs = [
+    pkg-config
+    wrapGAppsHook4
+  ];
+  buildInputs = [
+    glib
+    gtk4
+    pango
+    librsvg
+  ];
+
+  meta = with lib; {
+    description = "Clean and customizable greeter for greetd";
+    homepage = "https://github.com/rharish101/ReGreet";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ fufexan ];
+    platforms = platforms.linux;
+    mainProgram = "regreet";
+  };
+}
diff --git a/pkgs/by-name/tu/tuigreet/package.nix b/pkgs/by-name/tu/tuigreet/package.nix
new file mode 100644
index 000000000000..19ca3c8b592d
--- /dev/null
+++ b/pkgs/by-name/tu/tuigreet/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+
+  installShellFiles,
+  scdoc,
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "tuigreet";
+  version = "0.9.1";
+
+  src = fetchFromGitHub {
+    owner = "apognu";
+    repo = "tuigreet";
+    rev = "refs/tags/${version}";
+    sha256 = "sha256-e0YtpakEaaWdgu+bMr2VFoUc6+SUMFk4hYtSyk5aApY=";
+  };
+
+  cargoHash = "sha256-w6ZOqpwogKoN4oqqI1gFqY8xAnfvhEBVaL8/6JXpKXs=";
+
+  nativeBuildInputs = [
+    installShellFiles
+    scdoc
+  ];
+
+  postInstall = ''
+    scdoc < contrib/man/tuigreet-1.scd > tuigreet.1
+    installManPage tuigreet.1
+  '';
+
+  meta = {
+    description = "Graphical console greeter for greetd";
+    homepage = "https://github.com/apognu/tuigreet";
+    changelog = "https://github.com/apognu/tuigreet/releases/tag/${version}";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ ];
+    platforms = lib.platforms.linux;
+    mainProgram = "tuigreet";
+  };
+}
diff --git a/pkgs/by-name/wl/wlgreet/package.nix b/pkgs/by-name/wl/wlgreet/package.nix
new file mode 100644
index 000000000000..9f5820148b32
--- /dev/null
+++ b/pkgs/by-name/wl/wlgreet/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromSourcehut,
+  autoPatchelfHook,
+  gcc-unwrapped,
+  wayland,
+  libxkbcommon,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "wlgreet";
+  version = "0.5.0";
+
+  src = fetchFromSourcehut {
+    owner = "~kennylevinsen";
+    repo = pname;
+    rev = version;
+    hash = "sha256-TQTHFBOTxtSuzrAG4cjZ9oirl80xc0rPdYeLJ0t39DQ=";
+  };
+
+  cargoHash = "sha256-ITo9qvcT5aOybWLV7kn9BZbux6uxx1RwRGWCGQYdZ2I=";
+
+  nativeBuildInputs = [ autoPatchelfHook ];
+  buildInputs = [ gcc-unwrapped ];
+
+  runtimeDependencies = map lib.getLib [
+    gcc-unwrapped
+    wayland
+    libxkbcommon
+  ];
+
+  meta = with lib; {
+    description = "Raw wayland greeter for greetd, to be run under sway or similar";
+    mainProgram = "wlgreet";
+    homepage = "https://git.sr.ht/~kennylevinsen/wlgreet";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 15b7b79653f4..a25f98d102d0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12086,20 +12086,6 @@ with pkgs;
   };
   gnuradioPackages = lib.recurseIntoAttrs gnuradio.pkgs;
 
-  greetd = recurseIntoAttrs (
-    {
-      greetd = callPackage ../applications/display-managers/greetd { };
-      gtkgreet = callPackage ../applications/display-managers/greetd/gtkgreet.nix { };
-      qtgreet = callPackage ../applications/display-managers/greetd/qtgreet.nix { };
-      regreet = callPackage ../applications/display-managers/greetd/regreet.nix { };
-      tuigreet = callPackage ../applications/display-managers/greetd/tuigreet.nix { };
-      wlgreet = callPackage ../applications/display-managers/greetd/wlgreet.nix { };
-    }
-    // lib.optionalAttrs config.allowAliases {
-      dlm = throw "greetd.dlm has been removed as it is broken and abandoned upstream"; # Added 2024-07-15
-    }
-  );
-
   goldendict = libsForQt5.callPackage ../applications/misc/goldendict { };
   goldendict-ng = qt6Packages.callPackage ../applications/misc/goldendict-ng { };
 
