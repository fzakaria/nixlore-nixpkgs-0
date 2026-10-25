From: "Rafael Irgolic" <hello@irgolic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flyspray: use cacert bundle instead of vendored CA bundle
Date: Sun, 25 Oct 2026 01:03:31 +0000
Message-ID: <578581.patch.e69ef3fa8afd@nixpkgs.nixlore.dev>
In-Reply-To: <578581@nixpkgs.nixlore.dev>
References: <578581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578581/commits/e69ef3fa8afdec1fd6e825beff4c772170d4b6cb
X-GitHub-Login: irgolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5) with patchix
---
 pkgs/by-name/fl/flyspray/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/fl/flyspray/package.nix b/pkgs/by-name/fl/flyspray/package.nix
index 73e0c07faa08..bf0a497a5090 100644
--- a/pkgs/by-name/fl/flyspray/package.nix
+++ b/pkgs/by-name/fl/flyspray/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  cacert,
   fetchzip,
   stdenv,
   php,
@@ -54,6 +55,11 @@ stdenv.mkDerivation (finalAttrs: {
     DIR="$out/share/php/flyspray"
     mkdir -p "$DIR"
     cp -Tr "$src" "$DIR"
+
+    chmod u+w "$DIR/vendor/guzzle/guzzle/src/Guzzle/Http/Resources"
+    rm "$DIR/vendor/guzzle/guzzle/src/Guzzle/Http/Resources/cacert.pem"
+    ln -s ${cacert}/etc/ssl/certs/ca-bundle.crt \
+      "$DIR/vendor/guzzle/guzzle/src/Guzzle/Http/Resources/cacert.pem"
   '';
 
   meta = {
