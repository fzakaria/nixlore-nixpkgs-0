From: "n" <54501296+2hexed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixos/vscode: requested fixes
Date: Fri, 26 Dec 2025 13:21:25 +0000
Message-ID: <474330.patch.ee352a5174c3@nixpkgs.nixlore.dev>
In-Reply-To: <474330@nixpkgs.nixlore.dev>
References: <474330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474330/commits/ee352a5174c327b19988a78b5ac1515efdefa5af
X-GitHub-Login: 2hexed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/vscode.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/programs/vscode.nix b/nixos/modules/programs/vscode.nix
index 75b82d28aed3..409957e9568c 100644
--- a/nixos/modules/programs/vscode.nix
+++ b/nixos/modules/programs/vscode.nix
@@ -7,6 +7,7 @@
 
 let
   cfg = config.programs.vscode;
+  format = pkgs.formats.json { };
 in
 {
   options.programs.vscode = {
@@ -37,7 +38,7 @@ in
     };
 
     policies = lib.mkOption {
-      type = lib.types.attrs;
+      type = format.type;
       default = { };
       example = lib.literalExpression ''
         {
@@ -65,7 +66,7 @@ in
     ];
 
     environment.etc."vscode/policy.json" = lib.mkIf (cfg.policies != { }) {
-      text = builtins.toJSON cfg.policies;
+      text = json.generate "policy.json" cfg.policies;
     };
 
     environment.variables.EDITOR = lib.mkIf cfg.defaultEditor (
