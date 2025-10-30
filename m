From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/19] nixos/mpd: add openFirewall option
Date: Thu, 30 Oct 2025 13:12:58 +0000
Message-ID: <456989.patch.4b9430a62933@nixpkgs.nixlore.dev>
In-Reply-To: <456989@nixpkgs.nixlore.dev>
References: <456989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456989/commits/4b9430a629331d8660d061be5c4f7587a073e82b
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/audio/mpd.nix | 19 +++++++++++++++++++
 nixos/tests/mpd.nix                  |  2 +-
 2 files changed, 20 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/audio/mpd.nix b/nixos/modules/services/audio/mpd.nix
index 692e52f6788d..835009f6b081 100644
--- a/nixos/modules/services/audio/mpd.nix
+++ b/nixos/modules/services/audio/mpd.nix
@@ -99,6 +99,12 @@ in
         '';
       };
 
+      openFirewall = lib.mkOption {
+        type = lib.types.bool;
+        default = false;
+        description = "Open ports in the firewall for mpd.";
+      };
+
       music_directory = lib.mkOption {
         type = with lib.types; either path (strMatching "([a-z]+)://.+");
         default = "${cfg.dataDir}/music";
@@ -248,6 +254,17 @@ in
 
   config = lib.mkIf cfg.enable {
 
+    warnings =
+      lib.optional
+        (
+          !(builtins.elem cfg.bind_to_address [
+            "localhost"
+            "127.0.0.1"
+          ])
+          && !cfg.openFirewall
+        )
+        "Using '${cfg.bind_to_address}' as services.mpd.bind_to_address without enabling services.mpd.openFirewall, might prevent you from accessing MPD from other clients.";
+
     # install mpd units
     systemd.packages = [ pkgs.mpd ];
 
@@ -304,6 +321,8 @@ in
       };
     };
 
+    networking.firewall.allowedTCPPorts = lib.optionals cfg.openFirewall [ cfg.port ];
+
     users.users = lib.optionalAttrs (cfg.user == name) {
       ${name} = {
         inherit uid;
diff --git a/nixos/tests/mpd.nix b/nixos/tests/mpd.nix
index 4d8cf4cdbb02..571c1428b972 100644
--- a/nixos/tests/mpd.nix
+++ b/nixos/tests/mpd.nix
@@ -69,10 +69,10 @@ in
                 mixer_type "null"
               }
             '';
+            openFirewall = true;
           };
           musicService = musicService { inherit (defaultMpdCfg) user group dataDir; };
         })
-        { networking.firewall.allowedTCPPorts = [ 6600 ]; }
       ];
 
     serverPulseAudio =
