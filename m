From: "Alexander" <32470113+dojekon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] amnezia-vpn: fix proxy payload decryption
Date: Wed, 23 Sep 2026 20:19:57 +0000
Message-ID: <566311.patch.1c25f24c2856@nixpkgs.nixlore.dev>
In-Reply-To: <566311@nixpkgs.nixlore.dev>
References: <566311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566311/commits/1c25f24c2856a52f5246089d299aedf7a6d8ce1d
X-GitHub-Login: dojekon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
---
 pkgs/by-name/am/amnezia-vpn/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/am/amnezia-vpn/package.nix b/pkgs/by-name/am/amnezia-vpn/package.nix
index bb6e1b3c1736..c1d3d2e9c2d9 100644
--- a/pkgs/by-name/am/amnezia-vpn/package.nix
+++ b/pkgs/by-name/am/amnezia-vpn/package.nix
@@ -62,12 +62,14 @@ let
   # Amnezia Gateway (AGW) public keys for premium server list verification.
   # These build-time values are not published in the source repository and
   # were extracted from the official 5.0.0.5 Linux binary.
-  dev-agw-public-key = lib.replaceStrings [ "\n" ] [ "\\n" ] (builtins.readFile ./dev_agw_public_key);
+  dev-agw-public-key = lib.replaceStrings [ "\n" ] [ "\\n" ] (
+    lib.removeSuffix "\n" (builtins.readFile ./dev_agw_public_key)
+  );
   dev-agw-endpoint = "http://gw.dev.amzsvc.com:80/";
   dev-s3-endpoint = "https://s3.eu-north-1.amazonaws.com/amnezia-dev/";
 
   prod-agw-public-key = lib.replaceStrings [ "\n" ] [ "\\n" ] (
-    builtins.readFile ./prod_agw_public_key
+    lib.removeSuffix "\n" (builtins.readFile ./prod_agw_public_key)
   );
   prod-s3-endpoint = lib.concatStringsSep ", " [
     "https://s3.eu-north-1.amazonaws.com/amnezia/"
