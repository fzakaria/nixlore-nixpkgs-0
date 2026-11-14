From: "mads256h" <mail@madsmogensen.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/transmission: Apparmor: Allow locking lock file
Date: Sat, 14 Nov 2026 12:10:11 +0000
Message-ID: <588107.patch.61935607b2a5@nixpkgs.nixlore.dev>
In-Reply-To: <588107@nixpkgs.nixlore.dev>
References: <588107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588107/commits/61935607b2a5c0657e4eaacf07496cb863851d79
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Transmission 4.1.4 adds a check for multiple instances by locking a lock
file in the config directory. If it can't lock, it bails. Therefore allow
it to lock the lock file in the config directory in the apparmor profile.

Co-authored-by: Eric W. <robo-eric@gmx.de>
(cherry picked from commit ae8a239d54012bd5fc6b618c9a5e1b0e7850b865)
---
 nixos/modules/services/torrent/transmission.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/torrent/transmission.nix b/nixos/modules/services/torrent/transmission.nix
index 75dbe6886b5f..b5ceb83344f9 100644
--- a/nixos/modules/services/torrent/transmission.nix
+++ b/nixos/modules/services/torrent/transmission.nix
@@ -607,6 +607,7 @@ in
       ${config.systemd.services.transmission.environment.CURL_CA_BUNDLE} r,
 
       owner ${cfg.home}/${settingsDir}/** rw,
+      owner ${cfg.home}/${settingsDir}/lock rwk,
       ${cfg.settings.download-dir}/** rw,
       ${optionalString cfg.settings.incomplete-dir-enabled ''
         ${cfg.settings.incomplete-dir}/** rw,
