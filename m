From: "Philip Wilk" <p.wilk@student.reading.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/winbox: add udp/20561 to open ports for MAC connections
Date: Wed, 29 Apr 2026 20:51:12 +0000
Message-ID: <514851.patch.0408e3b4501d@nixpkgs.nixlore.dev>
In-Reply-To: <514851@nixpkgs.nixlore.dev>
References: <514851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514851/commits/0408e3b4501d66020d33a19e6e320b886d92a47d
X-GitHub-Login: jadewilk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/winbox.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/programs/winbox.nix b/nixos/modules/programs/winbox.nix
index 78639f8d3ab9..62f010259754 100644
--- a/nixos/modules/programs/winbox.nix
+++ b/nixos/modules/programs/winbox.nix
@@ -25,7 +25,10 @@ in
   config = lib.mkIf cfg.enable {
     environment.systemPackages = [ cfg.package ];
     networking.firewall = lib.mkIf cfg.openFirewall {
-      allowedUDPPorts = [ 5678 ];
+      allowedUDPPorts = [
+        5678
+        20561
+      ];
       allowedUDPPortRanges = [
         {
           from = 40000;
