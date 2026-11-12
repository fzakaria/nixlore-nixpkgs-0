From: "Alex James" <git@alextjam.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/transmission: add settings lock file to AppArmor profile
Date: Thu, 12 Nov 2026 21:41:18 +0000
Message-ID: <587388.patch.868fc953c76b@nixpkgs.nixlore.dev>
In-Reply-To: <587388@nixpkgs.nixlore.dev>
References: <587388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587388/commits/868fc953c76b5c35805b273b61b03a9d12a8b1d8
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Transmission 4.1.4 started acquiring a lock file in the settings
directory [1]. Add its path to transmission-daemon's AppArmor profile
with the required lock permission [2] to allow the daemon to acquire the
lock when AppArmor is enabled. This fixes `nixosTests.transmission_4`,
which currently fails on Hydra [3].

[1]: https://github.com/transmission/transmission/blob/4.1.4/libtransmission/config-dir-lock.cc
[2]: https://apparmor.net/reference/profiles-quick-reference/#file-permissions
[3]: https://hydra.nixos.org/build/350942556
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
