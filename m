From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/13] nixos/jitsi-meet: load muc_meeting_id on MUC components
Date: Fri, 28 Aug 2026 21:18:12 +0000
Message-ID: <557515.patch.1bffc5414d0c@nixpkgs.nixlore.dev>
In-Reply-To: <557515@nixpkgs.nixlore.dev>
References: <557515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557515/commits/1bffc5414d0c37beb7fe057c0e88009708d08a25
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/jitsi-meet.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/services/web-apps/jitsi-meet.nix b/nixos/modules/services/web-apps/jitsi-meet.nix
index b7da3b47371e..a56a8ab79974 100644
--- a/nixos/modules/services/web-apps/jitsi-meet.nix
+++ b/nixos/modules/services/web-apps/jitsi-meet.nix
@@ -262,6 +262,8 @@ in
           allowners_muc = cfg.prosody.allowners_muc;
           roomLocking = false;
           roomDefaultPublicJids = true;
+          # muc_meeting_id loads jitsi_permissions for moderator features
+          extraModules = [ "muc_meeting_id" ];
           extraConfig = ''
             restrict_room_creation = true
             storage = "memory"
@@ -273,6 +275,7 @@ in
           name = "Jitsi Meet Breakout MUC";
           roomLocking = false;
           roomDefaultPublicJids = true;
+          extraModules = [ "muc_meeting_id" ];
           extraConfig = ''
             restrict_room_creation = true
             storage = "memory"
