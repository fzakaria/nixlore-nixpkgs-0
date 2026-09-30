From: "Florian Franzen" <Florian.Franzen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rose-pine-gtk-theme: reinit at 2.2.0
Date: Wed, 30 Sep 2026 02:03:26 +0000
Message-ID: <568466.patch.3af5dc50d4fb@nixpkgs.nixlore.dev>
In-Reply-To: <568466@nixpkgs.nixlore.dev>
References: <568466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568466/commits/3af5dc50d4fbd5cf592ab218c29b3ed6b6fced0a
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5)
---
 .../ro/rose-pine-gtk-theme/package.nix        | 51 +++++++++++++++++++
 pkgs/top-level/aliases.nix                    |  1 -
 2 files changed, 51 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/ro/rose-pine-gtk-theme/package.nix

diff --git a/pkgs/by-name/ro/rose-pine-gtk-theme/package.nix b/pkgs/by-name/ro/rose-pine-gtk-theme/package.nix
new file mode 100644
index 000000000000..a2e287086431
--- /dev/null
+++ b/pkgs/by-name/ro/rose-pine-gtk-theme/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "rose-pine-gtk-theme";
+  version = "2.2.0";
+
+  src = fetchFromGitHub {
+    owner = "rose-pine";
+    repo = "gtk";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-vCWs+TOVURl18EdbJr5QAHfB+JX9lYJ3TPO6IklKeFE=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  # avoid the makefile which is only for theme maintainers
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    # gtk-2.0 is skipped: it needs gtk-engine-murrine, which is no longer packaged.
+    shopt -s extglob
+
+    variants=("rose-pine" "rose-pine-dawn" "rose-pine-moon")
+    for n in "''${variants[@]}"; do
+      install -d "$out/share/themes/$n/gtk-4.0"
+      cp -r $src/gtk3/"$n"-gtk/!(gtk-2.0) "$out/share/themes/$n"
+      cp -r $src/gtk4/"$n".css "$out/share/themes/$n/gtk-4.0/gtk.css"
+    done
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Rosé Pine theme for GTK";
+    homepage = "https://github.com/rose-pine/gtk";
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ FlorianFranzen ];
+  };
+})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 4d37d58656ef..5a3fbdc2c196 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2300,7 +2300,6 @@ mapAliases {
   rofi-wayland-unwrapped = throw "'rofi-wayland-unwrapped' has been merged into 'rofi-unwrapped'"; # Added 2025-09-06
   romdirfs = throw "'romdirfs' has been removed as it is unmaintained, and depends on fuse2"; # Added 2026-05-05
   root5 = throw "root5 has been removed from nixpkgs because it's a legacy version"; # Added 2025-07-17
-  rose-pine-gtk-theme = throw "'rose-pine-gtk-theme' has been removed because it depended on 'gtk-engine-murrine', which was removed because it was unmaintained upstream and depended on GTK 2."; # Added 2026-07-22
   rote = throw "rote has been removed due to lack of upstream maintenance"; # Added 2025-09-10
   rott = throw "'rott' has been dropped in favor of its maintained fork 'taradino'"; # Added 2026-01-25
   rott-shareware = throw "'rott-shareware' has been dropped in favor of its maintained fork 'taradino-shareware'"; # Added 2026-01-25
