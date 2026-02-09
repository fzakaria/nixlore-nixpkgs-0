From: "Gaute Ravndal" <gaute.ravndal@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/fish: add `ignoredCompletionPackages` option
Date: Mon, 09 Feb 2026 21:40:12 +0000
Message-ID: <488867.patch.bed59deb96b6@nixpkgs.nixlore.dev>
In-Reply-To: <488867@nixpkgs.nixlore.dev>
References: <488867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488867/commits/bed59deb96b62eb02cc5a0c543360e966fc10594
X-GitHub-Login: gravndal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/fish.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/programs/fish.nix b/nixos/modules/programs/fish.nix
index 1031a0bd8dc0..7ec8a4c256f4 100644
--- a/nixos/modules/programs/fish.nix
+++ b/nixos/modules/programs/fish.nix
@@ -86,6 +86,15 @@ in
         '';
       };
 
+      ignoredCompletionPackages = lib.mkOption {
+        type = lib.types.listOf lib.types.package;
+        default = [ ];
+        example = lib.literalExpression "[ config.system.build.manual.nixos-configuration-reference-manpage ]";
+        description = ''
+          Packages to ignore when generateing completions, if {option}`programs.fish.generateCompletions` is enabled.
+        '';
+      };
+
       vendor.config.enable = lib.mkOption {
         type = lib.types.bool;
         default = true;
@@ -304,7 +313,9 @@ in
           pkgs.buildEnv {
             name = "system_fish-completions";
             ignoreCollisions = true;
-            paths = map generateCompletions (config.environment.systemPackages ++ cfg.extraCompletionPackages);
+            paths = map generateCompletions (
+              lib.subtractLists cfg.ignoredCompletionPackages (cfge.systemPackages ++ cfg.extraCompletionPackages)
+            );
           };
       })
 
