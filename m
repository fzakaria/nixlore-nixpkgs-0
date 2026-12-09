From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/rimgo: update for rimgo 2.x
Date: Wed, 09 Dec 2026 02:02:56 +0000
Message-ID: <599668.patch.9a8b203763f7@nixpkgs.nixlore.dev>
In-Reply-To: <599668@nixpkgs.nixlore.dev>
References: <599668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599668/commits/9a8b203763f7de33b8fc99087a88bf0440b1b308
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

package update done in https://github.com/NixOS/nixpkgs/pull/599367
---
 nixos/modules/services/web-apps/rimgo.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/rimgo.nix b/nixos/modules/services/web-apps/rimgo.nix
index 21c5b9ec5b5a..d76e84fe8dea 100644
--- a/nixos/modules/services/web-apps/rimgo.nix
+++ b/nixos/modules/services/web-apps/rimgo.nix
@@ -10,6 +10,7 @@ let
     mkOption
     mkEnableOption
     mkPackageOption
+    mkRenamedOptionModule
     mkIf
     types
     literalExpression
@@ -24,6 +25,9 @@ in
     package = mkPackageOption pkgs "rimgo" { };
     settings = mkOption {
       type = types.submodule {
+        imports = [
+          (mkRenamedOptionModule [ "ADDRESS" ] [ "ADDR" ])
+        ];
         freeformType = with types; attrsOf str;
         options = {
           PORT = mkOption {
@@ -32,7 +36,7 @@ in
             example = 69420;
             description = "The port to use.";
           };
-          ADDRESS = mkOption {
+          ADDR = mkOption {
             type = types.str;
             default = "127.0.0.1";
             example = "1.1.1.1";
