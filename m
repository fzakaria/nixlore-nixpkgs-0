From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/30] nixos/stash: use `mkContract`
Date: Fri, 03 Apr 2026 16:53:50 +0000
Message-ID: <506343.patch.0d9778b97503@nixpkgs.nixlore.dev>
In-Reply-To: <506343@nixpkgs.nixlore.dev>
References: <506343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506343/commits/0d9778b975033d7ec6c8ee150c772b161acca9dd
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use `lib.contracts.fileSecrets.mkContract` to make the type of the
secret options. The type is the same as before, but the module does
not declare the `request` submodule itself.

Assisted-by: Claude:claude-opus-5-5
Claude-Session: https://claude.ai/code/session_016rruTfmDuCSj848uMGiiYW
---
 nixos/modules/services/web-apps/stash.nix | 30 +++++++++--------------
 1 file changed, 12 insertions(+), 18 deletions(-)

diff --git a/nixos/modules/services/web-apps/stash.nix b/nixos/modules/services/web-apps/stash.nix
index c3688d8aea21..8c97e7b3dae5 100644
--- a/nixos/modules/services/web-apps/stash.nix
+++ b/nixos/modules/services/web-apps/stash.nix
@@ -369,24 +369,18 @@ let
 
   secretOptionType =
     let
-      contractSecretsType = types.submodule {
-        imports = [ lib.contracts.fileSecrets.interface ];
-        options.request = mkOption {
-          default = { };
-          type = types.submodule {
-            options = {
-              mode = mkOption { readOnly = true; };
-              owner = mkOption {
-                default = cfg.user;
-                defaultText = literalExpression "config.services.stash.user";
-                readOnly = true;
-              };
-              group = mkOption {
-                default = cfg.group;
-                defaultText = literalExpression "config.services.stash.group";
-                readOnly = true;
-              };
-            };
+      contractSecretsType = lib.contracts.fileSecrets.mkContract {
+        request = {
+          mode.readOnly = true;
+          owner = {
+            default = cfg.user;
+            defaultText = literalExpression "config.services.stash.user";
+            readOnly = true;
+          };
+          group = {
+            default = cfg.group;
+            defaultText = literalExpression "config.services.stash.group";
+            readOnly = true;
           };
         };
       };
