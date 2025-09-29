From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/cardboard: drop
Date: Mon, 29 Sep 2025 01:32:28 +0000
Message-ID: <447042.patch.66b171eeec57@nixpkgs.nixlore.dev>
In-Reply-To: <447042@nixpkgs.nixlore.dev>
References: <447042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447042/commits/66b171eeec5741d600b369312d7495f6c3be6af7
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Corresponding package has been marked broken for a full release cycle.

Dropping per RFC 180.
---
 .../manual/release-notes/rl-2511.section.md   |  2 ++
 nixos/modules/module-list.nix                 |  1 -
 nixos/modules/programs/wayland/cardboard.nix  | 31 -------------------
 nixos/modules/rename.nix                      |  4 +++
 4 files changed, 6 insertions(+), 32 deletions(-)
 delete mode 100644 nixos/modules/programs/wayland/cardboard.nix

diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
index 73317da2b100..904fe270a5fb 100644
--- a/nixos/doc/manual/release-notes/rl-2511.section.md
+++ b/nixos/doc/manual/release-notes/rl-2511.section.md
@@ -174,6 +174,8 @@
 
 - `programs.goldwarden` has been removed, due to the software not working with newer versions of the Bitwarden and Vaultwarden servers, as well as it being abandoned upstream.
 
+- The `cardboard` package and `programs.cardboard` module were removed due to the package having been broken since at least November 2024.
+
 - The default `kops` version is now 1.33.0 and versions 1.30 and older have been dropped. See [Upgrading Kubernetes](https://kops.sigs.k8s.io/tutorial/upgrading-kubernetes/) for instructions on how to update kOps.
 
 - `programs.skim.fuzzyCompletions` has been removed in favor of adding the completions to the package itself.
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 043132db23c2..2a11cee90566 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -337,7 +337,6 @@
   ./programs/vivid.nix
   ./programs/vscode.nix
   ./programs/wavemon.nix
-  ./programs/wayland/cardboard.nix
   ./programs/wayland/dwl.nix
   ./programs/wayland/gtklock.nix
   ./programs/wayland/hyprland.nix
diff --git a/nixos/modules/programs/wayland/cardboard.nix b/nixos/modules/programs/wayland/cardboard.nix
deleted file mode 100644
index 84fe878dc1f8..000000000000
--- a/nixos/modules/programs/wayland/cardboard.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{
-  config,
-  lib,
-  pkgs,
-  ...
-}:
-
-let
-  cfg = config.programs.cardboard;
-in
-{
-  meta.maintainers = with lib.maintainers; [ ];
-
-  options.programs.cardboard = {
-    enable = lib.mkEnableOption "cardboard";
-
-    package = lib.mkPackageOption pkgs "cardboard" { };
-  };
-
-  config = lib.mkIf cfg.enable (
-    lib.mkMerge [
-      {
-        environment.systemPackages = [ cfg.package ];
-
-        # To make a cardboard session available for certain DMs like SDDM
-        services.displayManager.sessionPackages = [ cfg.package ];
-      }
-      (import ./wayland-session.nix { inherit lib pkgs; })
-    ]
-  );
-}
diff --git a/nixos/modules/rename.nix b/nixos/modules/rename.nix
index 10651b211405..c675b14374f0 100644
--- a/nixos/modules/rename.nix
+++ b/nixos/modules/rename.nix
@@ -58,6 +58,10 @@ in
       "networking"
       "wicd"
     ] "The corresponding package was removed from nixpkgs.")
+    (mkRemovedOptionModule [
+      "programs"
+      "cardboard"
+    ] "The corresponding package was removed from nixpkgs.")
     (mkRemovedOptionModule [
       "programs"
       "gnome-documents"
