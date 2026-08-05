From: "AstroSnail" <astrosnail@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/transmission: wait for network-online.target
Date: Wed, 05 Aug 2026 16:47:10 +0000
Message-ID: <549589.patch.10be65e30c06@nixpkgs.nixlore.dev>
In-Reply-To: <549589@nixpkgs.nixlore.dev>
References: <549589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549589/commits/10be65e30c06ba5f93aea196ee55370a99a0b304
X-GitHub-Login: AstroSnail
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Transmission seems to have trouble opening Local Peer Discovery
listeners when it starts before the network is fully up.

Delaying it until after network-online.target seems to fix it, and this
appears to be the same solution found in the service file from upstream.

Fixes #549497.
---
 nixos/modules/services/torrent/transmission.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/torrent/transmission.nix b/nixos/modules/services/torrent/transmission.nix
index 75dbe6886b5f..2ef6fd97563a 100644
--- a/nixos/modules/services/torrent/transmission.nix
+++ b/nixos/modules/services/torrent/transmission.nix
@@ -383,7 +383,8 @@ in
 
     systemd.services.transmission = {
       description = "Transmission BitTorrent Service";
-      after = [ "network.target" ] ++ optional apparmor.enable "apparmor.service";
+      wants = [ "network-online.target" ];
+      after = [ "network-online.target" ] ++ optional apparmor.enable "apparmor.service";
       requires = optional apparmor.enable "apparmor.service";
       wantedBy = [ "multi-user.target" ];
 
