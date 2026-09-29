From: "Florian Franzen" <Florian.Franzen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pop-gtk-theme: reinit at 5.5.1
Date: Tue, 29 Sep 2026 22:20:49 +0000
Message-ID: <568404.patch.e7902a5e2494@nixpkgs.nixlore.dev>
In-Reply-To: <568404@nixpkgs.nixlore.dev>
References: <568404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568404/commits/e7902a5e2494ac132fb0eab308d27e93c6adfbf3
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5)
---
 pkgs/by-name/po/pop-gtk-theme/package.nix | 60 +++++++++++++++++++++++
 pkgs/top-level/aliases.nix                |  1 -
 2 files changed, 60 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/po/pop-gtk-theme/package.nix

diff --git a/pkgs/by-name/po/pop-gtk-theme/package.nix b/pkgs/by-name/po/pop-gtk-theme/package.nix
new file mode 100644
index 000000000000..25dfe99832f4
--- /dev/null
+++ b/pkgs/by-name/po/pop-gtk-theme/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  glib,
+  meson,
+  ninja,
+  nix-update-script,
+  python3,
+  sassc,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "pop-gtk-theme";
+  version = "5.5.1";
+
+  src = fetchFromGitHub {
+    owner = "pop-os";
+    repo = "gtk-theme";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-I8yujsRiLbDDNrCeWbOHPE+kfypH39DPNkYaRC3WA+s=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    glib # for glib-compile-resources
+    meson
+    ninja
+    python3
+    sassc
+  ];
+
+  postPatch = ''
+    patchShebangs gnome-shell
+
+    # The GTK2 theme needs gtk-engine-murrine, which is no longer packaged.
+    # Replace with -Dgtk2=false once merged:
+    # https://github.com/pop-os/gtk-theme/pull/610
+    substituteInPlace gtk/src/dark/meson.build gtk/src/light/meson.build \
+      --replace-fail "subdir('gtk-2.0')" ""
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "System76 Pop GTK theme";
+    homepage = "https://github.com/pop-os/gtk-theme";
+    license =
+      with lib.licenses;
+      AND [
+        gpl3Plus # most of the theme
+        lgpl21Plus # the GTK3 stylesheets, derived from upstream Adwaita
+        cc-by-sa-40 # the SVG assets and the sound theme
+      ];
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ FlorianFranzen ];
+  };
+})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 4d37d58656ef..117ff1cdbfb5 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2121,7 +2121,6 @@ mapAliases {
   polyml56 = throw "'polyml56' has been deprecated in favor of polyml"; # Added 2026-06-01
   polyml57 = throw "'polyml57' has been deprecated in favor of polyml"; # Added 2026-06-01
   polypane = throw "'polypane' has been removed due to lack of maintenance in nixpkgs"; # Added 2025-06-25
-  pop-gtk-theme = throw "'pop-gtk-theme' has been removed because it depended on 'gtk-engine-murrine', which was removed because it was unmaintained upstream and depended on GTK 2."; # Added 2026-07-22
   popcorntime = throw "'popcorntime' has been removed since the upstream project has been forked"; # Added 2026-09-03
   poppler_utils = throw "'poppler_utils' has been renamed to/replaced by 'poppler-utils'"; # Converted to throw 2025-10-27
   popura = throw "'popura' is abandoned upstream and in nixpkgs and has been removed"; # Added 2026-01-15
