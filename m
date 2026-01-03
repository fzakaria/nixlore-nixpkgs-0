From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] thelounge: unbreak sqlite
Date: Sat, 03 Jan 2026 23:01:57 +0000
Message-ID: <476732.patch.6227ad3b14ba@nixpkgs.nixlore.dev>
In-Reply-To: <476732@nixpkgs.nixlore.dev>
References: <476732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476732/commits/6227ad3b14bac9b0b16a20045757c4347b34c1d5
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/thelounge/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/th/thelounge/package.nix b/pkgs/by-name/th/thelounge/package.nix
index 951215bde679..219881398473 100644
--- a/pkgs/by-name/th/thelounge/package.nix
+++ b/pkgs/by-name/th/thelounge/package.nix
@@ -81,9 +81,11 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   postInstall = ''
-    rm -r $out/lib/node_modules/thelounge/node_modules/sqlite3/build/
+    rm -rf node_modules/sqlite3/build-tmp-napi-v6/{Release/obj.target,node_sqlite3.target.mk}
   '';
 
+  disallowedReferences = [ nodejs.src ];
+
   dontNpmPrune = true;
 
   # Takes way, way, way too long.
