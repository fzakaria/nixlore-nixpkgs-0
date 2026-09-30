From: "tioan" <mail@tioan.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] grist-core: install plugins directory
Date: Wed, 30 Sep 2026 01:04:38 +0000
Message-ID: <568446.patch.574dd20e1240@nixpkgs.nixlore.dev>
In-Reply-To: <568446@nixpkgs.nixlore.dev>
References: <568446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568446/commits/574dd20e1240514d7cf740bcd4f0716c21551f99
X-GitHub-Login: tioan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

plugins/core/manifest.yml registers the built-in csv, xlsx and json
parsers. Without it, every file import fails with "File format is not
supported." because DocPluginManager finds no matching parser.
Upstream's Dockerfile copies plugins/ as well.

Part of #568407.
---
 pkgs/by-name/gr/grist-core/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gr/grist-core/package.nix b/pkgs/by-name/gr/grist-core/package.nix
index dd37039ee313..6f121162bbbd 100644
--- a/pkgs/by-name/gr/grist-core/package.nix
+++ b/pkgs/by-name/gr/grist-core/package.nix
@@ -189,7 +189,7 @@ stdenv.mkDerivation (
 
       mkdir -p "$out/grist-core"
 
-      cp -r {_build,node_modules,sandbox,static,bower_components} "$out/grist-core"
+      cp -r {_build,node_modules,plugins,sandbox,static,bower_components} "$out/grist-core"
       ${lib.optionalString enterpriseEdition ''
         mkdir -p "$out/grist-core/ext"
         cp -r ext/assets "$out/grist-core/ext/"
