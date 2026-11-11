From: "LuoChen" <luochen1990@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/config/sysfs: restart setters atomically on switch
Date: Wed, 11 Nov 2026 16:18:58 +0000
Message-ID: <586792.patch.955bbe926cde@nixpkgs.nixlore.dev>
In-Reply-To: <586792@nixpkgs.nixlore.dev>
References: <586792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586792/commits/955bbe926cde445d0211fdce00c0a6116cc636e8
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The path watchers are level-triggered (PathExistsGlob): per
systemd.path(5), when the service triggered by a path unit terminates,
"monitored paths are checked immediately again, and the service
accordingly restarted instantly".

switch-to-configuration stops changed units before daemon-reload and
starts them again only after it. In that window the watcher restarts a
stopped nixos-sysfs@ instance using the still-loaded old definition,
rewriting the old attribute value. The later start is then a no-op
because the instance is active again (Type=oneshot,
RemainAfterExit=yes), so the new value never gets applied until the
unit is restarted again — in practice, at the next reboot.

Restarting atomically (stopIfChanged = false) closes that window: the
single restart job only runs after daemon-reload, with the new
definition, and cannot be interleaved by the watcher.

Assisted-by: OpenCode coding agent (ZhipuAI GLM-5.3)
---
 nixos/modules/config/sysfs.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/modules/config/sysfs.nix b/nixos/modules/config/sysfs.nix
index 2f23d171c7c6..1272f458f048 100644
--- a/nixos/modules/config/sysfs.nix
+++ b/nixos/modules/config/sysfs.nix
@@ -215,6 +215,12 @@ in
       services."nixos-sysfs@" = {
         description = "/%I attribute setter";
 
+        # Apply definition changes with an atomic restart: when a setter is
+        # stopped during a switch, the level-triggered PathExistsGlob watcher
+        # immediately restarts it with the old definition, rewriting the old
+        # value, so changes would otherwise not take effect until reboot.
+        stopIfChanged = false;
+
         unitConfig = {
           DefaultDependencies = false;
           AssertPathIsMountPoint = "/sys";
