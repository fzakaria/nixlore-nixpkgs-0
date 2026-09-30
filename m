From: "Florian Franzen" <Florian.Franzen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lavanda-gtk-theme: reinit at 2024-04-28
Date: Wed, 30 Sep 2026 02:03:12 +0000
Message-ID: <568461.patch.c0a05e44b3ad@nixpkgs.nixlore.dev>
In-Reply-To: <568461@nixpkgs.nixlore.dev>
References: <568461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568461/commits/c0a05e44b3add0d058fc29d8484bda930e0a1992
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5)
---
 pkgs/by-name/la/lavanda-gtk-theme/package.nix | 57 +++++++++++++++++++
 .../la/lavanda-gtk-theme/remove-gtk2.patch    | 14 +++++
 pkgs/top-level/aliases.nix                    |  1 -
 3 files changed, 71 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/la/lavanda-gtk-theme/package.nix
 create mode 100644 pkgs/by-name/la/lavanda-gtk-theme/remove-gtk2.patch

diff --git a/pkgs/by-name/la/lavanda-gtk-theme/package.nix b/pkgs/by-name/la/lavanda-gtk-theme/package.nix
new file mode 100644
index 000000000000..7a82ee57d2da
--- /dev/null
+++ b/pkgs/by-name/la/lavanda-gtk-theme/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  jdupes,
+  nix-update-script,
+  sassc,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "lavanda-gtk-theme";
+  version = "2024-04-28";
+
+  src = fetchFromGitHub {
+    owner = "vinceliuice";
+    repo = "Lavanda-gtk-theme";
+    tag = finalAttrs.version;
+    hash = "sha256-2ryhdgLHSNXdV9QesdB0rpXkr3i2vVqXWDDC5fNuL1c=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    jdupes
+    sassc
+  ];
+
+  # The GTK2 themes need gtk-engine-murrine, which is no longer packaged.
+  # Replace with --no-gtk2 once merged:
+  # https://github.com/vinceliuice/Lavanda-gtk-theme/pull/39
+  patches = [ ./remove-gtk2.patch ];
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -d "$out/share/themes"
+    bash install.sh -d "$out/share/themes"
+
+    jdupes --quiet --link-soft --recurse "$out/share"
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Lavanda gtk theme for linux desktops";
+    homepage = "https://github.com/vinceliuice/Lavanda-gtk-theme";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ FlorianFranzen ];
+  };
+})
diff --git a/pkgs/by-name/la/lavanda-gtk-theme/remove-gtk2.patch b/pkgs/by-name/la/lavanda-gtk-theme/remove-gtk2.patch
new file mode 100644
index 000000000000..6cbf3c69f10e
--- /dev/null
+++ b/pkgs/by-name/la/lavanda-gtk-theme/remove-gtk2.patch
@@ -0,0 +1,14 @@
+--- a/install.sh
++++ b/install.sh
+@@ -122,11 +122,6 @@
+   ln -s assets/process-working.svg process-working.svg
+   ln -s assets/no-notifications.svg no-notifications.svg
+ 
+-  mkdir -p                                                                                   "${THEME_DIR}/gtk-2.0"
+-  cp -r "${SRC_DIR}/main/gtk-2.0/gtkrc${ELSE_DARK:-}"                                        "${THEME_DIR}/gtk-2.0/gtkrc"
+-  cp -r "${SRC_DIR}/main/gtk-2.0/common/"*'.rc'                                              "${THEME_DIR}/gtk-2.0"
+-  cp -r "${SRC_DIR}/assets/gtk-2.0/assets-common${ELSE_DARK:-}"                              "${THEME_DIR}/gtk-2.0/assets"
+-  cp -r "${SRC_DIR}/assets/gtk-2.0/assets${theme}/"*"png"                                    "${THEME_DIR}/gtk-2.0/assets"
+ 
+   mkdir -p                                                                                   "${THEME_DIR}/gtk-3.0"
+   cp -r "${SRC_DIR}/assets/gtk/assets${theme}"                                               "${THEME_DIR}/gtk-3.0/assets"
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 4d37d58656ef..c4fb77935dda 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1337,7 +1337,6 @@ mapAliases {
   LASzip = throw "'LASzip' has been renamed to/replaced by 'laszip'"; # Converted to throw 2025-10-27
   latinmodern-math = throw "'latinmodern-math' has been renamed to/replaced by 'lmmath'"; # Converted to throw 2025-10-27
   latte-dock = throw "'latte-dock' has been removed, as it is only compatible with Plasma 5, which is EOL"; # Added 2025-08-20
-  lavanda-gtk-theme = throw "'lavanda-gtk-theme' has been removed because it depended on 'gtk-engine-murrine', which was removed because it was unmaintained upstream and depended on GTK 2."; # Added 2026-07-22
   layan-gtk-theme = throw "'layan-gtk-theme' has been removed because it depended on 'gtk-engine-murrine', which was removed because it was unmaintained upstream and depended on GTK 2."; # Added 2026-07-22
   layan-kde = throw "'layan-kde' has been removed, as it is only compatible with Plasma 5, which is EOL"; # Added 2025-08-20
   lazarus-qt = throw "'lazarus-qt' has been renamed to/replaced by 'lazarus-qt5'"; # Converted to throw 2025-10-27
