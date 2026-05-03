From: "x7c2d" <me@x7c2d.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/modemmanager: refactor to use lib.mkMerge
Date: Sun, 03 May 2026 10:18:46 +0000
Message-ID: <516073.patch.f56b5918665b@nixpkgs.nixlore.dev>
In-Reply-To: <516073@nixpkgs.nixlore.dev>
References: <516073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516073/commits/f56b5918665b57279603657c0c37c56bc8001dec
X-GitHub-Login: x7c2d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/modemmanager.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/networking/modemmanager.nix b/nixos/modules/services/networking/modemmanager.nix
index 599c57da9b3f..04ef8409115d 100644
--- a/nixos/modules/services/networking/modemmanager.nix
+++ b/nixos/modules/services/networking/modemmanager.nix
@@ -85,8 +85,8 @@ in
       ResultActive=yes
     */
     security.polkit.enable = true;
-    security.polkit.extraConfig = lib.concatStrings [
-      (lib.optionalString useNetworkManager ''
+    security.polkit.extraConfig = lib.mkMerge [
+      (lib.mkIf useNetworkManager ''
         polkit.addRule(function(action, subject) {
           if (
             subject.isInGroup("networkmanager")
@@ -95,7 +95,7 @@ in
               { return polkit.Result.YES; }
         });
       '')
-      (lib.optionalString useNetworkd ''
+      (lib.mkIf useNetworkd ''
         polkit.addRule(function(action, subject) {
           if (
             subject.isInGroup("systemd-network")
