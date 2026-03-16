From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] contracts: use contracts.fileSecrets in stash module
Date: Mon, 16 Mar 2026 03:53:12 +0000
Message-ID: <500287.patch.1e35a8b9104c@nixpkgs.nixlore.dev>
In-Reply-To: <500287@nixpkgs.nixlore.dev>
References: <500287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500287/commits/1e35a8b9104cf67cabcf7273955836823b77242d
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: cinereal <cinereal@riseup.net>
---
 nixos/modules/services/web-apps/stash.nix | 48 +++--------------------
 1 file changed, 6 insertions(+), 42 deletions(-)

diff --git a/nixos/modules/services/web-apps/stash.nix b/nixos/modules/services/web-apps/stash.nix
index 7726c2e71d04..a3455740ec23 100644
--- a/nixos/modules/services/web-apps/stash.nix
+++ b/nixos/modules/services/web-apps/stash.nix
@@ -6,6 +6,7 @@
 }:
 let
   inherit (lib)
+    contracts
     getExe
     literalExpression
     mkEnableOption
@@ -16,6 +17,7 @@ let
     toUpper
     types
     ;
+  inherit (contracts) fileSecrets;
 
   cfg = config.services.stash;
 
@@ -374,53 +376,15 @@ let
           input = mkOption {
             description = "Input of the contract for file secrets.";
             default = { };
-            type = types.submodule {
-              options = {
-                mode = mkOption {
-                  description = ''
-                    Mode the secret file must have.
-                  '';
-                  type = types.str;
-                  default = "0400";
-                  readOnly = true;
-                };
-
-                owner = mkOption {
-                  description = ''
-                    Linux user that must own the secret file.
-                  '';
-                  type = types.str;
-                  default = cfg.user;
-                  readOnly = true;
-                };
-
-                group = mkOption {
-                  description = ''
-                    Linux group that must own the secret file.
-                  '';
-                  type = types.str;
-                  default = cfg.group;
-                  readOnly = true;
-                };
-              };
+            type = fileSecrets.input {
+              owner.default = cfg.user;
+              group.default = cfg.group;
             };
           };
 
           output = mkOption {
             description = "Output of the contract for file secrets.";
-            type = types.submodule {
-              options = {
-                path = mkOption {
-                  type = types.str;
-                  description = ''
-                    Path to the file containing the secret generated out of band.
-
-                    This path will exist after deploying to a target host,
-                    it is not available through the nix store.
-                  '';
-                };
-              };
-            };
+            type = fileSecrets.output { };
           };
         };
       };
