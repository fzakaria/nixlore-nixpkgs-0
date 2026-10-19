From: "WitteShadovv" <contact@witteshadovv.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] nixos/portmaster: make the log directory private
Date: Mon, 19 Oct 2026 13:09:39 +0000
Message-ID: <575990.patch.f94b7994c1a1@nixpkgs.nixlore.dev>
In-Reply-To: <575990@nixpkgs.nixlore.dev>
References: <575990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575990/commits/f94b7994c1a1463a763699ccaaaf39a9123ab3ea
X-GitHub-Login: WitteShadovv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Portmaster creates its log directory with 0700, as logs can contain
sensitive data, and the log files themselves with 0644. The tmpfiles
rule created the directory with 0755 first, so os.MkdirAll left it
alone and every local user could read the logs. Since tmpfiles adjusts
existing directories, this also fixes current installations.

Assisted-by: OpenCode (Claude Opus 5.5)
---
 nixos/modules/services/networking/portmaster.nix | 5 +++--
 nixos/tests/portmaster.nix                       | 1 +
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/portmaster.nix b/nixos/modules/services/networking/portmaster.nix
index 292c98aef5de..d69d1eb0d977 100644
--- a/nixos/modules/services/networking/portmaster.nix
+++ b/nixos/modules/services/networking/portmaster.nix
@@ -674,8 +674,9 @@ in
     boot.kernelModules = [ "nfnetlink_queue" ];
 
     systemd = {
-      tmpfiles.settings."10-portmaster" = genAttrs tmpfileDirectories (_: {
-        d = tmpfileDir;
+      tmpfiles.settings."10-portmaster" = genAttrs tmpfileDirectories (dir: {
+        # Logs can contain sensitive data; upstream creates this directory as 0700.
+        d = tmpfileDir // optionalAttrs (dir == logsDir) { mode = "0700"; };
       });
 
       services.portmaster = {
diff --git a/nixos/tests/portmaster.nix b/nixos/tests/portmaster.nix
index 6350db96f988..a4338587a64a 100644
--- a/nixos/tests/portmaster.nix
+++ b/nixos/tests/portmaster.nix
@@ -254,6 +254,7 @@ in
       machine.succeed("systemctl cat portmaster.service | grep -F -- '--bin-dir=${fakePortmaster}/lib/portmaster'")
       machine.succeed("systemctl cat portmaster.service | grep -F -- '--data-dir=${stateDir}'")
       machine.succeed("systemctl cat portmaster.service | grep -F -- '--log-dir=${stateDir}/logs'")
+      machine.succeed("test \"$(stat -c %a ${stateDir}/logs)\" = 700")
       machine.succeed("systemctl cat portmaster.service | grep -F 'ReadOnlyPaths=/nix/store'")
       machine.fail("systemctl cat portmaster.service | grep -F -- '--devmode'")
 
