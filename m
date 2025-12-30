From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/rtorrent: add missing @chown in SystemCallFilter
Date: Tue, 30 Dec 2025 01:01:47 +0000
Message-ID: <475193.patch.839e079116f0@nixpkgs.nixlore.dev>
In-Reply-To: <475193@nixpkgs.nixlore.dev>
References: <475193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475193/commits/839e079116f040f48e5fc9361100fa0019a80ca5
X-GitHub-Login: half-duplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix #445186.

(cherry picked from commit 2063a8b903f053739bf4a1ba4356f3d94bab49b4)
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
