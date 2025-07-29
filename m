From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/systemd: Reuse intentional settings, not the entire Manager section
Date: Tue, 29 Jul 2025 06:29:10 +0000
Message-ID: <429278.patch.fa11c3e9d0bc@nixpkgs.nixlore.dev>
In-Reply-To: <429278@nixpkgs.nixlore.dev>
References: <429278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429278/commits/fa11c3e9d0bca9bc547888553e393aca1910c463
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/testing/test-instrumentation.nix | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/testing/test-instrumentation.nix b/nixos/modules/testing/test-instrumentation.nix
index 89d3b9d5277c..5afdcc868a3f 100644
--- a/nixos/modules/testing/test-instrumentation.nix
+++ b/nixos/modules/testing/test-instrumentation.nix
@@ -72,6 +72,14 @@ let
     serviceConfig.KillSignal = "SIGHUP";
   };
 
+  managerSettings = {
+    # Don't clobber the console with duplicate systemd messages.
+    ShowStatus = false;
+    # Allow very slow start
+    DefaultTimeoutStartSec = 300;
+    DefaultDeviceTimeoutSec = 300;
+  };
+
 in
 
 {
@@ -115,7 +123,7 @@ in
           MaxLevelConsole=debug
         '';
 
-        settings.Manager = config.systemd.settings.Manager;
+        settings.Manager = managerSettings;
       }
 
       (lib.mkIf cfg.initrdBackdoor {
@@ -210,13 +218,7 @@ in
       MaxLevelConsole=debug
     '';
 
-    systemd.settings.Manager = {
-      # Don't clobber the console with duplicate systemd messages.
-      ShowStatus = false;
-      # Allow very slow start
-      DefaultTimeoutStartSec = 300;
-      DefaultDeviceTimeoutSec = 300;
-    };
+    systemd.settings.Manager = managerSettings;
     systemd.user.extraConfig = ''
       # Allow very slow start
       DefaultTimeoutStartSec=300
