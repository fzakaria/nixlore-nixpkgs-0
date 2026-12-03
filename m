From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/modular-services: make backend switchable
Date: Thu, 03 Dec 2026 10:34:14 +0000
Message-ID: <597017.patch.12dfd75d3a28@nixpkgs.nixlore.dev>
In-Reply-To: <597017@nixpkgs.nixlore.dev>
References: <597017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597017/commits/12dfd75d3a28bf0549c339f89921e9e005aeb5ed
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/service/systemd/system.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/service/systemd/system.nix b/nixos/modules/system/service/systemd/system.nix
index b0b49b98e500..38c4e1344d88 100644
--- a/nixos/modules/system/service/systemd/system.nix
+++ b/nixos/modules/system/service/systemd/system.nix
@@ -76,6 +76,12 @@ in
 
   # First half of the magic: mix systemd logic into the otherwise abstract services
   options = {
+    system.modularServices.systemd.enable =
+      lib.mkEnableOption "the systemd backend for modular services (`system.services`)"
+      // {
+        default = true;
+      };
+
     system.services = mkOption {
       description = ''
         A collection of NixOS [modular services](https://nixos.org/manual/nixos/unstable/#modular-services) that are configured as systemd services.
@@ -87,7 +93,7 @@ in
   };
 
   # Second half of the magic: siphon units that were defined in isolation to the system
-  config = {
+  config = lib.mkIf config.system.modularServices.systemd.enable {
 
     assertions = concatLists (
       mapAttrsToList (
