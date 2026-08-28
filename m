From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/13] nixos/jitsi-meet: restart jicofo and jibri with Prosody
Date: Fri, 28 Aug 2026 21:18:15 +0000
Message-ID: <557515.patch.24c82db6cb93@nixpkgs.nixlore.dev>
In-Reply-To: <557515@nixpkgs.nixlore.dev>
References: <557515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557515/commits/24c82db6cb9339c1067905ccb91eee4148b1cccf
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/jitsi-meet.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/nixos/modules/services/web-apps/jitsi-meet.nix b/nixos/modules/services/web-apps/jitsi-meet.nix
index 9c493cd2a370..a576c34bca26 100644
--- a/nixos/modules/services/web-apps/jitsi-meet.nix
+++ b/nixos/modules/services/web-apps/jitsi-meet.nix
@@ -457,6 +457,20 @@ in
       "d '/var/lib/jitsi-meet' 0750 root jitsi-meet - -"
     ];
 
+    systemd.services.jicofo = mkIf (cfg.jicofo.enable && cfg.prosody.enable) {
+      partOf = [ "prosody.service" ];
+      after = [ "prosody.service" ];
+    };
+    systemd.services.jibri =
+      mkIf ((config.services.jibri.enable || cfg.jibri.enable) && cfg.prosody.enable)
+        {
+          partOf = [ "prosody.service" ];
+          after = [
+            "jicofo.service"
+            "prosody.service"
+          ];
+        };
+
     systemd.services.jitsi-meet-init-secrets = {
       wantedBy = [ "multi-user.target" ];
       before = [
