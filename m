From: "zimward" <zimward@zimward.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/pid-fan-controller: remove deep configuration rewriting; update service wantedBy
Date: Fri, 07 Aug 2026 18:47:27 +0000
Message-ID: <550273.patch.97e4f3b42ae7@nixpkgs.nixlore.dev>
In-Reply-To: <550273@nixpkgs.nixlore.dev>
References: <550273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550273/commits/97e4f3b42ae7ea858caac1984911accdff492f85
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |  2 ++
 .../services/hardware/pid-fan-controller.nix  | 36 +++----------------
 2 files changed, 6 insertions(+), 32 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index b03d72b733dd..ac50af9a699f 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -103,6 +103,8 @@
 
 - Support for the legacy U‐Boot image format has been removed from the initrd generators, as it is deprecated upstream and no longer used by any platform in Nixpkgs.
 
+- `services.pid-fan-controller` no longer provides deep configuration rewriting and adheres now fully to RFC42.
+
 - The `extraArgs` and `check` arguments to `nixos/lib/eval-config.nix` (and therefore to `lib.nixosSystem`) have been removed after being deprecated with a warning since 2021. Passing them is now an evaluation error. Instead of `extraArgs`, set `config._module.args`; instead of `check = false`, set `config._module.check = false`. The `extraArgs` attribute on the resulting configuration has been removed as well.
 
 - Rustical migrates from `settings.http.host` and `settings.http.port` to `settings.http.bind` to support UNIX domain sockets as well as TCP sockets in one setting.
diff --git a/nixos/modules/services/hardware/pid-fan-controller.nix b/nixos/modules/services/hardware/pid-fan-controller.nix
index 725cc96330c0..2f87fa91e107 100644
--- a/nixos/modules/services/hardware/pid-fan-controller.nix
+++ b/nixos/modules/services/hardware/pid-fan-controller.nix
@@ -30,26 +30,10 @@ in
       oldConfig = cfg.settings ? heatSources;
       configFile = settingsFormat.generate "pid-fan-settings.json" (
         if oldConfig then
-          {
-            interval = cfg.settings.interval or 500;
-            heat_srcs = map (heatSrc: {
-              name = heatSrc.name or "";
-              wildcard_path = heatSrc.wildcardPath;
-              PID_params = {
-                set_point = heatSrc.pidParams.setPoint;
-                P = heatSrc.pidParams.P;
-                I = heatSrc.pidParams.I;
-                D = heatSrc.pidParams.D;
-              };
-            }) cfg.settings.heatSources;
-            fans = map (fan: {
-              wildcard_path = fan.wildcardPath;
-              min_pwm = fan.minPwm;
-              max_pwm = fan.maxPwm;
-              cutoff = fan.cutoff or false;
-              heat_pressure_srcs = fan.heatPressureSrcs;
-            }) cfg.settings.fans;
-          }
+          throw ''
+            `pid-fan-controller` is no longer deeply configured.
+            Please switch to using underscore case as shown in the upstream documentation.
+          ''
         else
           cfg.settings
       );
@@ -58,18 +42,6 @@ in
       systemd.packages = [ cfg.package ];
       systemd.services.pid-fan-controller.environment.PID_FAN_CONFIG = toString configFile;
       systemd.services.pid-fan-controller.wantedBy = [ "multi-user.target" ];
-      systemd.services.pid-fan-controller-sleep.wantedBy = [ "sleep.target" ];
-
-      warnings =
-        if oldConfig then
-          [
-            ''
-              The configuration of `pid-fan-controller` is no longer deeply configured and the rewriting will be removed in 26.11!
-              Please switch to using underscore case as shown in the upstream documentation.
-            ''
-          ]
-        else
-          [ ];
     };
   meta.maintainers = with lib.maintainers; [ zimward ];
 }
