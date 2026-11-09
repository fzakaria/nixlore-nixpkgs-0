From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos: register packages with system dbus services for dbus
Date: Mon, 09 Nov 2026 15:33:49 +0000
Message-ID: <585530.patch.453cc37cac12@nixpkgs.nixlore.dev>
In-Reply-To: <585530@nixpkgs.nixlore.dev>
References: <585530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585530/commits/453cc37cac12dd67bf2003a13d7f451cf464acdb
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NixOS/nixpkgs#573943 stops the dbus daemons from searching the system
profile, so dbus files only reach them through services.dbus.packages.
---
 nixos/modules/programs/k3b.nix                                  | 2 ++
 nixos/modules/services/audio/alsa.nix                           | 2 ++
 nixos/modules/services/audio/pulseaudio.nix                     | 2 ++
 nixos/modules/services/hardware/bolt.nix                        | 1 +
 nixos/modules/services/hardware/inputplumber.nix                | 1 +
 nixos/modules/services/hardware/powerstation.nix                | 1 +
 nixos/modules/services/hardware/tlp.nix                         | 2 ++
 .../services/home-automation/openthread-border-router.nix       | 2 ++
 nixos/modules/services/networking/connman.nix                   | 2 ++
 nixos/modules/services/networking/netplan.nix                   | 2 ++
 nixos/modules/services/security/usbguard.nix                    | 1 +
 nixos/modules/services/x11/display-managers/xpra.nix            | 2 ++
 12 files changed, 20 insertions(+)

diff --git a/nixos/modules/programs/k3b.nix b/nixos/modules/programs/k3b.nix
index f51327dc23cb..0c07ecf0dde0 100644
--- a/nixos/modules/programs/k3b.nix
+++ b/nixos/modules/programs/k3b.nix
@@ -29,6 +29,8 @@
       cdrtools
     ];
 
+    services.dbus.packages = [ pkgs.kdePackages.k3b ];
+
     security.wrappers = {
       cdrdao = {
         setuid = true;
diff --git a/nixos/modules/services/audio/alsa.nix b/nixos/modules/services/audio/alsa.nix
index 7bd0200e3c02..6e56cab259b6 100644
--- a/nixos/modules/services/audio/alsa.nix
+++ b/nixos/modules/services/audio/alsa.nix
@@ -446,6 +446,8 @@ in
 
       # Install CLI tools and systemd units
       environment.systemPackages = [ pkgs.bluez-alsa ];
+      services.dbus.packages = [ pkgs.bluez-alsa ];
+
       systemd.packages = [ pkgs.bluez-alsa ];
 
       # See Nixpkgs issue #81138
diff --git a/nixos/modules/services/audio/pulseaudio.nix b/nixos/modules/services/audio/pulseaudio.nix
index 604c486b91b4..02fc203bef94 100644
--- a/nixos/modules/services/audio/pulseaudio.nix
+++ b/nixos/modules/services/audio/pulseaudio.nix
@@ -250,6 +250,8 @@ in
 
         environment.systemPackages = [ overriddenPackage ];
 
+        services.dbus.packages = [ overriddenPackage ];
+
         environment.etc = {
           "alsa/conf.d/99-pulseaudio.conf".text = alsaConf;
 
diff --git a/nixos/modules/services/hardware/bolt.nix b/nixos/modules/services/hardware/bolt.nix
index 3c024b024565..09c93d0b0c47 100644
--- a/nixos/modules/services/hardware/bolt.nix
+++ b/nixos/modules/services/hardware/bolt.nix
@@ -27,6 +27,7 @@ in
 
   config = lib.mkIf cfg.enable {
     environment.systemPackages = [ cfg.package ];
+    services.dbus.packages = [ cfg.package ];
     services.udev.packages = [ cfg.package ];
     systemd.packages = [ cfg.package ];
   };
diff --git a/nixos/modules/services/hardware/inputplumber.nix b/nixos/modules/services/hardware/inputplumber.nix
index fa281b94261f..a83bed35650c 100644
--- a/nixos/modules/services/hardware/inputplumber.nix
+++ b/nixos/modules/services/hardware/inputplumber.nix
@@ -17,6 +17,7 @@ in
   config = lib.mkIf cfg.enable {
     environment.systemPackages = [ cfg.package ];
     environment.pathsToLink = [ "/share/inputplumber" ];
+    services.dbus.packages = [ cfg.package ];
 
     systemd.services.inputplumber = {
       description = "InputPlumber Service";
diff --git a/nixos/modules/services/hardware/powerstation.nix b/nixos/modules/services/hardware/powerstation.nix
index 2ea4c96c6c96..a2854a27432b 100644
--- a/nixos/modules/services/hardware/powerstation.nix
+++ b/nixos/modules/services/hardware/powerstation.nix
@@ -16,6 +16,7 @@ in
 
   config = lib.mkIf cfg.enable {
     environment.systemPackages = [ cfg.package ];
+    services.dbus.packages = [ cfg.package ];
 
     systemd.services.powerstation = {
       description = "PowerStation Service";
diff --git a/nixos/modules/services/hardware/tlp.nix b/nixos/modules/services/hardware/tlp.nix
index faf4d18b503e..dfc31c3561ac 100644
--- a/nixos/modules/services/hardware/tlp.nix
+++ b/nixos/modules/services/hardware/tlp.nix
@@ -118,6 +118,8 @@ in
     ]
     ++ lib.optionals cfg.pd.enable [ cfg.pd.package ];
 
+    services.dbus.packages = lib.optionals cfg.pd.enable [ cfg.pd.package ];
+
     services.tlp.settings =
       let
         cfg = config.powerManagement;
diff --git a/nixos/modules/services/home-automation/openthread-border-router.nix b/nixos/modules/services/home-automation/openthread-border-router.nix
index 9e2fec915ae0..bbcda7f1c0ae 100644
--- a/nixos/modules/services/home-automation/openthread-border-router.nix
+++ b/nixos/modules/services/home-automation/openthread-border-router.nix
@@ -175,6 +175,8 @@ in
     # ot-ctl can be used to query the router instance
     environment.systemPackages = [ cfg.package ];
 
+    services.dbus.packages = [ cfg.package ];
+
     # Shared by the agent and web interface for the OpenThread control socket.
     users.groups.otbr = { };
 
diff --git a/nixos/modules/services/networking/connman.nix b/nixos/modules/services/networking/connman.nix
index 45168c643ee9..0068bb0f2f24 100644
--- a/nixos/modules/services/networking/connman.nix
+++ b/nixos/modules/services/networking/connman.nix
@@ -115,6 +115,8 @@ in
 
     environment.systemPackages = [ cfg.package ];
 
+    services.dbus.packages = [ cfg.package ];
+
     systemd.services.connman = {
       description = "Connection service";
       wantedBy = [ "multi-user.target" ];
diff --git a/nixos/modules/services/networking/netplan.nix b/nixos/modules/services/networking/netplan.nix
index a4ab0f901f55..b2e7699bf72e 100644
--- a/nixos/modules/services/networking/netplan.nix
+++ b/nixos/modules/services/networking/netplan.nix
@@ -39,6 +39,8 @@ in
     warnings = lib.optionals (!(networkdEnabled || networkmanagerEnabled)) [
       "You enabled the netplan-configure service, but you haven't enabled a backend for it. It's likely you want to enable either networkd or NetworkManager."
     ];
+    services.dbus.packages = [ cfg.package ];
+
     environment = {
       systemPackages = [ cfg.package ];
       etc = builtins.listToAttrs (
diff --git a/nixos/modules/services/security/usbguard.nix b/nixos/modules/services/security/usbguard.nix
index ef06910b1497..13e0832ade6e 100644
--- a/nixos/modules/services/security/usbguard.nix
+++ b/nixos/modules/services/security/usbguard.nix
@@ -184,6 +184,7 @@ in
   config = lib.mkIf cfg.enable {
 
     environment.systemPackages = [ cfg.package ];
+    services.dbus.packages = [ cfg.package ];
 
     systemd.services = {
       usbguard = {
diff --git a/nixos/modules/services/x11/display-managers/xpra.nix b/nixos/modules/services/x11/display-managers/xpra.nix
index d7d31e6fc428..363b6cf81722 100644
--- a/nixos/modules/services/x11/display-managers/xpra.nix
+++ b/nixos/modules/services/x11/display-managers/xpra.nix
@@ -327,6 +327,8 @@ in
 
     environment.systemPackages = [ pkgs.xpra ];
 
+    services.dbus.packages = [ pkgs.xpra ];
+
     services.pulseaudio.enable = mkDefault cfg.pulseaudio;
     services.pulseaudio.systemWide = mkDefault cfg.pulseaudio;
   };
