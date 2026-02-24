From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] joplin-cli: fix #493469
Date: Tue, 24 Feb 2026 00:54:22 +0000
Message-ID: <493501.patch.7d26c1104bb3@nixpkgs.nixlore.dev>
In-Reply-To: <493501@nixpkgs.nixlore.dev>
References: <493501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493501/commits/7d26c1104bb37c77d8fd8bdf53136c56c0494e66
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolves https://github.com/NixOS/nixpkgs/issues/493469
---
 pkgs/by-name/jo/joplin-cli/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/jo/joplin-cli/package.nix b/pkgs/by-name/jo/joplin-cli/package.nix
index 0195e1d41745..978b3db996a4 100644
--- a/pkgs/by-name/jo/joplin-cli/package.nix
+++ b/pkgs/by-name/jo/joplin-cli/package.nix
@@ -108,7 +108,8 @@ stdenv.mkDerivation (finalAttrs: {
     rm -rf $out/lib/packages/lib/node_modules/canvas
 
     # Remove extra files
-    rm -rf $out/lib/packages/app-cli/{app/*.test.ts,*.md,.*ignore,tests/,tools/,*.js,*.json,*.sh}
+    rm -rf $out/lib/packages/app-cli/{app/*.test.ts,*.md,.*ignore,tests/,tools/,*.js,tsconfig.json,*.sh}
+    mv $out/lib/packages/app-cli/package.json $out/lib/packages/app-cli/app
 
     # Link final binary
     chmod +x $out/lib/packages/app-cli/app/main.js
