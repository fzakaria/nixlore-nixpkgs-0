From: "ooonea" <35407790+ooonea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/systemd: keep the timesync account for D-Bus policy
Date: Sat, 24 Oct 2026 01:25:54 +0000
Message-ID: <578122.patch.5d47e702691b@nixpkgs.nixlore.dev>
In-Reply-To: <578122@nixpkgs.nixlore.dev>
References: <578122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578122/commits/5d47e702691bad2fd7a2479f21ec263b15605d8d
X-GitHub-Login: ooonea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Systemd installs the timesync1 D-Bus policy even when timesyncd is disabled. Keep its account defined with the systemd network and resolve accounts, preserving the configured UID and GID.

Validation: four native NixOS evaluation cases passed, including the disabled-service case with no invalid-user errors.

Assisted-by: OpenAI Codex (GPT-6 Astra)
Assisted-by: OpenAI Codex (GPT-6 Luna)
---
 nixos/modules/system/boot/systemd.nix   | 5 +++++
 nixos/modules/system/boot/timesyncd.nix | 6 ------
 2 files changed, 5 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index 87c35abcc554..9c6bc304b68e 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -731,6 +731,11 @@ in
       group = "systemd-resolve";
     };
     users.groups.systemd-resolve.gid = config.ids.gids.systemd-resolve;
+    users.users.systemd-timesync = {
+      uid = config.ids.uids.systemd-timesync;
+      group = "systemd-timesync";
+    };
+    users.groups.systemd-timesync.gid = config.ids.gids.systemd-timesync;
 
     # Target for ‘charon send-keys’ to hook into.
     users.groups.keys.gid = config.ids.gids.keys;
diff --git a/nixos/modules/system/boot/timesyncd.nix b/nixos/modules/system/boot/timesyncd.nix
index ec1deeaad49f..0068cb0ce700 100644
--- a/nixos/modules/system/boot/timesyncd.nix
+++ b/nixos/modules/system/boot/timesyncd.nix
@@ -100,11 +100,5 @@ in
 
     environment.etc."systemd/timesyncd.conf".text =
       utils.systemdUtils.lib.settingsToSections cfg.settings;
-
-    users.users.systemd-timesync = {
-      uid = config.ids.uids.systemd-timesync;
-      group = "systemd-timesync";
-    };
-    users.groups.systemd-timesync.gid = config.ids.gids.systemd-timesync;
   };
 }
