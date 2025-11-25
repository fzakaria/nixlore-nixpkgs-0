From: "Vivek" <vivek@master-hax.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] refactor?
Date: Tue, 25 Nov 2025 04:41:40 +0000
Message-ID: <464800.patch.07fe8d3581ed@nixpkgs.nixlore.dev>
In-Reply-To: <464800@nixpkgs.nixlore.dev>
References: <464800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464800/commits/07fe8d3581edbec5eb329bf6e7d3a2e2ad00eb1c
X-GitHub-Login: master-hax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/nix-channel.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/config/nix-channel.nix b/nixos/modules/config/nix-channel.nix
index 9f0100149eb8..1bad20988327 100644
--- a/nixos/modules/config/nix-channel.nix
+++ b/nixos/modules/config/nix-channel.nix
@@ -27,6 +27,8 @@ let
     base64 --input="${channelsFilePlaintext}" --output="$out"
   '';
 
+  channelsFileEncodedContent = ''${builtins.readFile channelsFileBase64}'';
+
 in
 {
   options = {
@@ -107,7 +109,7 @@ in
     };
 
     systemd.tmpfiles.rules = lib.mkIf cfg.channel.enable [
-      ''f~ /root/.nix-channels - - - - ${builtins.readFile channelsFileBase64}''
+      ''f~ /root/.nix-channels - - - - ${channelsFileEncodedContent}''
     ];
 
     system.activationScripts.no-nix-channel = mkIf (!cfg.channel.enable) (
