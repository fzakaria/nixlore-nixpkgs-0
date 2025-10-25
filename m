From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/journald: deprecate extraConfig
Date: Sat, 25 Oct 2025 10:01:09 +0000
Message-ID: <455499.patch.93111d719625@nixpkgs.nixlore.dev>
In-Reply-To: <455499@nixpkgs.nixlore.dev>
References: <455499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455499/commits/93111d719625b8ec40c5fe5b6fbb8aff9d8814c1
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/systemd/journald.nix |  5 ++++-
 nixos/modules/testing/test-instrumentation.nix | 10 +++++-----
 nixos/tests/systemd.nix                        |  2 +-
 3 files changed, 10 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/system/boot/systemd/journald.nix b/nixos/modules/system/boot/systemd/journald.nix
index 9ff6db479db9..376330820e0f 100644
--- a/nixos/modules/system/boot/systemd/journald.nix
+++ b/nixos/modules/system/boot/systemd/journald.nix
@@ -86,13 +86,16 @@ in
       type = lib.types.lines;
       example = "Storage=volatile";
       description = ''
-        Extra config options for systemd-journald. See {manpage}`journald.conf(5)`
+        (Deprecated) Extra config options for systemd-journald. See {manpage}`journald.conf(5)`
         for available options.
       '';
     };
   };
 
   config = {
+    warnings = lib.optional (cfg.extraConfig != "") ''
+      `services.journald.extraConfig` is deprecated and will be removed in NixOS 26.05. Consider migrating to `services.journald.settings.Journal` instead.
+    '';
     systemd.additionalUpstreamSystemUnits = [
       "systemd-journald.socket"
       "systemd-journald@.socket"
diff --git a/nixos/modules/testing/test-instrumentation.nix b/nixos/modules/testing/test-instrumentation.nix
index 8461a7472d2b..3a462b7a8194 100644
--- a/nixos/modules/testing/test-instrumentation.nix
+++ b/nixos/modules/testing/test-instrumentation.nix
@@ -217,11 +217,11 @@ in
     environment.systemPackages = [ pkgs.xorg.xwininfo ];
 
     # Log everything to the serial console.
-    services.journald.extraConfig = ''
-      ForwardToConsole=yes
-      TTYPath=/dev/${qemu-common.qemuSerialDevice}
-      MaxLevelConsole=debug
-    '';
+    services.journald.settings.Journal = {
+      ForwardToConsole = true;
+      TTYPath = "/dev/${qemu-common.qemuSerialDevice}";
+      MaxLevelConsole = "debug";
+    };
 
     systemd.settings.Manager = managerSettings;
     systemd.user.extraConfig = ''
diff --git a/nixos/tests/systemd.nix b/nixos/tests/systemd.nix
index f0bbdef76c61..4a344eaf91f4 100644
--- a/nixos/tests/systemd.nix
+++ b/nixos/tests/systemd.nix
@@ -35,7 +35,7 @@
         KExecWatchdogSec = "5min";
       };
       systemd.user.extraConfig = "DefaultEnvironment=\"XXX_USER=bar\"";
-      services.journald.extraConfig = "Storage=volatile";
+      services.journald.settings.Journal.Storage = "volatile";
       test-support.displayManager.auto.user = "alice";
 
       systemd.shutdown.test = pkgs.writeScript "test.shutdown" ''
