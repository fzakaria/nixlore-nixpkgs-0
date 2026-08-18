From: "David Wolff" <nixpkgs@dav.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] immich: use append-only reporter for pnpm output
Date: Tue, 18 Aug 2026 18:58:54 +0000
Message-ID: <554021.patch.d7ac9338cde8@nixpkgs.nixlore.dev>
In-Reply-To: <554021@nixpkgs.nixlore.dev>
References: <554021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554021/commits/d7ac9338cde8156d4421ac25d791767478ae7827
X-GitHub-Login: dav-wolff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/immich/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/im/immich/package.nix b/pkgs/by-name/im/immich/package.nix
index 796c4e3a5e02..7db3f7fac901 100644
--- a/pkgs/by-name/im/immich/package.nix
+++ b/pkgs/by-name/im/immich/package.nix
@@ -176,7 +176,7 @@ stdenv.mkDerivation (finalAttrs: {
     # If exiftool-vendored.pl isn't found, exiftool is searched for on the PATH
     rm node_modules/.pnpm/node_modules/exiftool-vendored.pl
 
-    pnpm --filter immich... --filter immich-web... --filter @immich/plugin-core... build
+    pnpm --reporter=append-only --filter immich... --filter immich-web... --filter @immich/plugin-core... build
 
     runHook postBuild
   '';
@@ -188,7 +188,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     # install node_modules and built files in $out
     # upstream uses pnpm deploy to build their docker images
-    pnpm --filter immich deploy --prod --no-optional "$packageOut"
+    pnpm --reporter=append-only --filter immich deploy --prod --no-optional "$packageOut"
 
     # remove build artifacts that bloat the closure
     find "$packageOut/node_modules" \( \
