From: "JuliusFreudenberger" <julius+git@jfreudenberger.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lightdm-gtk-greeter: Set default session
Date: Thu, 02 Jul 2026 18:42:35 +0000
Message-ID: <537905.patch.ffdea0a7f180@nixpkgs.nixlore.dev>
In-Reply-To: <537905@nixpkgs.nixlore.dev>
References: <537905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537905/commits/ffdea0a7f180e896df8fec20c4397dea90dd200b
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lightdm-gtk-greeter 2.0.9 adds a new "default-session" configuration option to configure a default session manager.
Use that configuration option to set the default-session to the value set in `services.displayManager.defaultSession`.
---
 .../services/x11/display-managers/lightdm-greeters/gtk.nix       | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/x11/display-managers/lightdm-greeters/gtk.nix b/nixos/modules/services/x11/display-managers/lightdm-greeters/gtk.nix
index 93726529ca47..5e449a9948da 100644
--- a/nixos/modules/services/x11/display-managers/lightdm-greeters/gtk.nix
+++ b/nixos/modules/services/x11/display-managers/lightdm-greeters/gtk.nix
@@ -27,6 +27,7 @@ let
     cursor-theme-name = ${cfg.cursorTheme.name}
     cursor-theme-size = ${toString cfg.cursorTheme.size}
     background = ${ldmcfg.background}
+    ${optionalString (dmcfg.defaultSession != null) "default-session = ${dmcfg.defaultSession}"}
     ${optionalString (cfg.clock-format != null) "clock-format = ${cfg.clock-format}"}
     ${optionalString (cfg.indicators != null) "indicators = ${concatStringsSep ";" cfg.indicators}"}
     ${optionalString (xcfg.dpi != null) "xft-dpi=${toString xcfg.dpi}"}
