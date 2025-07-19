From: "passivedragon" <passivedragon@donotrackplus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update tabby.nix - add chat-model
Date: Sat, 19 Jul 2025 15:04:45 +0000
Message-ID: <426684.patch.8b690c89e565@nixpkgs.nixlore.dev>
In-Reply-To: <426684@nixpkgs.nixlore.dev>
References: <426684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426684/commits/8b690c89e5652cc4ec0717c152da222a30a35129
X-GitHub-Login: passivedragon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

add a chat-model option
---
 nixos/modules/services/misc/tabby.nix | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/tabby.nix b/nixos/modules/services/misc/tabby.nix
index 653bc9879288..664ddc344abe 100644
--- a/nixos/modules/services/misc/tabby.nix
+++ b/nixos/modules/services/misc/tabby.nix
@@ -74,6 +74,21 @@ in
         '';
       };
 
+      chat-model = lib.mkOption {
+        type = types.str;
+        default = "TabbyML/Qwen2.5-Coder-7B-Instruct";
+        description = ''
+          Specify the model that tabby will use for chatting.
+
+          This model will be downloaded automatically if it is not already present.
+
+          Also see the model option.
+
+          See for Model Options:
+          > https://github.com/TabbyML/registry-tabby
+        '';
+      };
+
       acceleration = lib.mkOption {
         type = types.nullOr (
           types.enum [
@@ -156,7 +171,7 @@ in
           serviceConfig = lib.mkMerge [
             serviceUser
             {
-              ExecStart = "${lib.getExe tabbyPackage} serve --model ${cfg.model} --host ${cfg.host} --port ${toString cfg.port} --device ${tabbyPackage.featureDevice}";
+              ExecStart = "${lib.getExe tabbyPackage} serve --model ${cfg.model} --chat-model ${cfg.chat-model} --host ${cfg.host} --port ${toString cfg.port} --device ${tabbyPackage.featureDevice}";
             }
           ];
         };
