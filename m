From: "Jack Henry" <jack@jackerickson.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/networkd-dispatcher: add warning when useNetworkd is not enabled
Date: Thu, 09 Jul 2026 18:31:44 +0000
Message-ID: <540080.patch.4cd430ae54d9@nixpkgs.nixlore.dev>
In-Reply-To: <540080@nixpkgs.nixlore.dev>
References: <540080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540080/commits/4cd430ae54d9d53c3041727e32cf8a78b946ea96
X-GitHub-Login: jackhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

networkd-dispatcher is driven by systemd-networkd events, so enabling
the module without `networking.useNetworkd = true` leaves configured
scripts unrun with no indication of why. Warn at evaluation time to make
the misconfiguration obvious. (See #538523)
---
 nixos/modules/services/networking/networkd-dispatcher.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/services/networking/networkd-dispatcher.nix b/nixos/modules/services/networking/networkd-dispatcher.nix
index eb874447bb3a..adc948104da3 100644
--- a/nixos/modules/services/networking/networkd-dispatcher.nix
+++ b/nixos/modules/services/networking/networkd-dispatcher.nix
@@ -93,6 +93,10 @@ in
 
   config = mkIf cfg.enable {
 
+    warnings = mkIf (!config.networking.useNetworkd) [
+      "services.networkd-dispatcher will not execute any scripts unless networking.useNetworkd is enabled."
+    ];
+
     systemd = {
       packages = [ pkgs.networkd-dispatcher ];
       services.networkd-dispatcher = {
