From: =?utf-8?q?Pablo_G=C3=B3mez?= <pablogomez@pablogomez.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 82/84] Update pkgs/by-name/op/opencode/package.nix
Date: Mon, 11 Aug 2025 07:14:51 +0000
Message-ID: <432727.patch.6df98b27eb29@nixpkgs.nixlore.dev>
In-Reply-To: <432727@nixpkgs.nixlore.dev>
References: <432727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432727/commits/6df98b27eb29d64799c4fc378759344a85eb7c6b
X-GitHub-Login: pblgomez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Thierry Delafontaine <delafthi@pm.me>
---
 pkgs/by-name/op/opencode/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
index 8b80ce30b25e..450577febab8 100644
--- a/pkgs/by-name/op/opencode/package.nix
+++ b/pkgs/by-name/op/opencode/package.nix
@@ -157,8 +157,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   # Add runtime dependencies for libstdc++.so.6
   postFixup = ''
-    mv $out/bin/opencode $out/bin/.opencode-unwrapped
-    makeWrapper $out/bin/.opencode-unwrapped $out/bin/opencode \
+    wrapProgram $out/bin/opencode \
       --set LD_LIBRARY_PATH "${lib.makeLibraryPath [ stdenv.cc.cc.lib ]}"
   '';
 
