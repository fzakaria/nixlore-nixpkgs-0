From: "Leona Maroni" <lm@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixos/vinyl-cache: remove varnish guard
Date: Tue, 13 Oct 2026 06:27:28 +0000
Message-ID: <573506.patch.75ef3ce7d72d@nixpkgs.nixlore.dev>
In-Reply-To: <573506@nixpkgs.nixlore.dev>
References: <573506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573506/commits/75ef3ce7d72d2a80d793b602f28abf3ceb031e2e
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

varnish was removed from Nixpkgs, we don't need this guard anymore.
---
 nixos/modules/services/web-servers/vinyl-cache/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/nixos/modules/services/web-servers/vinyl-cache/default.nix b/nixos/modules/services/web-servers/vinyl-cache/default.nix
index f77b5e4aafd7..2d47abbbf115 100644
--- a/nixos/modules/services/web-servers/vinyl-cache/default.nix
+++ b/nixos/modules/services/web-servers/vinyl-cache/default.nix
@@ -214,10 +214,6 @@ in
           }
         ]) cfg.listen
         ++ [
-          {
-            assertion = cfg.package.pname == "vinyl-cache";
-            message = "services.vinyl-cache only supports Vinyl Cache. Please use services.varnish.";
-          }
           {
             assertion = lib.strings.hasPrefix "/run/" stateDir;
             message = "The vinyl-cache NixOS mosule only supports statedirs in /run/, but vinyl-cache package was compiled with ${stateDir}.";
