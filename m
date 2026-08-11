From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/bluetooth: add bluez experimental option
Date: Tue, 11 Aug 2026 14:26:21 +0000
Message-ID: <551512.patch.07bcb4108309@nixpkgs.nixlore.dev>
In-Reply-To: <551512@nixpkgs.nixlore.dev>
References: <551512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551512/commits/07bcb41083094f06e9982ed8084c428ef5f47cfe
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/bluetooth.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/hardware/bluetooth.nix b/nixos/modules/services/hardware/bluetooth.nix
index ca89737e35fd..bc012b913a3a 100644
--- a/nixos/modules/services/hardware/bluetooth.nix
+++ b/nixos/modules/services/hardware/bluetooth.nix
@@ -54,6 +54,8 @@ in
 
       hsphfpd.enable = mkEnableOption "support for hsphfpd[-prototype] implementation";
 
+      experimental.enable = mkEnableOption "support for experimental D-Bus interfaces";
+
       powerOnBoot = mkOption {
         type = types.bool;
         default = true;
@@ -116,6 +118,13 @@ in
   ###### implementation
 
   config = mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = cfg.experimental.enable -> lib.elem "--enable-experimental" cfg.package.configureFlags;
+        message = "hardware.bluetooth.experimental.enable requires bluez-experimental";
+      }
+    ];
+
     environment.systemPackages = [ package ] ++ optional cfg.hsphfpd.enable pkgs.hsphfpd;
 
     environment.etc."bluetooth/input.conf".source = cfgFmt.generate "input.conf" cfg.input;
@@ -138,7 +147,8 @@ in
             "-f"
             "/etc/bluetooth/main.conf"
           ]
-          ++ optional hasDisabledPlugins "--noplugin=${concatStringsSep "," cfg.disabledPlugins}";
+          ++ optional hasDisabledPlugins "--noplugin=${concatStringsSep "," cfg.disabledPlugins}"
+          ++ optional cfg.experimental.enable "--experimental";
         in
         {
           wantedBy = [ "bluetooth.target" ];
