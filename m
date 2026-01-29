From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/mpd: allow to explicitly close firewall without a warning
Date: Thu, 29 Jan 2026 08:56:22 +0000
Message-ID: <484995.patch.9638294b1d27@nixpkgs.nixlore.dev>
In-Reply-To: <484995@nixpkgs.nixlore.dev>
References: <484995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484995/commits/9638294b1d2732ef5b96e3eabd0ff6b006f0dcb7
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #484912 and addresses the comments here:

https://github.com/NixOS/nixpkgs/pull/456989#discussion_r2642740944
---
 nixos/modules/services/audio/mpd.nix | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/audio/mpd.nix b/nixos/modules/services/audio/mpd.nix
index b6cbe78d414b..909f78d9a04e 100644
--- a/nixos/modules/services/audio/mpd.nix
+++ b/nixos/modules/services/audio/mpd.nix
@@ -143,9 +143,13 @@ in
       };
 
       openFirewall = lib.mkOption {
-        type = lib.types.bool;
-        default = false;
-        description = "Open ports in the firewall for mpd.";
+        type = lib.types.nullOr lib.types.bool;
+        default = null;
+        description = ''
+          Open ports in the firewall for mpd. If `null` (default), you might
+          get a warning asking you to set it explicitly to `true` or `false`,
+          depending upon the value of `services.mpd.settings.bind_to_address`.
+        '';
       };
 
       settings = lib.mkOption {
@@ -378,9 +382,9 @@ in
             ])
             || (lib.hasPrefix "/" cfg.settings.bind_to_address)
           )
-          && !cfg.openFirewall
+          && (isNull cfg.openFirewall)
         )
-        "Using '${cfg.settings.bind_to_address}' as services.mpd.settings.bind_to_address without enabling services.mpd.openFirewall, might prevent you from accessing MPD from other clients.";
+        "Using '${cfg.settings.bind_to_address}' as services.mpd.settings.bind_to_address without enabling services.mpd.openFirewall, might prevent you from accessing MPD from other clients. To suppress this warning, set services.mpd.openFirewall explicitly to `false`";
 
     # install mpd units
     systemd.packages = [ pkgs.mpd ];
@@ -438,7 +442,9 @@ in
       };
     };
 
-    networking.firewall.allowedTCPPorts = lib.optionals cfg.openFirewall [ cfg.settings.port ];
+    networking.firewall.allowedTCPPorts = lib.optionals (
+      builtins.isBool cfg.openFirewall && cfg.openFirewall
+    ) [ cfg.settings.port ];
 
     users.users = lib.optionalAttrs (cfg.user == name) {
       ${name} = {
