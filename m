From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] networkmanager-vpnc: Mark as vulnerable
Date: Sun, 20 Sep 2026 23:17:45 +0000
Message-ID: <565371.patch.c58899ee0136@nixpkgs.nixlore.dev>
In-Reply-To: <565371@nixpkgs.nixlore.dev>
References: <565371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565371/commits/c58899ee01363db8859d0892a76413252a9b8b67
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://blogs.gnome.org/mcatanzaro/2026/09/15/privilege-escalation-vulnerabilities-in-networkmanager-plugins/
https://gitlab.gnome.org/GNOME/NetworkManager-vpnc/-/work_items/19
https://gitlab.gnome.org/GNOME/NetworkManager-vpnc/-/work_items/20

Also stop recommending it in NM NixOS module docs.

(cherry picked from commit b4b3300c9f7df642b2f9746cff22848f8123be1e)
---
 nixos/modules/services/networking/networkmanager.nix | 1 -
 pkgs/by-name/ne/networkmanager-vpnc/package.nix      | 4 ++++
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
index 7f9702a42f7e..5bd556e9570c 100644
--- a/nixos/modules/services/networking/networkmanager.nix
+++ b/nixos/modules/services/networking/networkmanager.nix
@@ -246,7 +246,6 @@ in
             networkmanager-openvpn
             networkmanager-sstp
             networkmanager-strongswan
-            networkmanager-vpnc
           ]
         '';
         description = ''
diff --git a/pkgs/by-name/ne/networkmanager-vpnc/package.nix b/pkgs/by-name/ne/networkmanager-vpnc/package.nix
index c3ec042cf249..96ea11667433 100644
--- a/pkgs/by-name/ne/networkmanager-vpnc/package.nix
+++ b/pkgs/by-name/ne/networkmanager-vpnc/package.nix
@@ -70,6 +70,10 @@ stdenv.mkDerivation rec {
 
   meta = {
     description = "NetworkManager's VPNC plugin";
+    knownVulnerabilities = [
+      "CVE-2026-91840"
+      "CVE-2026-91841"
+    ];
     inherit (networkmanager.meta) maintainers teams platforms;
     license = lib.licenses.gpl2Plus;
   };
