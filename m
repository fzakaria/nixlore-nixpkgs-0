From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/captive-browser: replace throw with assertion
Date: Sun, 08 Feb 2026 01:09:57 +0000
Message-ID: <488157.patch.a4f7fd7c2bd4@nixpkgs.nixlore.dev>
In-Reply-To: <488157@nixpkgs.nixlore.dev>
References: <488157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488157/commits/a4f7fd7c2bd416f41adc7f6c5940e6cd361fec11
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/captive-browser.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/programs/captive-browser.nix b/nixos/modules/programs/captive-browser.nix
index 368994e8829f..d46b32222dd5 100644
--- a/nixos/modules/programs/captive-browser.nix
+++ b/nixos/modules/programs/captive-browser.nix
@@ -122,6 +122,16 @@ in
   ###### implementation
 
   config = mkIf cfg.enable {
+    assertions = [
+      {
+        assertion =
+          config.networking.networkmanager.enable
+          || config.networking.dhcpcd.enable
+          || config.networking.useNetworkd;
+        message = "captive-browser only works with NetworkManager, dhcpcd or networkd.";
+      }
+    ];
+
     environment.systemPackages = [
       (pkgs.runCommand "captive-browser-desktop-item" { } ''
         install -Dm444 -t $out/share/applications ${desktopItem}/share/applications/*.desktop
@@ -142,7 +152,8 @@ in
         else if config.networking.useNetworkd then
           "${cfg.package}/bin/systemd-networkd-dns ${iface [ ]}"
         else
-          throw "programs.captive-browser.dhcp-dns must be set"
+          # this is caught by the assertion
+          ""
       );
 
     security.wrappers.captive-browser = mkIf requiresSetcapWrapper {
