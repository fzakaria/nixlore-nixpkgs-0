From: "Anthony Wang" <a@unnamed.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mastodon: correctly apply patches
Date: Sun, 13 Sep 2026 12:00:26 +0000
Message-ID: <562864.patch.6d14d07157a6@nixpkgs.nixlore.dev>
In-Reply-To: <562864@nixpkgs.nixlore.dev>
References: <562864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562864/commits/6d14d07157a63ff6f0ffa1188958afcbdfaa41eb
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`inherit patches` would be more idiomatic but this is what the `update.sh` script produces.

Fixes a regression introduced in #558824.

(cherry picked from commit 9256e7614a9ca0e8e551079e47d17b90df9e7c39)
---
 pkgs/by-name/ma/mastodon/source.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/mastodon/source.nix b/pkgs/by-name/ma/mastodon/source.nix
index 98237d1aee57..cf938f6c2ade 100644
--- a/pkgs/by-name/ma/mastodon/source.nix
+++ b/pkgs/by-name/ma/mastodon/source.nix
@@ -19,5 +19,5 @@ applyPatches {
       yarnMissingHashes = ./missing-hashes.json;
     };
   };
-  patches = [ ];
+  patches = patches ++ [ ];
 }
