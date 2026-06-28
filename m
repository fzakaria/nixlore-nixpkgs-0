From: "Patrick" <patrick@failmail.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/tests/your_spotify: switch test to mongodb-ce
Date: Sun, 28 Jun 2026 14:26:05 +0000
Message-ID: <536321.patch.419efca05e86@nixpkgs.nixlore.dev>
In-Reply-To: <536321@nixpkgs.nixlore.dev>
References: <536321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536321/commits/419efca05e868d63aafca9d3ba5707a1f045720f
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit accc739d1ae7134abe5af9047e680016633066f8)
---
 nixos/tests/your_spotify.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/your_spotify.nix b/nixos/tests/your_spotify.nix
index c4935face7df..9fa13e453fb5 100644
--- a/nixos/tests/your_spotify.nix
+++ b/nixos/tests/your_spotify.nix
@@ -6,6 +6,7 @@
   };
 
   nodes.machine = {
+    services.mongodb.package = pkgs.mongodb-ce;
     services.your_spotify = {
       enable = true;
       spotifySecretFile = pkgs.writeText "spotifySecretFile" "deadbeef";
