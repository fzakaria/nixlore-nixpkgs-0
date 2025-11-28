From: "Mykola Orliuk" <virkony@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tiddlywiki: fix path to executable
Date: Fri, 28 Nov 2025 21:14:29 +0000
Message-ID: <466065.patch.df2667c671bd@nixpkgs.nixlore.dev>
In-Reply-To: <466065@nixpkgs.nixlore.dev>
References: <466065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466065/commits/df2667c671bda39f5b14375d65142fd1d29094f1
X-GitHub-Login: ony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolves #466058
---
 nixos/modules/services/misc/tiddlywiki.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/tiddlywiki.nix b/nixos/modules/services/misc/tiddlywiki.nix
index a6fe03ea69bb..d38302f06f7c 100644
--- a/nixos/modules/services/misc/tiddlywiki.nix
+++ b/nixos/modules/services/misc/tiddlywiki.nix
@@ -10,7 +10,7 @@ let
   listenParams = lib.concatStrings (
     lib.mapAttrsToList (n: v: " '${n}=${toString v}' ") cfg.listenOptions
   );
-  exe = "${pkgs.nodePackages.tiddlywiki}/lib/node_modules/.bin/tiddlywiki";
+  exe = "${pkgs.nodePackages.tiddlywiki}/bin/tiddlywiki";
   name = "tiddlywiki";
   dataDir = "/var/lib/" + name;
 
