From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/envision: drop
Date: Thu, 01 Oct 2026 20:20:47 +0000
Message-ID: <569161.patch.dac4711d9298@nixpkgs.nixlore.dev>
In-Reply-To: <569161@nixpkgs.nixlore.dev>
References: <569161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569161/commits/dac4711d92981d538472b8a730fd39a7b9edcbc3
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 .../manual/release-notes/rl-2411.section.md   |  2 +-
 .../manual/release-notes/rl-2611.section.md   |  2 +
 nixos/modules/module-list.nix                 |  1 -
 nixos/modules/programs/envision.nix           | 50 -------------------
 nixos/modules/rename.nix                      |  4 ++
 5 files changed, 7 insertions(+), 52 deletions(-)
 delete mode 100644 nixos/modules/programs/envision.nix

diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
index 4b3044a950b6..b96e012b72f2 100644
--- a/nixos/doc/manual/release-notes/rl-2411.section.md
+++ b/nixos/doc/manual/release-notes/rl-2411.section.md
@@ -165,7 +165,7 @@
 
 - [Pingvin Share](https://github.com/stonith404/pingvin-share), a self-hosted file sharing platform and an alternative for WeTransfer. Available as `services.pingvin-share`.
 
-- [Envision](https://gitlab.com/gabmus/envision), a UI for building, configuring and running Monado, the open source OpenXR runtime. Available as [programs.envision](#opt-programs.envision.enable).
+- [Envision](https://gitlab.com/gabmus/envision), a UI for building, configuring and running Monado, the open source OpenXR runtime. Available as `programs.envision`.
 
 - [Localsend](https://localsend.org/), an open source cross-platform alternative to AirDrop. Available as [programs.localsend](#opt-programs.localsend.enable).
 
diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index ace676c87312..ac1f98ad2d54 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -289,6 +289,8 @@
 
 - `wivrn` has dropped support for PulseAudio in 26.9. WiVRn now only supports audio through PipeWire.
 
+- `programs.envision` has been removed because the `envision` package was unmaintained and thus dropped from nixpkgs.
+
 - The `extraArgs` and `check` arguments to `nixos/lib/eval-config.nix` (and therefore to `lib.nixosSystem`) have been removed after being deprecated with a warning since 2021. Passing them is now an evaluation error. Instead of `extraArgs`, set `config._module.args`; instead of `check = false`, set `config._module.check = false`. The `extraArgs` attribute on the resulting configuration has been removed as well.
 
 - Rustical migrates from `settings.http.host` and `settings.http.port` to `settings.http.bind` to support UNIX domain sockets as well as TCP sockets in one setting.
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 0f7c555e62b1..d2fe1f6bd7ee 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -214,7 +214,6 @@
   ./programs/dux-search.nix
   ./programs/ente-auth.nix
   ./programs/environment.nix
-  ./programs/envision.nix
   ./programs/ergohaven-entropy.nix
   ./programs/evince.nix
   ./programs/extra-container.nix
diff --git a/nixos/modules/programs/envision.nix b/nixos/modules/programs/envision.nix
deleted file mode 100644
index b31980f03eb8..000000000000
--- a/nixos/modules/programs/envision.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{
-  config,
-  lib,
-  pkgs,
-  ...
-}:
-
-let
-  cfg = config.programs.envision;
-in
-{
-
-  options = {
-    programs.envision = {
-      enable = lib.mkEnableOption "envision";
-
-      package = lib.mkPackageOption pkgs "envision" { };
-
-      openFirewall = lib.mkEnableOption "the default ports in the firewall for the WiVRn server" // {
-        default = true;
-      };
-    };
-  };
-
-  config = lib.mkIf cfg.enable {
-    services.avahi = {
-      enable = true;
-      publish = {
-        enable = true;
-        userServices = true;
-      };
-    };
-
-    services.udev = {
-      enable = true;
-      packages = with pkgs; [
-        xr-hardware
-      ];
-    };
-
-    environment.systemPackages = [ cfg.package ];
-
-    networking.firewall = lib.mkIf cfg.openFirewall {
-      allowedTCPPorts = [ 9757 ];
-      allowedUDPPorts = [ 9757 ];
-    };
-  };
-
-  meta.maintainers = pkgs.envision.meta.maintainers;
-}
diff --git a/nixos/modules/rename.nix b/nixos/modules/rename.nix
index 8a9dc7bd473a..031e260c057d 100644
--- a/nixos/modules/rename.nix
+++ b/nixos/modules/rename.nix
@@ -104,6 +104,10 @@ in
       "services"
       "podgrab"
     ] "The corresponding package was removed from nixpkgs.") # added 2026-10-02
+    (mkRemovedOptionModule [
+      "programs"
+      "envision"
+    ] "'envision' has been removed from nixpkgs.")
     (mkRemovedOptionModule [
       "programs"
       "goldwarden"
