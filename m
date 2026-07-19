From: "Thibaut Bracquart" <202062783+tbracquart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/kdeconnect: add openFirewall option
Date: Sun, 19 Jul 2026 07:50:27 +0000
Message-ID: <543442.patch.7008741788d8@nixpkgs.nixlore.dev>
In-Reply-To: <543442@nixpkgs.nixlore.dev>
References: <543442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543442/commits/7008741788d8de4fed009bb66e2d25f901249544
X-GitHub-Login: tbracquart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |  2 +
 nixos/modules/programs/kdeconnect.nix         | 37 ++++++++++++++-----
 2 files changed, 29 insertions(+), 10 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 722d369338ec..9de72ec3d3c6 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -576,6 +576,8 @@ The above example can be migrated via the following structured code block:
 
 - `zoneminder` has been updated to 1.38.x release. See [upstream release note](https://github.com/ZoneMinder/zoneminder/releases/tag/1.38.0). While database migration should happen automatically, it's recommended that you make a backup of the database before upgrading your system.
 
+- `programs.kdeconnect` gained an [`openFirewall`](#opt-programs.kdeconnect.openFirewall) option (defaults to `true`, preserving previous behavior), allowing the firewall ports (1714-1764) to be opened independently of installing the package.
+
 - The latest available version of Nextcloud is v34 (available as `pkgs.nextcloud34`). The installation logic is as follows:
   - If [`services.nextcloud.package`](#opt-services.nextcloud.package) is specified explicitly, this package will be installed (**recommended**)
   - If `system.stateVersion` is >=26.11, `pkgs.nextcloud34` will be installed by default.
diff --git a/nixos/modules/programs/kdeconnect.nix b/nixos/modules/programs/kdeconnect.nix
index c582e756938e..6c25b8b93059 100644
--- a/nixos/modules/programs/kdeconnect.nix
+++ b/nixos/modules/programs/kdeconnect.nix
@@ -4,13 +4,17 @@
   lib,
   ...
 }:
+let
+  cfg = config.programs.kdeconnect;
+in
 {
   options.programs.kdeconnect = {
     enable = lib.mkEnableOption ''
       kdeconnect.
 
-      Note that it will open the TCP and UDP port from
+      Note that by default it will open the TCP and UDP ports from
       1714 to 1764 as they are needed for it to function properly.
+      See {option}`openFirewall` to control this behavior.
       You can use the {option}`package` to use
       `gnomeExtensions.gsconnect` as an alternative
       implementation if you use Gnome
@@ -19,25 +23,38 @@
       nullable = true;
       example = "gnomeExtensions.gsconnect";
     };
+    openFirewall = lib.mkOption {
+      type = lib.types.bool;
+      default = cfg.enable;
+      defaultText = lib.literalExpression "config.programs.kdeconnect.enable";
+      description = ''
+        Whether to open the required TCP and UDP ports (1714-1764) needed by KDE Connect.
+      '';
+    };
   };
-  config =
-    let
-      cfg = config.programs.kdeconnect;
-    in
-    lib.mkIf cfg.enable {
+  config = lib.mkMerge [
+    (lib.mkIf cfg.enable {
       environment.systemPackages = lib.optionals (cfg.package != null) [
         cfg.package
       ];
       # digitizer plugin requires uinput
       hardware.uinput.enable = lib.mkDefault true;
-      networking.firewall = rec {
+    })
+    (lib.mkIf cfg.openFirewall (
+      let
         allowedTCPPortRanges = [
           {
             from = 1714;
             to = 1764;
           }
         ];
-        allowedUDPPortRanges = allowedTCPPortRanges;
-      };
-    };
+      in
+      {
+        networking.firewall = {
+          inherit allowedTCPPortRanges;
+          allowedUDPPortRanges = allowedTCPPortRanges;
+        };
+      }
+    ))
+  ];
 }
