From: "Patrick" <patrick@failmail.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/your_spotify: switch test to mongodb-ce
Date: Fri, 26 Jun 2026 12:48:03 +0000
Message-ID: <535633.patch.accc739d1ae7@nixpkgs.nixlore.dev>
In-Reply-To: <535633@nixpkgs.nixlore.dev>
References: <535633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535633/commits/accc739d1ae7134abe5af9047e680016633066f8
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
