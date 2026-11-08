From: "Oleg" <varsoug@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] amnezia-vpn: strip trailing newline from AGW public keys
Date: Sun, 08 Nov 2026 19:37:32 +0000
Message-ID: <585071.patch.51cf6982ae70@nixpkgs.nixlore.dev>
In-Reply-To: <585071@nixpkgs.nixlore.dev>
References: <585071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585071/commits/51cf6982ae7063001f4430ac1a0e5b0ff9bd4083
X-GitHub-Login: varsoug
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The client derives the AES key and IV for Amnezia Gateway payload
decryption from SHA-512 of the exact PEM bytes. The PEM files in this
package end with a trailing newline while upstream's official binary
embeds the key without it, so the derived key differs and every AGW
response fails to decrypt ("bad decrypt"), leaving Amnezia Premium
servers stuck in an endless "Connecting" state.

Strip the trailing newline from both keys before escaping them for the
compiler definition.
---
 pkgs/by-name/am/amnezia-vpn/package.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/am/amnezia-vpn/package.nix b/pkgs/by-name/am/amnezia-vpn/package.nix
index bb6e1b3c1736..2a4918dea385 100644
--- a/pkgs/by-name/am/amnezia-vpn/package.nix
+++ b/pkgs/by-name/am/amnezia-vpn/package.nix
@@ -62,12 +62,19 @@ let
   # Amnezia Gateway (AGW) public keys for premium server list verification.
   # These build-time values are not published in the source repository and
   # were extracted from the official 5.0.0.5 Linux binary.
-  dev-agw-public-key = lib.replaceStrings [ "\n" ] [ "\\n" ] (builtins.readFile ./dev_agw_public_key);
+  #
+  # The trailing newline must be stripped: the client hashes the exact PEM
+  # bytes with SHA-512 to derive the AES key and IV used for AGW payload
+  # decryption, so a final newline yields a wrong key and every response
+  # fails to decrypt.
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
