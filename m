From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/peerflix-server: Use top-level peerflix-server package
Date: Tue, 03 Mar 2026 22:19:12 +0000
Message-ID: <496359.patch.1148b3266f34@nixpkgs.nixlore.dev>
In-Reply-To: <496359@nixpkgs.nixlore.dev>
References: <496359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496359/commits/1148b3266f34c9947ab68c7328910eb44996746d
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No need to use it from nodePackages since that package set is deprecated
and it's an alias now.
---
 nixos/modules/services/torrent/peerflix.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/torrent/peerflix.nix b/nixos/modules/services/torrent/peerflix.nix
index ff1aba7b9efc..dc74e4efc64e 100644
--- a/nixos/modules/services/torrent/peerflix.nix
+++ b/nixos/modules/services/torrent/peerflix.nix
@@ -61,7 +61,7 @@ in
       '';
 
       serviceConfig = {
-        ExecStart = "${pkgs.nodePackages.peerflix-server}/bin/peerflix-server";
+        ExecStart = "${pkgs.peerflix-server}/bin/peerflix-server";
         User = "peerflix";
       };
     };
