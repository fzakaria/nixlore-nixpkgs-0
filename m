From: "Florian Franzen" <Florian.Franzen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gruvbox-material-gtk-theme: reinit at 0-unstable-2024-08-09
Date: Tue, 29 Sep 2026 23:15:58 +0000
Message-ID: <568425.patch.502f736e8ab4@nixpkgs.nixlore.dev>
In-Reply-To: <568425@nixpkgs.nixlore.dev>
References: <568425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568425/commits/502f736e8ab449cc296b2c25a2e71486fba4ff83
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5)
---
 .../gr/gruvbox-material-gtk-theme/package.nix | 51 +++++++++++++++++++
 pkgs/top-level/aliases.nix                    |  1 -
 2 files changed, 51 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/gr/gruvbox-material-gtk-theme/package.nix

diff --git a/pkgs/by-name/gr/gruvbox-material-gtk-theme/package.nix b/pkgs/by-name/gr/gruvbox-material-gtk-theme/package.nix
new file mode 100644
index 000000000000..40aeff5fee53
--- /dev/null
+++ b/pkgs/by-name/gr/gruvbox-material-gtk-theme/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "gruvbox-material-gtk-theme";
+  version = "0-unstable-2024-08-09";
+
+  src = fetchFromGitHub {
+    owner = "TheGreatMcPain";
+    repo = "gruvbox-material-gtk";
+    rev = "808959bcfe8b9409b49a7f92052198f0882ae8bc";
+    hash = "sha256-NHjE/HI/BJyjrRfoH9gOKIU8HsUIBPV9vyvuW12D01M=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -d "$out/share/icons"
+    cp -a icons/* "$out/share/icons"
+
+    # gtk-2.0 is skipped: it needs gtk-engine-murrine, which is no longer packaged.
+    shopt -s extglob
+
+    for theme in themes/*; do
+      install -d "$out/share/themes/$(basename "$theme")"
+      cp -a "$theme"/!(gtk-2.0) "$out/share/themes/$(basename "$theme")"
+    done
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
+  meta = {
+    description = "GTK Theme based off of the Gruvbox Material colour palette";
+    homepage = "https://github.com/TheGreatMcPain/gruvbox-material-gtk";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ FlorianFranzen ];
+  };
+}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 4d37d58656ef..93d52db08921 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1127,7 +1127,6 @@ mapAliases {
   grpc-health-check = throw "'grpc-health-check' has been removed because the upstream repository was deleted."; # Added 2026-08-23
   grub2_full = throw "'grub2_full' has been renamed to/replaced by 'grub2'"; # Converted to throw 2025-10-27
   grub4dos = throw "'grub4dos' has been removed due to being broken for more than a year; see RFC 180"; # Added 2026-02-05
-  gruvbox-material-gtk-theme = throw "'gruvbox-material-gtk-theme' has been removed because it depended on 'gtk-engine-murrine', which was removed because it was unmaintained upstream and depended on GTK 2."; # Added 2026-07-22
   gscrabble = throw "'gscrabble' has been removed, as it is unmaintained upstream, and broken in nixpkgs"; # Added 2026-01-03
   gsettings-qt = lomiri.gsettings-qt; # Added 2025-12-06
   gshogi = throw "'gshogi' has been removed as it is no longer developed upstream."; # Added 2026-09-04
