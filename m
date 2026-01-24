From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] thelounge: unbreak sqlite
Date: Sat, 24 Jan 2026 03:48:25 +0000
Message-ID: <483260.patch.768a37300021@nixpkgs.nixlore.dev>
In-Reply-To: <483260@nixpkgs.nixlore.dev>
References: <483260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483260/commits/768a37300021a5acc44ab67bc5e86d85c3fbc610
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6227ad3b14bac9b0b16a20045757c4347b34c1d5)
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
