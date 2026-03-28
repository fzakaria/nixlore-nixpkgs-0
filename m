From: "Bruno Bigras" <24027+bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/veilid: remove old defaults
Date: Sat, 28 Mar 2026 00:38:15 +0000
Message-ID: <504262.patch.f034183bd41e@nixpkgs.nixlore.dev>
In-Reply-To: <504262@nixpkgs.nixlore.dev>
References: <504262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504262/commits/f034183bd41e214e66d7b8bf5053accb366107ce
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0141e79663db435152a245f390ab8168c13ac6ad)
---
 nixos/modules/services/networking/veilid.nix | 23 ++++++++++++--------
 1 file changed, 14 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/services/networking/veilid.nix b/nixos/modules/services/networking/veilid.nix
index 3540e9abd849..e270fe7c076c 100644
--- a/nixos/modules/services/networking/veilid.nix
+++ b/nixos/modules/services/networking/veilid.nix
@@ -10,7 +10,12 @@ let
   dataDir = "/var/db/veilid-server";
 
   settingsFormat = pkgs.formats.yaml { };
-  configFile = settingsFormat.generate "veilid-server.conf" cfg.settings;
+
+  configFile = settingsFormat.generate "veilid-server.conf" (
+    lib.converge (lib.filterAttrsRecursive (
+      _: v: v != null && v != { } && v != "" && v != [ ]
+    )) cfg.settings
+  );
 in
 {
   config = mkIf cfg.enable {
@@ -157,13 +162,13 @@ in
             };
             protected_store = {
               allow_insecure_fallback = mkOption {
-                type = types.bool;
-                default = true;
+                type = lib.types.nullOr types.bool;
+                default = null;
                 description = "If we can't use system-provided secure storage, should we proceed anyway?";
               };
               always_use_insecure_storage = mkOption {
-                type = types.bool;
-                default = true;
+                type = lib.types.nullOr types.bool;
+                default = null;
                 description = "Should we bypass any attempt to use system-provided secure storage?";
               };
               directory = mkOption {
@@ -189,8 +194,8 @@ in
             network = {
               routing_table = {
                 bootstrap = mkOption {
-                  type = types.listOf types.str;
-                  default = [ "bootstrap.veilid.net" ];
+                  type = lib.types.nullOr (types.listOf types.str);
+                  default = null;
                   description = "Host name of existing well-known Veilid bootstrap servers for the network to connect to.";
                 };
                 public_keys = lib.mkOption {
@@ -201,8 +206,8 @@ in
               };
               dht = {
                 min_peer_count = mkOption {
-                  type = types.number;
-                  default = 20;
+                  type = lib.types.nullOr types.number;
+                  default = null;
                   description = "Minimum number of nodes to keep in the peer table.";
                 };
               };
