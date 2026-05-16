From: "Manuel Frischknecht" <manuel.frischknecht@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ronin: fix build
Date: Sat, 16 May 2026 13:42:59 +0000
Message-ID: <520925.patch.7a5d572739bc@nixpkgs.nixlore.dev>
In-Reply-To: <520925@nixpkgs.nixlore.dev>
References: <520925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520925/commits/7a5d572739bc9a06cecddeaffbeccfeaaf7d1c67
X-GitHub-Login: mfrischknecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build of `ronin` currently fails because the postBuild
script attempts to delete any binaries not starting with
`ronin`, but the current build produces no such binaries:

```
structuredAttrs is enabled
created 326 symlinks in user environment
rm: missing operand
Try 'rm --help' for more information.
```

Co-authored-by: Tom Herbers <mail@tomherbers.de>
---
 pkgs/by-name/ro/ronin/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ro/ronin/package.nix b/pkgs/by-name/ro/ronin/package.nix
index 592e68a36cad..8e2740e3ce16 100644
--- a/pkgs/by-name/ro/ronin/package.nix
+++ b/pkgs/by-name/ro/ronin/package.nix
@@ -26,7 +26,7 @@ bundlerEnv rec {
 
   postBuild = ''
     shopt -s extglob
-    rm $out/bin/!(ronin*)
+    rm -f $out/bin/!(ronin*)
   '';
 
   passthru.updateScript = bundlerUpdateScript "ronin";
