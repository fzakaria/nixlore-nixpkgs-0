From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/34] nixos/systemd: lib.concatLists map -> lib.concatMap
Date: Sun, 26 Oct 2025 11:13:07 +0000
Message-ID: <455788.patch.9406b411edee@nixpkgs.nixlore.dev>
In-Reply-To: <455788@nixpkgs.nixlore.dev>
References: <455788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455788/commits/9406b411edeec98c790ef1d619763f94823b618e
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/systemd.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index c7e81bb44335..cd9bd4824c25 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -488,8 +488,7 @@ in
           ) "${name}.${typeStr} is ordered after 'network-online.target' but doesn't depend on it";
         mkNetOnlineWarns =
           typeStr: defs: lib.concatLists (lib.mapAttrsToList (mkOneNetOnlineWarn typeStr) defs);
-        mkMountNetOnlineWarns =
-          typeStr: defs: lib.concatLists (map (m: mkOneNetOnlineWarn typeStr m.what m) defs);
+        mkMountNetOnlineWarns = typeStr: defs: lib.concatMap (m: mkOneNetOnlineWarn typeStr m.what m) defs;
       in
       concatLists (
         mapAttrsToList (
