From: "Vivek" <vivek@master-hax.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] [nixos] add support for multiple default channels
Date: Tue, 25 Nov 2025 04:41:37 +0000
Message-ID: <464800.patch.df358945541a@nixpkgs.nixlore.dev>
In-Reply-To: <464800@nixpkgs.nixlore.dev>
References: <464800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464800/commits/df358945541a369bdd98a4b3ac0218795154f7cf
X-GitHub-Login: master-hax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/nix-channel.nix | 19 +++++++++++++++----
 1 file changed, 15 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/config/nix-channel.nix b/nixos/modules/config/nix-channel.nix
index b05505687193..8bfcbf400376 100644
--- a/nixos/modules/config/nix-channel.nix
+++ b/nixos/modules/config/nix-channel.nix
@@ -18,6 +18,15 @@ let
 
   cfg = config.nix;
 
+  channelsFilePlaintext = pkgs.writeTextFile {
+    name = "plaintext-channels-file";
+    text = builtins.concatStringsSep "\n" config.system.defaultChannels;
+  };
+
+  channelsFileBase64 = pkgs.runCommand "base64-encode-file" { buildInputs = [ pkgs.basez ]; } ''
+    base64 --input="${channelsFilePlaintext}" --output="$out"
+  '';
+
 in
 {
   options = {
@@ -68,11 +77,13 @@ in
     };
 
     system = {
-      defaultChannel = mkOption {
+      defaultChannels = mkOption {
         internal = true;
         type = types.str;
-        default = "https://channels.nixos.org/nixos-unstable";
-        description = "Default NixOS channel to which the root user is subscribed.";
+        default = [
+          "https://channels.nixos.org/nixos-unstable nixos"
+        ];
+        description = "Default NixOS channels to which the root user is subscribed.";
       };
     };
   };
@@ -96,7 +107,7 @@ in
     };
 
     systemd.tmpfiles.rules = lib.mkIf cfg.channel.enable [
-      ''f /root/.nix-channels - - - - ${config.system.defaultChannel} nixos\n''
+      ''f~ /root/.nix-channels - - - - ${builtins.readFile channelsFileBase64}''
     ];
 
     system.activationScripts.no-nix-channel = mkIf (!cfg.channel.enable) (
