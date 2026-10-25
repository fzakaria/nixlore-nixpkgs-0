From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] pomodoro-gtk: drop
Date: Sun, 25 Oct 2026 16:14:14 +0000
Message-ID: <578874.patch.19a1cc83f0a8@nixpkgs.nixlore.dev>
In-Reply-To: <578874@nixpkgs.nixlore.dev>
References: <578874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578874/commits/19a1cc83f0a851d6462505413757f307355f4cc0
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package depends on libgda, which has been
effectively unmaintained upstream since December 2023 [1], which I find
problematic for a database client library.

Additionally, pomodoro-gtk itself is unmaintained upstream at the
time of writing [2].

[1] https://gitlab.gnome.org/GNOME/libgda/-/commits/master
[2] https://gitlab.com/idevecore/pomodoro
---
 pkgs/by-name/po/pomodoro-gtk/package.nix | 64 ------------------------
 pkgs/top-level/aliases.nix               |  1 +
 2 files changed, 1 insertion(+), 64 deletions(-)
 delete mode 100644 pkgs/by-name/po/pomodoro-gtk/package.nix

diff --git a/pkgs/by-name/po/pomodoro-gtk/package.nix b/pkgs/by-name/po/pomodoro-gtk/package.nix
deleted file mode 100644
index e31da5221375..000000000000
--- a/pkgs/by-name/po/pomodoro-gtk/package.nix
+++ /dev/null
@@ -1,64 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitLab,
-  meson,
-  ninja,
-  pkg-config,
-  gjs,
-  gobject-introspection,
-  blueprint-compiler,
-  wrapGAppsHook4,
-  desktop-file-utils,
-  libadwaita,
-  libgda6,
-  gsound,
-  gst_all_1,
-  libportal-gtk4,
-}:
-
-stdenv.mkDerivation {
-  pname = "pomodoro-gtk";
-  version = "1.4.1";
-
-  src = fetchFromGitLab {
-    owner = "idevecore";
-    repo = "pomodoro";
-    rev = "44b724557539084991f3eb55b9593053a2c73eba"; # author didn't make a tag
-    fetchSubmodules = true;
-    hash = "sha256-krVRVMrrzuqPY/3P9dCz7rVCCW7/j5cpT95XniGpBEs=";
-  };
-
-  postPatch = ''
-    patchShebangs --build troll/gjspack/bin/gjspack
-  '';
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-    gjs # runtime for gjspack
-    gobject-introspection
-    blueprint-compiler
-    wrapGAppsHook4
-    desktop-file-utils
-  ];
-
-  buildInputs = [
-    gjs
-    libadwaita
-    libgda6
-    gsound
-    gst_all_1.gst-plugins-base
-    libportal-gtk4
-  ];
-
-  meta = {
-    description = "Simple and intuitive timer application (also named Planytimer)";
-    homepage = "https://gitlab.com/idevecore/pomodoro";
-    license = lib.licenses.gpl3Plus;
-    mainProgram = "pomodoro";
-    maintainers = with lib.maintainers; [ aleksana ];
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index c1ecccdb7f0b..4c8596d6d25d 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2255,6 +2255,7 @@ mapAliases {
   polyml56 = throw "'polyml56' has been deprecated in favor of polyml"; # Added 2026-06-01
   polyml57 = throw "'polyml57' has been deprecated in favor of polyml"; # Added 2026-06-01
   polypane = throw "'polypane' has been removed due to lack of maintenance in nixpkgs"; # Added 2025-06-25
+  pomodoro-gtk = throw "'pomodoro-gtk' has been removed as it was unmaintained upstream and depended on the unmaintained libgda database client library"; # Added 2026-10-25
   popcorntime = throw "'popcorntime' has been removed since the upstream project has been forked"; # Added 2026-09-03
   poppler_utils = throw "'poppler_utils' has been renamed to/replaced by 'poppler-utils'"; # Converted to throw 2025-10-27
   popura = throw "'popura' is abandoned upstream and in nixpkgs and has been removed"; # Added 2026-01-15
