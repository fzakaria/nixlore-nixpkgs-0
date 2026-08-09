From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/rtorrent: network.port_{range,random}.set -> network.listen.port.{range,random}.set
Date: Sun, 09 Aug 2026 13:51:37 +0000
Message-ID: <550795.patch.ab1172d03ae9@nixpkgs.nixlore.dev>
In-Reply-To: <550795@nixpkgs.nixlore.dev>
References: <550795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550795/commits/ab1172d03ae9b2627cb8d1b390ab2524f6eb0bd4
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/torrent/rtorrent.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/torrent/rtorrent.nix b/nixos/modules/services/torrent/rtorrent.nix
index 2b672d6a6584..685c149647dc 100644
--- a/nixos/modules/services/torrent/rtorrent.nix
+++ b/nixos/modules/services/torrent/rtorrent.nix
@@ -128,8 +128,8 @@ in
       execute.throw = sh, -c, (cat, "mkdir -p ", (cfg.basedir), "/session ", (cfg.watch), " ", (cfg.logs))
 
       # Listening port for incoming peer traffic (fixed; you can also randomize it)
-      network.port_range.set = ${toString cfg.port}-${toString cfg.port}
-      network.port_random.set = no
+      network.listen.port.range.set = ${toString cfg.port}-${toString cfg.port}
+      network.listen.port.random.set = no
 
       # Tracker-less torrent and UDP tracker support
       # (conservative settings for 'private' trackers, change for 'public')
