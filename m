From: "zendo" <linzway@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dynamic-wallpaper: drop
Date: Fri, 11 Dec 2026 11:28:37 +0000
Message-ID: <600740.patch.4bb9702d97b0@nixpkgs.nixlore.dev>
In-Reply-To: <600740@nixpkgs.nixlore.dev>
References: <600740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600740/commits/4bb9702d97b02e9d4c6a6935ae4336cfbc08dd13
X-GitHub-Login: zendo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dy/dynamic-wallpaper/package.nix | 66 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 2 files changed, 1 insertion(+), 66 deletions(-)
 delete mode 100644 pkgs/by-name/dy/dynamic-wallpaper/package.nix

diff --git a/pkgs/by-name/dy/dynamic-wallpaper/package.nix b/pkgs/by-name/dy/dynamic-wallpaper/package.nix
deleted file mode 100644
index c5bbf9a119ff..000000000000
--- a/pkgs/by-name/dy/dynamic-wallpaper/package.nix
+++ /dev/null
@@ -1,66 +0,0 @@
-{
-  lib,
-  python3,
-  fetchFromGitHub,
-  meson,
-  ninja,
-  pkg-config,
-  blueprint-compiler,
-  wrapGAppsHook4,
-  appstream-glib,
-  desktop-file-utils,
-  glib,
-  gtk4,
-  libadwaita,
-  librsvg,
-}:
-
-python3.pkgs.buildPythonApplication (finalAttrs: {
-  pname = "dynamic-wallpaper";
-  version = "0.1.0";
-  pyproject = false;
-
-  src = fetchFromGitHub {
-    owner = "dusansimic";
-    repo = "dynamic-wallpaper";
-    rev = finalAttrs.version;
-    hash = "sha256-DAdx34EYO8ysQzbWrAIPoghhibwFtoqCi8oyDVyO5lk=";
-  };
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-    blueprint-compiler
-    wrapGAppsHook4
-    appstream-glib
-    desktop-file-utils
-  ];
-
-  buildInputs = [
-    glib
-    gtk4
-    libadwaita
-    librsvg
-  ];
-
-  propagatedBuildInputs = with python3.pkgs; [
-    pygobject3
-  ];
-
-  # Prevent double wrapping
-  dontWrapGApps = true;
-
-  preFixup = ''
-    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
-  '';
-
-  meta = {
-    description = "Dynamic wallpaper maker for Gnome";
-    homepage = "https://github.com/dusansimic/dynamic-wallpaper";
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
-    mainProgram = "me.dusansimic.DynamicWallpaper";
-    maintainers = with lib.maintainers; [ zendo ];
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index d5e0d4531ceb..2b5c9a210b39 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -797,6 +797,7 @@ mapAliases {
   dump1090 = throw "'dump1090' has been renamed to/replaced by 'dump1090-fa'"; # Converted to throw 2025-10-27
   dune_1 = throw "'dune_1' has been removed"; # Added 2025-11-13
   dxmt = throw "dxmt has been removed as it only supported x86_64-darwin"; # Added 2026-07-12
+  dynamic-wallpaper = throw "'dynamic-wallpaper' has been removed as it was unmaintained upstream"; # Added 2026-12-11
   e17gtk = throw "'e17gtk' has been removed because it was archived upstream."; # Added 2026-01-15
   e-search = throw "'e-search' has been removed due to outdated KF5 dependencies"; # Added 2026-05-01
   eagle = throw "'eagle' has been removed because official support ends 2026-06-07. It depended on qt5 webengine, which was removed for its numerous security issues. For more details, see the autodesk announcement at https://www.autodesk.com/support/technical/article/caas/sfdcarticles/sfdcarticles/Autodesk-EAGLE-Announcement-Next-steps-and-FAQ.html"; # Added 2026-04-26
