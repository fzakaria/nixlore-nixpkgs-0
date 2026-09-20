From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] networkmanager-fortisslvpn: Mark as vulnerable
Date: Sun, 20 Sep 2026 23:17:46 +0000
Message-ID: <565371.patch.d03a16006cc2@nixpkgs.nixlore.dev>
In-Reply-To: <565371@nixpkgs.nixlore.dev>
References: <565371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565371/commits/d03a16006cc2324b59a031322850879428b518b6
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://blogs.gnome.org/mcatanzaro/2026/09/15/privilege-escalation-vulnerabilities-in-networkmanager-plugins/
https://gitlab.gnome.org/GNOME/NetworkManager-fortisslvpn/-/work_items/80

Also stop recommending it in NM NixOS module docs.

(cherry picked from commit 85b6f5ef108dc2f00d043162ff4466755a4de146)
---
 nixos/modules/services/networking/networkmanager.nix   | 1 -
 pkgs/by-name/ne/networkmanager-fortisslvpn/package.nix | 3 +++
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
index 5bd556e9570c..17252087c4b9 100644
--- a/nixos/modules/services/networking/networkmanager.nix
+++ b/nixos/modules/services/networking/networkmanager.nix
@@ -238,7 +238,6 @@ in
         default = [ ];
         example = literalExpression ''
           with pkgs; [
-            networkmanager-fortisslvpn
             networkmanager-iodine
             networkmanager-libreswan
             networkmanager-l2tp
diff --git a/pkgs/by-name/ne/networkmanager-fortisslvpn/package.nix b/pkgs/by-name/ne/networkmanager-fortisslvpn/package.nix
index 737d3ce60d61..af15e3808d1a 100644
--- a/pkgs/by-name/ne/networkmanager-fortisslvpn/package.nix
+++ b/pkgs/by-name/ne/networkmanager-fortisslvpn/package.nix
@@ -90,6 +90,9 @@ stdenv.mkDerivation rec {
   meta = {
     description = "NetworkManager’s FortiSSL plugin";
     inherit (networkmanager.meta) maintainers teams platforms;
+    knownVulnerabilities = [
+      "CVE-2026-91839"
+    ];
     license = lib.licenses.gpl2Plus;
   };
 }
