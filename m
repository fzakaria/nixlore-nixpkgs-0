From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] commitlint: run yarn with `--offline` while building
Date: Mon, 17 Nov 2025 15:39:28 +0000
Message-ID: <462603.patch.5866b1a27848@nixpkgs.nixlore.dev>
In-Reply-To: <462603@nixpkgs.nixlore.dev>
References: <462603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462603/commits/5866b1a27848965186924a3bb779241b6f7c953e
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This avoids unnecessary warnings.
---
 pkgs/by-name/co/commitlint/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/commitlint/package.nix b/pkgs/by-name/co/commitlint/package.nix
index b273859cf1a0..44eaa137590b 100644
--- a/pkgs/by-name/co/commitlint/package.nix
+++ b/pkgs/by-name/co/commitlint/package.nix
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
           "resolve-extends" "execute-rule" "load" "read" "types" "cli")
     for p in "''${pkgs[@]}" ; do
       cd @commitlint/$p/
-      yarn run tsc --build --force
+      yarn run --offline tsc --build --force
       cd ../..
     done
 
