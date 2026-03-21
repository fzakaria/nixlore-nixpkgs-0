From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] bitwarden-desktop: use easier dart-sass patch
Date: Sat, 21 Mar 2026 11:05:46 +0000
Message-ID: <501908.patch.f52f07e08f01@nixpkgs.nixlore.dev>
In-Reply-To: <501908@nixpkgs.nixlore.dev>
References: <501908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501908/commits/f52f07e08f01d0359e91ab7e17000e8a751827e4
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit efa4a612ef353368a5204bacc6f1c394d9d7f575)
---
 pkgs/by-name/bi/bitwarden-desktop/package.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/bi/bitwarden-desktop/package.nix b/pkgs/by-name/bi/bitwarden-desktop/package.nix
index 6c56b6cebffc..b6c4f148fcf8 100644
--- a/pkgs/by-name/bi/bitwarden-desktop/package.nix
+++ b/pkgs/by-name/bi/bitwarden-desktop/package.nix
@@ -108,6 +108,7 @@ buildNpmPackage' rec {
 
   nativeBuildInputs = [
     cargo
+    dart-sass
     jq
     makeWrapper
     napi-rs-cli
@@ -131,12 +132,7 @@ buildNpmPackage' rec {
     fi
 
     # force our dart-sass executable
-    substituteInPlace node_modules/sass-embedded/dist/lib/src/compiler-path.js \
-      --replace-fail "dart-sass/src/sass.snapshot" "dart-sass/src/sass.snapshot.disabled"
-
-    for f in $(find node_modules/ -name sass -type f -executable); do
-      ln -sf ${lib.getExe dart-sass} $f
-    done
+    echo "export const compilerCommand = ['dart-sass'];" > node_modules/sass-embedded/dist/lib/src/compiler-path.js
 
     pushd apps/desktop/desktop_native/napi
     npm run build
