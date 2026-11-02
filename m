From: "RanEigen" <153046887+RanEigen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] agave: 37 -> 39
Date: Mon, 02 Nov 2026 16:49:58 +0000
Message-ID: <582308.patch.75f69961cf32@nixpkgs.nixlore.dev>
In-Reply-To: <582308@nixpkgs.nixlore.dev>
References: <582308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582308/commits/75f69961cf32c45654c41b6f0173f0a06276d85b
X-GitHub-Login: RanEigen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Eric Rodrigues Pires <eric@eric.dev.br>
---
 pkgs/by-name/ag/agave/package.nix | 21 ++++++++++++++++-----
 1 file changed, 16 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ag/agave/package.nix b/pkgs/by-name/ag/agave/package.nix
index 1a55a5d39e1f..4226ebf654c5 100644
--- a/pkgs/by-name/ag/agave/package.nix
+++ b/pkgs/by-name/ag/agave/package.nix
@@ -6,19 +6,26 @@
 
 let
   pname = "agave";
-  version = "37";
+  version = "39";
 
   mkAg =
     name: hash:
     fetchurl {
-      url = "https://github.com/agarick/agave/releases/download/v${version}/Agave-${name}.ttf";
+      url = "https://github.com/agarick/agave/releases/download/${version}/Agave-${name}.ttf";
       sha256 = hash;
       name = "Agave-${name}.ttf";
     };
   # There are slashed variants, but with same name so only bundle the default versions for now:
   fonts = [
-    (mkAg "Regular" "sha256-vX1VhEgqy9rQ7hPmAgBGxKyIs2QSAYqZC/mL/2BIOrA=")
-    (mkAg "Bold" "sha256-Ax/l/RKyc03law0ThiLac/7HHV4+YxibKzcZnjZs6VI=")
+    (mkAg "Regular" "sha256-tJOxMPwkj5tYFILxTMXdWfpHsQxXpVHkg0R5YeTS4vc=")
+    (mkAg "Bold" "sha256-IEyT8ktU820eIwHu1k06925/QjW1FaoSjYt1oXYZgp4=")
+    (mkAg "Bold-parenbulged" "sha256-m1u4TlmZKh5S5e6OVMb1jLlMf3dxrfsRBN5fJ65f0uQ=")
+    (mkAg "Bold-zeroslashed" "sha256-0eBpc3+HvW2LOuVvX4HOCfTipSkOHWvu6VOVpPJgSYs=")
+    (mkAg "Bold-zeroslashed-parenbulged" "sha256-yj1v8N8MeAeDp7ljBUOFgA6B7Q/qwyT4qP3gTbWJ774=")
+    (mkAg "Regular-parenbulged" "sha256-WG+U7LUT+4DT8UBxKDwlYUZffHvLe3I+eMEg6BjUEAA=")
+    (mkAg "Regular-zeroslashed" "sha256-YePfW8ztE6tGtgggEFiutspVbz5SZxIj+2qNzpjd2iw=")
+    (mkAg "Regular-zeroslashed-parenbulged" "sha256-RqjzPh/f8wOMmNld/U2k0uebIY9e55GMsx3IUAeUd0I=")
+
   ];
 
 in
@@ -36,7 +43,11 @@ stdenv.mkDerivation {
   meta = {
     description = "TrueType monospaced typeface designed for X environments";
     homepage = "https://b.agaric.net/page/agave";
-    license = lib.licenses.mit;
+    license = with lib.licenses; [
+      mit
+      ofl
+    ];
+    # Change license for font files/assets to SIL Open Font License 1.1 since version 38.
     maintainers = [ ];
     platforms = lib.platforms.all;
   };
