From: "Nikolaos Karaolidis" <nick@karaolidis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/rpcbind: drop with lib
Date: Thu, 09 Jul 2026 17:14:57 +0000
Message-ID: <540058.patch.90c69965db78@nixpkgs.nixlore.dev>
In-Reply-To: <540058@nixpkgs.nixlore.dev>
References: <540058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540058/commits/90c69965db7886edfe52a80ca6e8f92b7de115ca
X-GitHub-Login: karaolidis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Nikolaos Karaolidis <nick@karaolidis.com>
---
 nixos/modules/services/networking/rpcbind.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/networking/rpcbind.nix b/nixos/modules/services/networking/rpcbind.nix
index 2a742aec7f50..f16d44af4816 100644
--- a/nixos/modules/services/networking/rpcbind.nix
+++ b/nixos/modules/services/networking/rpcbind.nix
@@ -5,8 +5,6 @@
   ...
 }:
 
-with lib;
-
 {
 
   ###### interface
@@ -15,8 +13,8 @@ with lib;
 
     services.rpcbind = {
 
-      enable = mkOption {
-        type = types.bool;
+      enable = lib.mkOption {
+        type = lib.types.bool;
         default = false;
         description = ''
           Whether to enable `rpcbind`, an ONC RPC directory service
@@ -32,8 +30,8 @@ with lib;
 
   ###### implementation
 
-  config = mkMerge [
-    (mkIf config.services.rpcbind.enable {
+  config = lib.mkMerge [
+    (lib.mkIf config.services.rpcbind.enable {
       environment.systemPackages = [ pkgs.rpcbind ];
 
       systemd.packages = [ pkgs.rpcbind ];
