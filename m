From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] networkmanager-vpnc: Mark as vulnerable
Date: Sun, 20 Sep 2026 22:48:20 +0000
Message-ID: <565363.patch.b4b3300c9f7d@nixpkgs.nixlore.dev>
In-Reply-To: <565363@nixpkgs.nixlore.dev>
References: <565363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565363/commits/b4b3300c9f7df642b2f9746cff22848f8123be1e
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://blogs.gnome.org/mcatanzaro/2026/09/15/privilege-escalation-vulnerabilities-in-networkmanager-plugins/
https://gitlab.gnome.org/GNOME/NetworkManager-vpnc/-/work_items/19
https://gitlab.gnome.org/GNOME/NetworkManager-vpnc/-/work_items/20

Also stop recommending it in NM NixOS module docs.
---
 nixos/modules/services/networking/networkmanager.nix | 1 -
 pkgs/by-name/ne/networkmanager-vpnc/package.nix      | 4 ++++
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
index d56261b0a544..275299ee2dc3 100644
--- a/nixos/modules/services/networking/networkmanager.nix
+++ b/nixos/modules/services/networking/networkmanager.nix
@@ -249,7 +249,6 @@ in
             networkmanager-openvpn
             networkmanager-sstp
             networkmanager-strongswan
-            networkmanager-vpnc
           ]
         '';
         description = ''
diff --git a/pkgs/by-name/ne/networkmanager-vpnc/package.nix b/pkgs/by-name/ne/networkmanager-vpnc/package.nix
index 8ddaccc461fc..0af7848b3b1d 100644
--- a/pkgs/by-name/ne/networkmanager-vpnc/package.nix
+++ b/pkgs/by-name/ne/networkmanager-vpnc/package.nix
@@ -73,6 +73,10 @@ stdenv.mkDerivation rec {
 
   meta = {
     description = "NetworkManager's VPNC plugin";
+    knownVulnerabilities = [
+      "CVE-2026-91840"
+      "CVE-2026-91841"
+    ];
     inherit (networkmanager.meta) maintainers teams platforms;
     license = lib.licenses.gpl2Plus;
   };
