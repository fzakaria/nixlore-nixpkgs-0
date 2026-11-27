From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Revert "nixos: register packages with system dbus services for dbus"
Date: Fri, 27 Nov 2026 11:58:27 +0000
Message-ID: <594071.patch.f2105ed3816d@nixpkgs.nixlore.dev>
In-Reply-To: <594071@nixpkgs.nixlore.dev>
References: <594071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594071/commits/f2105ed3816d9cfa158d934f2f9432209e18c73e
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 453cc37cac12dd67bf2003a13d7f451cf464acdb.
---
 nixos/modules/programs/k3b.nix                                  | 2 --
 nixos/modules/services/audio/alsa.nix                           | 2 --
 nixos/modules/services/audio/pulseaudio.nix                     | 2 --
 nixos/modules/services/hardware/bolt.nix                        | 1 -
 nixos/modules/services/hardware/inputplumber.nix                | 1 -
 nixos/modules/services/hardware/powerstation.nix                | 1 -
 nixos/modules/services/hardware/tlp.nix                         | 2 --
 .../services/home-automation/openthread-border-router.nix       | 2 --
 nixos/modules/services/networking/connman.nix                   | 2 --
 nixos/modules/services/networking/netplan.nix                   | 2 --
 nixos/modules/services/security/usbguard.nix                    | 1 -
 nixos/modules/services/x11/display-managers/xpra.nix            | 2 --
 12 files changed, 20 deletions(-)

diff --git a/nixos/modules/programs/k3b.nix b/nixos/modules/programs/k3b.nix
index 0c07ecf0dde0..f51327dc23cb 100644
--- a/nixos/modules/programs/k3b.nix
+++ b/nixos/modules/programs/k3b.nix
@@ -29,8 +29,6 @@
       cdrtools
     ];
 
-    services.dbus.packages = [ pkgs.kdePackages.k3b ];
-
     security.wrappers = {
       cdrdao = {
         setuid = true;
diff --git a/nixos/modules/services/audio/alsa.nix b/nixos/modules/services/audio/alsa.nix
index 6e56cab259b6..7bd0200e3c02 100644
--- a/nixos/modules/services/audio/alsa.nix
+++ b/nixos/modules/services/audio/alsa.nix
@@ -446,8 +446,6 @@ in
 
       # Install CLI tools and systemd units
       environment.systemPackages = [ pkgs.bluez-alsa ];
-      services.dbus.packages = [ pkgs.bluez-alsa ];
-
       systemd.packages = [ pkgs.bluez-alsa ];
 
       # See Nixpkgs issue #81138
diff --git a/nixos/modules/services/audio/pulseaudio.nix b/nixos/modules/services/audio/pulseaudio.nix
index 02fc203bef94..604c486b91b4 100644
--- a/nixos/modules/services/audio/pulseaudio.nix
+++ b/nixos/modules/services/audio/pulseaudio.nix
@@ -250,8 +250,6 @@ in
 
         environment.systemPackages = [ overriddenPackage ];
 
-        services.dbus.packages = [ overriddenPackage ];
-
         environment.etc = {
           "alsa/conf.d/99-pulseaudio.conf".text = alsaConf;
 
diff --git a/nixos/modules/services/hardware/bolt.nix b/nixos/modules/services/hardware/bolt.nix
index 09c93d0b0c47..3c024b024565 100644
--- a/nixos/modules/services/hardware/bolt.nix
+++ b/nixos/modules/services/hardware/bolt.nix
@@ -27,7 +27,6 @@ in
 
   config = lib.mkIf cfg.enable {
     environment.systemPackages = [ cfg.package ];
-    services.dbus.packages = [ cfg.package ];
     services.udev.packages = [ cfg.package ];
     systemd.packages = [ cfg.package ];
   };
diff --git a/nixos/modules/services/hardware/inputplumber.nix b/nixos/modules/services/hardware/inputplumber.nix
index a83bed35650c..fa281b94261f 100644
--- a/nixos/modules/services/hardware/inputplumber.nix
+++ b/nixos/modules/services/hardware/inputplumber.nix
@@ -17,7 +17,6 @@ in
   config = lib.mkIf cfg.enable {
     environment.systemPackages = [ cfg.package ];
     environment.pathsToLink = [ "/share/inputplumber" ];
-    services.dbus.packages = [ cfg.package ];
 
     systemd.services.inputplumber = {
       description = "InputPlumber Service";
diff --git a/nixos/modules/services/hardware/powerstation.nix b/nixos/modules/services/hardware/powerstation.nix
index a2854a27432b..2ea4c96c6c96 100644
--- a/nixos/modules/services/hardware/powerstation.nix
+++ b/nixos/modules/services/hardware/powerstation.nix
@@ -16,7 +16,6 @@ in
 
   config = lib.mkIf cfg.enable {
     environment.systemPackages = [ cfg.package ];
-    services.dbus.packages = [ cfg.package ];
 
     systemd.services.powerstation = {
       description = "PowerStation Service";
diff --git a/nixos/modules/services/hardware/tlp.nix b/nixos/modules/services/hardware/tlp.nix
index dfc31c3561ac..faf4d18b503e 100644
--- a/nixos/modules/services/hardware/tlp.nix
+++ b/nixos/modules/services/hardware/tlp.nix
@@ -118,8 +118,6 @@ in
     ]
     ++ lib.optionals cfg.pd.enable [ cfg.pd.package ];
 
-    services.dbus.packages = lib.optionals cfg.pd.enable [ cfg.pd.package ];
-
     services.tlp.settings =
       let
         cfg = config.powerManagement;
diff --git a/nixos/modules/services/home-automation/openthread-border-router.nix b/nixos/modules/services/home-automation/openthread-border-router.nix
index bbcda7f1c0ae..9e2fec915ae0 100644
--- a/nixos/modules/services/home-automation/openthread-border-router.nix
+++ b/nixos/modules/services/home-automation/openthread-border-router.nix
@@ -175,8 +175,6 @@ in
     # ot-ctl can be used to query the router instance
     environment.systemPackages = [ cfg.package ];
 
-    services.dbus.packages = [ cfg.package ];
-
     # Shared by the agent and web interface for the OpenThread control socket.
     users.groups.otbr = { };
 
diff --git a/nixos/modules/services/networking/connman.nix b/nixos/modules/services/networking/connman.nix
index 0068bb0f2f24..45168c643ee9 100644
--- a/nixos/modules/services/networking/connman.nix
+++ b/nixos/modules/services/networking/connman.nix
@@ -115,8 +115,6 @@ in
 
     environment.systemPackages = [ cfg.package ];
 
-    services.dbus.packages = [ cfg.package ];
-
     systemd.services.connman = {
       description = "Connection service";
       wantedBy = [ "multi-user.target" ];
diff --git a/nixos/modules/services/networking/netplan.nix b/nixos/modules/services/networking/netplan.nix
index b2e7699bf72e..a4ab0f901f55 100644
--- a/nixos/modules/services/networking/netplan.nix
+++ b/nixos/modules/services/networking/netplan.nix
@@ -39,8 +39,6 @@ in
     warnings = lib.optionals (!(networkdEnabled || networkmanagerEnabled)) [
       "You enabled the netplan-configure service, but you haven't enabled a backend for it. It's likely you want to enable either networkd or NetworkManager."
     ];
-    services.dbus.packages = [ cfg.package ];
-
     environment = {
       systemPackages = [ cfg.package ];
       etc = builtins.listToAttrs (
diff --git a/nixos/modules/services/security/usbguard.nix b/nixos/modules/services/security/usbguard.nix
index 13e0832ade6e..ef06910b1497 100644
--- a/nixos/modules/services/security/usbguard.nix
+++ b/nixos/modules/services/security/usbguard.nix
@@ -184,7 +184,6 @@ in
   config = lib.mkIf cfg.enable {
 
     environment.systemPackages = [ cfg.package ];
-    services.dbus.packages = [ cfg.package ];
 
     systemd.services = {
       usbguard = {
diff --git a/nixos/modules/services/x11/display-managers/xpra.nix b/nixos/modules/services/x11/display-managers/xpra.nix
index 363b6cf81722..d7d31e6fc428 100644
--- a/nixos/modules/services/x11/display-managers/xpra.nix
+++ b/nixos/modules/services/x11/display-managers/xpra.nix
@@ -327,8 +327,6 @@ in
 
     environment.systemPackages = [ pkgs.xpra ];
 
-    services.dbus.packages = [ pkgs.xpra ];
-
     services.pulseaudio.enable = mkDefault cfg.pulseaudio;
     services.pulseaudio.systemWide = mkDefault cfg.pulseaudio;
   };
