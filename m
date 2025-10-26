From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/34] nixos/rosenpass: flatten map -> concatMap
Date: Sun, 26 Oct 2025 11:13:03 +0000
Message-ID: <455788.patch.c689130e0856@nixpkgs.nixlore.dev>
In-Reply-To: <455788@nixpkgs.nixlore.dev>
References: <455788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455788/commits/c689130e0856701de7f6eec44aed470058d5898b
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/rosenpass.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/rosenpass.nix b/nixos/modules/services/networking/rosenpass.nix
index 2ad2196179f8..30b345ebc544 100644
--- a/nixos/modules/services/networking/rosenpass.nix
+++ b/nixos/modules/services/networking/rosenpass.nix
@@ -161,7 +161,7 @@ in
             ...
           }:
           filter (x: x != null) (flatten (concatMap (x: (map key (peer x))) (attrValues root)));
-        configuredKeys = flatten (map extract relevantExtractions);
+        configuredKeys = concatMap extract relevantExtractions;
         itemize = xs: concatLines (map (x: " - ${x}") xs);
         descriptions = map (x: "`${x.description}`");
         missingKeys = filter (key: !builtins.elem key configuredKeys) (map (x: x.peer) cfg.settings.peers);
