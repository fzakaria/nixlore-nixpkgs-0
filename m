From: "wrvsrx" <wrvsrx@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] baikal: fix FOD hash and remove broken mark
Date: Fri, 07 Nov 2025 10:41:14 +0000
Message-ID: <459423.patch.dcd91128d5aa@nixpkgs.nixlore.dev>
In-Reply-To: <459423@nixpkgs.nixlore.dev>
References: <459423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459423/commits/dcd91128d5aa00561a7bdd368e1c8ac45ecc6c39
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's caused by composer's update (https://github.com/composer/composer/pull/12524),
so I simply update the hash
---
 pkgs/by-name/ba/baikal/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/ba/baikal/package.nix b/pkgs/by-name/ba/baikal/package.nix
index 08103ccf5225..1bc4ba25aa6e 100644
--- a/pkgs/by-name/ba/baikal/package.nix
+++ b/pkgs/by-name/ba/baikal/package.nix
@@ -14,14 +14,12 @@ php.buildComposerProject2 (finalAttrs: {
   };
   # It doesn't provide a composer.lock file, we have to generate manually.
   composerLock = ./composer.lock;
-  vendorHash = "sha256-dYg7cULL4gquR5EenA0lD9ZC9Ge4qNwFFDNhELKgSso=";
+  vendorHash = "sha256-HLt4oaKXkbuBg/GL+GU6MKY+4ITctjplFxpu9ewgsaE=";
 
   meta = {
     description = "Lightweight CalDAV+CardDAV server that offers an extensive web interface with easy management of users, address books and calendars";
     homepage = "https://sabre.io/baikal/";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ wrvsrx ];
-    # vendorHash non-reproducible
-    broken = true;
   };
 })
