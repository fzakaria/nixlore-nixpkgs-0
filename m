From: "mal" <mal@sec.gd>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/rtorrent: reorder chown SystemCallFilter
Date: Tue, 30 Dec 2025 01:01:04 +0000
Message-ID: <475192.patch.d54800833443@nixpkgs.nixlore.dev>
In-Reply-To: <475192@nixpkgs.nixlore.dev>
References: <475192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475192/commits/d548008334438865cbd2dec1d9ccac7cd7db0ac9
X-GitHub-Login: half-duplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #445186 (again)
---
 nixos/modules/services/torrent/rtorrent.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/torrent/rtorrent.nix b/nixos/modules/services/torrent/rtorrent.nix
index 6b8a9d55d6e9..07825ecbc897 100644
--- a/nixos/modules/services/torrent/rtorrent.nix
+++ b/nixos/modules/services/torrent/rtorrent.nix
@@ -245,9 +245,9 @@ in
               RestrictSUIDSGID = true;
               SystemCallArchitectures = "native";
               SystemCallFilter = [
-                "@chown"
                 "@system-service"
                 "~@privileged"
+                "@chown"
               ];
             };
           };
