From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/frigate: Add preCheckConfig
Date: Thu, 14 Aug 2025 02:27:48 +0000
Message-ID: <433539.patch.b153fe260e01@nixpkgs.nixlore.dev>
In-Reply-To: <433539@nixpkgs.nixlore.dev>
References: <433539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433539/commits/b153fe260e0147bf8f31347619f8625161de2ff7
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this, many use cases will fail due to missing env vars for
secrets. This is inspired by e.g. `networking.nftables.preCheckRuleset`.
---
 nixos/modules/services/video/frigate.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/nixos/modules/services/video/frigate.nix b/nixos/modules/services/video/frigate.nix
index 08fc665cc2d7..fd63a82b3e8b 100644
--- a/nixos/modules/services/video/frigate.nix
+++ b/nixos/modules/services/video/frigate.nix
@@ -53,6 +53,7 @@ let
         cp ${configFileUnchecked} $out
         export CONFIG_FILE=$out
         export PYTHONPATH=${cfg.package.pythonPath}
+        ${cfg.preCheckConfig}
         ${cfg.package.python.interpreter} -m frigate --validate-config || error
       '';
   configFile = if cfg.checkConfig then configFileChecked else configFileUnchecked;
@@ -204,6 +205,16 @@ in
       '';
     };
 
+    preCheckConfig = mkOption {
+      type = types.lines;
+      default = "";
+      description = ''
+        This script gets run before the config is checked. It can be used to,
+        e.g., set environment variables needed or transform the config
+        (available as `$out`) to make it checkable in the sandbox.
+      '';
+    };
+
     settings = mkOption {
       type = submodule {
         freeformType = format.type;
