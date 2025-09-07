From: "Volker Diels-Grabsch" <v@njh.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wireguard-go: enable static build via CGO_ENABLED=0
Date: Sun, 07 Sep 2025 14:41:20 +0000
Message-ID: <440958.patch.1706fe9d23f8@nixpkgs.nixlore.dev>
In-Reply-To: <440958@nixpkgs.nixlore.dev>
References: <440958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440958/commits/1706fe9d23f8f7a4a36ef7cc89078b4742cf48d1
X-GitHub-Login: vog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wireguard-go/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/wi/wireguard-go/package.nix b/pkgs/by-name/wi/wireguard-go/package.nix
index b77c1ea2f827..784a540aae24 100644
--- a/pkgs/by-name/wi/wireguard-go/package.nix
+++ b/pkgs/by-name/wi/wireguard-go/package.nix
@@ -33,6 +33,8 @@ buildGoModule (
 
     subPackages = [ "." ];
 
+    env.CGO_ENABLED = 0;
+
     ldflags = [ "-s" ];
 
     # No tests besides the formatting one are in root.
