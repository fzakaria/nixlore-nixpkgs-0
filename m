From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/qbittorrent: escape newlines in config values
Date: Sun, 23 Nov 2025 20:34:24 +0000
Message-ID: <464372.patch.dfaf57caa02b@nixpkgs.nixlore.dev>
In-Reply-To: <464372@nixpkgs.nixlore.dev>
References: <464372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464372/commits/dfaf57caa02bc135ee77ec978edeebed0cb22b7f
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/torrent/qbittorrent.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/torrent/qbittorrent.nix b/nixos/modules/services/torrent/qbittorrent.nix
index 44c710c6da6b..4bfcf309a16a 100644
--- a/nixos/modules/services/torrent/qbittorrent.nix
+++ b/nixos/modules/services/torrent/qbittorrent.nix
@@ -17,6 +17,7 @@ let
     mkIf
     maintainers
     escape
+    replaceString
     collect
     mapAttrsRecursive
     optionals
@@ -43,7 +44,9 @@ let
           collect isString (
             mapAttrsRecursive (
               path: value:
-              "${escape [ sep ] (concatStringsSep "\\" ([ k ] ++ path))}${sep}${mkValueStringDefault { } value}"
+              "${escape [ sep ] (concatStringsSep "\\" ([ k ] ++ path))}${sep}${
+                replaceString "\n" "\\n" (mkValueStringDefault { } value)
+              }"
             ) v
           )
         )
