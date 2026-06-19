From: "stackcoder" <stackcoder@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] immich: restore unvendored exiftool
Date: Fri, 19 Jun 2026 14:33:14 +0000
Message-ID: <533313.patch.82fce15e5365@nixpkgs.nixlore.dev>
In-Reply-To: <533313@nixpkgs.nixlore.dev>
References: <533313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533313/commits/82fce15e536587666b4b12123239d830321417c5
X-GitHub-Login: stackcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/immich/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/im/immich/package.nix b/pkgs/by-name/im/immich/package.nix
index 08d71054ef6f..a62df15ae6c0 100644
--- a/pkgs/by-name/im/immich/package.nix
+++ b/pkgs/by-name/im/immich/package.nix
@@ -173,9 +173,6 @@ stdenv.mkDerivation (finalAttrs: {
   buildPhase = ''
     runHook preBuild
 
-    # If exiftool-vendored.pl isn't found, exiftool is searched for on the PATH
-    rm node_modules/.pnpm/node_modules/exiftool-vendored.pl
-
     pnpm --filter immich... --filter immich-web... --filter @immich/plugin-core... build
 
     runHook postBuild
@@ -205,6 +202,11 @@ stdenv.mkDerivation (finalAttrs: {
 
     echo '${builtins.toJSON buildLock}' > "$packageOut/build/build-lock.json"
 
+    # make exiftool-vendored to use exiftool from the PATH
+    find "$packageOut/node_modules" -type l -name "exiftool-vendored.pl" -delete
+    find "$packageOut/node_modules" -type d -name "exiftool-vendored.pl@*" -exec rm -rf {} +
+    find "$packageOut/node_modules" -type f -path "*/node_modules/.bin/exiftool" -delete
+
     makeWrapper '${lib.getExe nodejs}' "$out/bin/immich-admin" \
       --add-flags "$packageOut/dist/main" \
       --add-flags immich-admin
