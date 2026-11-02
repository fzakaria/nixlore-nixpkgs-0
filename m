From: "mads256h" <mail@madsmogensen.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/transmission: Apparmor: Allow locking lock file
Date: Mon, 02 Nov 2026 14:33:18 +0000
Message-ID: <582256.patch.ae8a239d5401@nixpkgs.nixlore.dev>
In-Reply-To: <582256@nixpkgs.nixlore.dev>
References: <582256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582256/commits/ae8a239d54012bd5fc6b618c9a5e1b0e7850b865
X-GitHub-Login: mads256h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Transmission 4.1.4 adds a check for multiple instances by locking a lock
file in the config directory. If it can't lock, it bails. Therefore allow
it to lock the lock file in the config directory in the apparmor profile.

Co-authored-by: Eric W. <robo-eric@gmx.de>
---
 nixos/modules/services/torrent/transmission.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/torrent/transmission.nix b/nixos/modules/services/torrent/transmission.nix
index 2ef6fd97563a..a9ed96996817 100644
--- a/nixos/modules/services/torrent/transmission.nix
+++ b/nixos/modules/services/torrent/transmission.nix
@@ -608,6 +608,7 @@ in
       ${config.systemd.services.transmission.environment.CURL_CA_BUNDLE} r,
 
       owner ${cfg.home}/${settingsDir}/** rw,
+      owner ${cfg.home}/${settingsDir}/lock rwk,
       ${cfg.settings.download-dir}/** rw,
       ${optionalString cfg.settings.incomplete-dir-enabled ''
         ${cfg.settings.incomplete-dir}/** rw,
