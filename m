From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/stevenblack: add whitelist
Date: Wed, 12 Nov 2025 18:19:07 +0000
Message-ID: <461000.patch.f586f5705b21@nixpkgs.nixlore.dev>
In-Reply-To: <461000@nixpkgs.nixlore.dev>
References: <461000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461000/commits/f586f5705b213795aa43c517436be07531b42405
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/stevenblack.nix | 24 +++++++++++++++++++++++-
 1 file changed, 23 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/config/stevenblack.nix b/nixos/modules/config/stevenblack.nix
index 95f6c9e73eb3..c09a913bcdbe 100644
--- a/nixos/modules/config/stevenblack.nix
+++ b/nixos/modules/config/stevenblack.nix
@@ -16,6 +16,18 @@ let
     ;
 
   cfg = config.networking.stevenblack;
+
+  filterHostsFile =
+    hostsFile:
+    if cfg.whitelist == [ ] then
+      hostsFile
+    else
+      let
+        pattern = lib.escape [ "." "|" ] (lib.concatStringsSep "|" cfg.whitelist);
+      in
+      pkgs.runCommand "filtered-hosts" { } ''
+        sed '/${pattern}/d' ${hostsFile} > $out
+      '';
 in
 {
   options.networking.stevenblack = {
@@ -35,10 +47,20 @@ in
       default = [ ];
       description = "Additional blocklist extensions.";
     };
+
+    whitelist = mkOption {
+      # https://datatracker.ietf.org/doc/html/rfc1035
+      type = types.listOf (types.strMatching "^[a-zA-Z0-9_-]+([.][a-zA-Z0-9_-]+)+$");
+      default = [ ];
+      description = "Domains to exclude from blocking.";
+      example = [ "s.click.aliexpress.com" ];
+    };
   };
 
   config = mkIf cfg.enable {
-    networking.hostFiles = map (x: "${getOutput x cfg.package}/hosts") ([ "ads" ] ++ cfg.block);
+    networking.hostFiles = map (x: filterHostsFile "${getOutput x cfg.package}/hosts") (
+      [ "ads" ] ++ cfg.block
+    );
   };
 
   meta.maintainers = with maintainers; [
