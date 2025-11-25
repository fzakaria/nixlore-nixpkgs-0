From: "Tomodachi94" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tiddlywiki: use top-level `tiddlywiki` package
Date: Tue, 25 Nov 2025 23:56:23 +0000
Message-ID: <465094.patch.9bdfd7357e02@nixpkgs.nixlore.dev>
In-Reply-To: <465094@nixpkgs.nixlore.dev>
References: <465094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465094/commits/9bdfd7357e0294042f58b8106823c8722a80e4f0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nodePackages.tiddlywiki` is an alias.

Also, let's use `lib.getExe`, since that's more idiomatic.

(cherry picked from commit 1507a8ada6d015464ffaee51dbe624a9e01ef244)
---
 nixos/modules/services/misc/tiddlywiki.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/tiddlywiki.nix b/nixos/modules/services/misc/tiddlywiki.nix
index a6fe03ea69bb..2f43bce4d962 100644
--- a/nixos/modules/services/misc/tiddlywiki.nix
+++ b/nixos/modules/services/misc/tiddlywiki.nix
@@ -10,7 +10,7 @@ let
   listenParams = lib.concatStrings (
     lib.mapAttrsToList (n: v: " '${n}=${toString v}' ") cfg.listenOptions
   );
-  exe = "${pkgs.nodePackages.tiddlywiki}/lib/node_modules/.bin/tiddlywiki";
+  exe = lib.getExe pkgs.tiddlywiki;
   name = "tiddlywiki";
   dataDir = "/var/lib/" + name;
 
