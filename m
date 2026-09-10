From: "Katsumi Takeuchi" <contact@recutita.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/systemd: don't restart systemd-bless-boot.service on switch
Date: Thu, 10 Sep 2026 08:57:35 +0000
Message-ID: <561855.patch.8bc6839c6ace@nixpkgs.nixlore.dev>
In-Reply-To: <561855@nixpkgs.nixlore.dev>
References: <561855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561855/commits/8bc6839c6ace8b3a26059c1038f343acade64f24
X-GitHub-Login: recutita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re-running `systemd-bless-boot good` after the current boot has been
blessed exits 1, so restarting the unit on a systemd update leaves it
failed for the rest of the boot. It still runs at boot, so boot counting
is unaffected.

Assisted-by: Claude Code with Opus 5 medium (Anthropic)
---
 nixos/modules/system/boot/systemd.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index acfb213b98e0..a2078f1ce456 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -820,6 +820,10 @@ in
     systemd.services.systemd-random-seed.restartIfChanged = false;
     systemd.services.systemd-remount-fs.restartIfChanged = false;
     systemd.services.systemd-update-utmp.restartIfChanged = false;
+    # `systemd-bless-boot good` fails once the current boot has been blessed.
+    systemd.services.systemd-bless-boot = lib.mkIf cfg.package.withBootloader {
+      restartIfChanged = false;
+    };
     systemd.targets.local-fs.unitConfig.X-StopOnReconfiguration = true;
     systemd.targets.remote-fs.unitConfig.X-StopOnReconfiguration = true;
     systemd.services.systemd-importd = lib.mkIf cfg.package.withImportd {
