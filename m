From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/rtorrent: add missing @chown in SystemCallFilter
Date: Mon, 15 Dec 2025 10:24:20 +0000
Message-ID: <470991.patch.2063a8b903f0@nixpkgs.nixlore.dev>
In-Reply-To: <470991@nixpkgs.nixlore.dev>
References: <470991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470991/commits/2063a8b903f053739bf4a1ba4356f3d94bab49b4
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix #445186.
---
 nixos/modules/services/torrent/rtorrent.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/torrent/rtorrent.nix b/nixos/modules/services/torrent/rtorrent.nix
index 822e1ab1c3c5..6b8a9d55d6e9 100644
--- a/nixos/modules/services/torrent/rtorrent.nix
+++ b/nixos/modules/services/torrent/rtorrent.nix
@@ -245,6 +245,7 @@ in
               RestrictSUIDSGID = true;
               SystemCallArchitectures = "native";
               SystemCallFilter = [
+                "@chown"
                 "@system-service"
                 "~@privileged"
               ];
