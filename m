From: "Florian Franzen" <Florian.Franzen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] nixos/regreet: drop the gnome-themes-extra default
Date: Wed, 30 Sep 2026 03:20:39 +0000
Message-ID: <568480.patch.c3f1ae096989@nixpkgs.nixlore.dev>
In-Reply-To: <568480@nixpkgs.nixlore.dev>
References: <568480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568480/commits/c3f1ae096989a990842da34149819a1585bc790a
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5)
---
 .../manual/release-notes/rl-2611.section.md   |  2 ++
 .../services/display-managers/regreet.nix     | 20 ++++++++++++-------
 2 files changed, 15 insertions(+), 7 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 26a2ab83da50..9dee1bac2f5f 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -321,6 +321,8 @@
 
 - `programs.regreet` has been renamed to `services.displayManager.regreet`.
 
+- [`services.displayManager.regreet.theme.package`](#opt-services.displayManager.regreet.theme.package) no longer defaults to `gnome-themes-extra`. GTK4 resolves the `Adwaita`, `Adwaita-dark` and `HighContrast` theme names itself, so regreet no longer installs those theme files system-wide. Add `environment.systemPackages = [ pkgs.gnome-themes-extra ];` if the rest of your environment relies on them.
+
 - `services.harmonia` gained [`gc`](#opt-services.harmonia.gc.enable) options that run `harmonia-gc`, a faster reimplementation of `nix-collect-garbage`, either on demand via `harmonia-gc.service` or on a timer with `services.harmonia.gc.automatic` as an alternative to `nix.gc.automatic`.
 
 - `komodo` has been updated to the v2 release line (2.x). See the [upstream v1 → v2 upgrade guide](https://github.com/moghtech/komodo/releases/tag/v2.0.0).
diff --git a/nixos/modules/services/display-managers/regreet.nix b/nixos/modules/services/display-managers/regreet.nix
index 6ad452badbc6..4558003c917a 100644
--- a/nixos/modules/services/display-managers/regreet.nix
+++ b/nixos/modules/services/display-managers/regreet.nix
@@ -67,11 +67,18 @@ in
     };
 
     theme = {
-      package = lib.mkPackageOption pkgs "gnome-themes-extra" { } // {
-        description = ''
-          The package that provides the theme given in the name option.
-        '';
-      };
+      package =
+        lib.mkPackageOption pkgs "GTK theme" {
+          nullable = true;
+          default = null;
+        }
+        // {
+          description = ''
+            The package that provides the theme given in the name option. Not needed
+            for `Adwaita`, `Adwaita-dark`, `HighContrast` and `HighContrastInverse`,
+            which GTK4 provides itself.
+          '';
+        };
 
       name = lib.mkOption {
         type = lib.types.str;
@@ -140,8 +147,7 @@ in
   };
 
   config = lib.mkIf cfg.enable {
-    environment.systemPackages = [
-      cfg.theme.package
+    environment.systemPackages = lib.optional (cfg.theme.package != null) cfg.theme.package ++ [
       cfg.iconTheme.package
       cfg.cursorTheme.package
     ];
