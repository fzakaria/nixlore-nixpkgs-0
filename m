From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flyspray: remove directories with generated content
Date: Mon, 26 Oct 2026 20:28:26 +0000
Message-ID: <579383.patch.fe1d7f5566da@nixpkgs.nixlore.dev>
In-Reply-To: <579383@nixpkgs.nixlore.dev>
References: <579383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579383/commits/fe1d7f5566dad46488cabf64097a485a706f2228
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flyspray/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fl/flyspray/package.nix b/pkgs/by-name/fl/flyspray/package.nix
index bf0a497a5090..ddd6e88c963e 100644
--- a/pkgs/by-name/fl/flyspray/package.nix
+++ b/pkgs/by-name/fl/flyspray/package.nix
@@ -56,7 +56,10 @@ stdenv.mkDerivation (finalAttrs: {
     mkdir -p "$DIR"
     cp -Tr "$src" "$DIR"
 
-    chmod u+w "$DIR/vendor/guzzle/guzzle/src/Guzzle/Http/Resources"
+    chmod -R u+w "$DIR"
+    # rm directories where content is generated at runtime
+    rm -rf "$DIR/cache" "$DIR/attachments" "$DIR/avatars"
+    # replace bundled cacerts
     rm "$DIR/vendor/guzzle/guzzle/src/Guzzle/Http/Resources/cacert.pem"
     ln -s ${cacert}/etc/ssl/certs/ca-bundle.crt \
       "$DIR/vendor/guzzle/guzzle/src/Guzzle/Http/Resources/cacert.pem"
