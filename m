From: "Felix Stupp" <felix.stupp@banananet.work>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/autoUpgrade: explain what happens on missed rebootWindow
Date: Sat, 28 Feb 2026 22:45:46 +0000
Message-ID: <495336.patch.3768056cda75@nixpkgs.nixlore.dev>
In-Reply-To: <495336@nixpkgs.nixlore.dev>
References: <495336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495336/commits/3768056cda75caaf9420d89ffb0f5d887703f5e3
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

esp. because it is important to know that no actual scheduling is performed and therefore that no reboot may happen if the rebootWindow is never met
---
 nixos/modules/tasks/auto-upgrade.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
index 7028c0be444d..a60fa6732406 100644
--- a/nixos/modules/tasks/auto-upgrade.nix
+++ b/nixos/modules/tasks/auto-upgrade.nix
@@ -140,9 +140,19 @@ in
       rebootWindow = lib.mkOption {
         description = ''
           Define a lower and upper time value (in HH:MM format) which
-          constitute a time window during which reboots are allowed after an upgrade.
+          constitute a time window during which reboots are allowed
+          immediately after the upgrade finishes.
+
           This option only has an effect when {option}`allowReboot` is enabled.
           The default value of `null` means that reboots are allowed at any time.
+
+          If the system should be rebooted but the time window is missed,
+          no reboot will be scheduled, and no switch will be performed.
+          The reboot will be reattempted after the next upgrade operation,
+          even when no further system upgrades are available,
+          as long as the time window is then met.
+          Therefore {option}`dates` (with and without {option}`randomizedDelaySec`)
+          should be enclosed by the time window.
         '';
         default = null;
         example = {
