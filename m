From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ladybird: fix case-insensitive darwin
Date: Mon, 21 Sep 2026 09:12:25 +0000
Message-ID: <565471.patch.381a0500be2d@nixpkgs.nixlore.dev>
In-Reply-To: <565471@nixpkgs.nixlore.dev>
References: <565471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565471/commits/381a0500be2d036c8277bce95c98cabb53379aec
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/ladybird/package.nix | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/la/ladybird/package.nix b/pkgs/by-name/la/ladybird/package.nix
index 513280266d40..1a53fcb94afe 100644
--- a/pkgs/by-name/la/ladybird/package.nix
+++ b/pkgs/by-name/la/ladybird/package.nix
@@ -83,7 +83,20 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "LadybirdBrowser";
     repo = "ladybird";
     rev = "b90af890b56cbd51c452d929fe71abcb8adaa36f";
-    hash = "sha256-CfSC0zEn1VUZaoBHi4a91n/QLTdpapygVf9c/v44X9E=";
+    hash = "sha256-hLo6Z4Q2tzkPlkPR+C6CxTjRvQZUAgpj6OB4wJFU+RY=";
+    # Normalize case-colliding test directories before hashing the source.
+    # https://github.com/LadybirdBrowser/ladybird/issues/12123
+    postFetch = ''
+      for parent in "$out"/Tests/LibWeb/Text/{input,expected}; do
+        mkdir "$parent/canvas-normalized"
+        for directory in "$parent"/[Cc]anvas; do
+          find "$directory" -mindepth 1 -maxdepth 1 \
+            -exec mv --no-clobber -t "$parent/canvas-normalized" -- {} +
+          rmdir "$directory"
+        done
+        mv "$parent/canvas-normalized" "$parent/canvas"
+      done
+    '';
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
