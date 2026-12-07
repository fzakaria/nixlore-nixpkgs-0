From: "vinylen" <victor@viclab.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tuned: restart services when their configuration changes
Date: Mon, 07 Dec 2026 11:40:18 +0000
Message-ID: <598727.patch.9f4dfd800965@nixpkgs.nixlore.dev>
In-Reply-To: <598727@nixpkgs.nixlore.dev>
References: <598727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598727/commits/9f4dfd8009659317f59ecc9fdc536f94b4aee234
X-GitHub-Login: vinylen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tuned and tuned-ppd read their configuration only at start. The unit files
come from the package, so a switch did not restart them when only the
generated files in /etc/tuned changed.
---
 nixos/modules/services/hardware/tuned.nix | 11 ++++++++
 nixos/tests/tuned.nix                     | 33 +++++++++++++++++++++++
 2 files changed, 44 insertions(+)

diff --git a/nixos/modules/services/hardware/tuned.nix b/nixos/modules/services/hardware/tuned.nix
index f399dc55c306..66c9e6e7d467 100644
--- a/nixos/modules/services/hardware/tuned.nix
+++ b/nixos/modules/services/hardware/tuned.nix
@@ -14,6 +14,15 @@ let
   recommendFormat = pkgs.formats.ini { };
   settingsFormat = pkgs.formats.iniWithGlobalSection { };
 
+  # Both daemons read their configuration only at start.
+  # Restart them on switch when a generated file changes.
+  etcSource = name: config.environment.etc.${name}.source;
+  tunedConfigFiles = [
+    "tuned/tuned-main.conf"
+  ]
+  ++ lib.optional (cfg.settings.recommend_command && cfg.recommend != { }) "tuned/recommend.conf"
+  ++ lib.mapAttrsToList (name: _: "tuned/profiles/${name}/tuned.conf") cfg.profiles;
+
   ppdSettingsSubmodule = {
     freeformType = ppdSettingsFormat.type;
 
@@ -270,10 +279,12 @@ in
       services = {
         tuned = {
           wantedBy = [ "multi-user.target" ];
+          restartTriggers = map etcSource tunedConfigFiles;
         };
 
         tuned-ppd = lib.mkIf cfg.ppdSupport {
           wantedBy = [ "graphical.target" ];
+          restartTriggers = [ (etcSource "tuned/ppd.conf") ];
         };
       };
 
diff --git a/nixos/tests/tuned.nix b/nixos/tests/tuned.nix
index ad5aacbe0fb3..860b4d7c993f 100644
--- a/nixos/tests/tuned.nix
+++ b/nixos/tests/tuned.nix
@@ -22,6 +22,18 @@
         };
       };
     };
+
+    specialisation.changed-config.configuration = {
+      services.tuned = {
+        settings.dynamic_tuning = true;
+        # Setting `profiles` replaces the whole default mapping
+        ppdSettings.profiles = {
+          power-saver = "laptop-battery-powersave";
+          balanced = "balanced";
+          performance = "throughput-performance";
+        };
+      };
+    };
   };
 
   enableOCR = true;
@@ -35,6 +47,27 @@
     with subtest("Get service status"):
       machine.succeed("systemctl status tuned.service")
 
+    with subtest("Switch restarts services when their configuration changes"):
+      def invocation(unit):
+        return machine.succeed(f"systemctl show -P InvocationID {unit}").strip()
+
+      tuned_before = invocation("tuned.service")
+      ppd_before = invocation("tuned-ppd.service")
+
+      machine.succeed("/run/booted-system/specialisation/changed-config/bin/switch-to-configuration test >&2")
+      machine.wait_for_unit("tuned.service")
+      machine.wait_for_unit("tuned-ppd.service")
+
+      machine.succeed("grep -qx 'dynamic_tuning=true' /etc/tuned/tuned-main.conf")
+      machine.succeed("grep -qx 'power-saver=laptop-battery-powersave' /etc/tuned/ppd.conf")
+
+      tuned_restarted = invocation("tuned.service") != tuned_before
+      ppd_restarted = invocation("tuned-ppd.service") != ppd_before
+      print(f"tuned.service restarted: {tuned_restarted}")
+      print(f"tuned-ppd.service restarted: {ppd_restarted}")
+      assert tuned_restarted, "tuned.service was not restarted"
+      assert ppd_restarted, "tuned-ppd.service was not restarted"
+
     # NOTE(@getchoo): `pkgs.tuned` provides its own `tuned.conf` for tmpfiles.d
     # A naming conflict with it and a `systemd.tmpfiles.settings` entry appeared in the initial PR for this module
     # This breaks the GUI in some cases, and it was annoying to figure out. Make sure it doesn't happen again!
