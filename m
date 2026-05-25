From: "Dmitry Voronin" <hi@voronind.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] logind: re-enable service restarts when xserver is not present
Date: Mon, 25 May 2026 12:20:18 +0000
Message-ID: <523984.patch.d1709bb6d75a@nixpkgs.nixlore.dev>
In-Reply-To: <523984@nixpkgs.nixlore.dev>
References: <523984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523984/commits/d1709bb6d75a3bb233b6d5caa1df8c81e05e0594
X-GitHub-Login: voronind-com
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/systemd/logind.nix | 60 ++++++++++----------
 1 file changed, 31 insertions(+), 29 deletions(-)

diff --git a/nixos/modules/system/boot/systemd/logind.nix b/nixos/modules/system/boot/systemd/logind.nix
index f81baae8813e..0df9ebcd1a87 100644
--- a/nixos/modules/system/boot/systemd/logind.nix
+++ b/nixos/modules/system/boot/systemd/logind.nix
@@ -44,38 +44,40 @@
     };
   };
 
-  config = lib.mkIf config.services.logind.enable {
-    systemd.additionalUpstreamSystemUnits = [
-      "systemd-logind.service"
-      "systemd-user-sessions.service"
-    ]
-    ++ lib.optionals config.systemd.package.withImportd [
-      "dbus-org.freedesktop.import1.service"
-    ]
-    ++ lib.optionals config.systemd.package.withMachined [
-      "dbus-org.freedesktop.machine1.service"
-    ]
-    ++ [
-      "dbus-org.freedesktop.login1.service"
-      "user@.service"
-      "user-runtime-dir@.service"
-    ];
+  config = lib.mkIf config.services.logind.enable (
+    lib.mkMerge [
+      {
+        systemd.additionalUpstreamSystemUnits = [
+          "systemd-logind.service"
+          "systemd-user-sessions.service"
+        ]
+        ++ lib.optionals config.systemd.package.withImportd [ "dbus-org.freedesktop.import1.service" ]
+        ++ lib.optionals config.systemd.package.withMachined [ "dbus-org.freedesktop.machine1.service" ]
+        ++ [
+          "dbus-org.freedesktop.login1.service"
+          "user@.service"
+          "user-runtime-dir@.service"
+        ];
 
-    environment.etc."systemd/logind.conf".text =
-      utils.systemdUtils.lib.settingsToSections config.services.logind.settings;
+        environment.etc."systemd/logind.conf".text =
+          utils.systemdUtils.lib.settingsToSections config.services.logind.settings;
 
-    # Restarting systemd-logind breaks X11
-    # - upstream commit: https://cgit.freedesktop.org/xorg/xserver/commit/?id=dc48bd653c7e101
-    # - systemd announcement: https://github.com/systemd/systemd/blob/22043e4317ecd2bc7834b48a6d364de76bb26d91/NEWS#L103-L112
-    # - this might be addressed in the future by xorg
-    #systemd.services.systemd-logind.restartTriggers = [ config.environment.etc."systemd/logind.conf".source ];
-    systemd.services.systemd-logind.restartIfChanged = false;
-    systemd.services.systemd-logind.stopIfChanged = false;
+        # The user-runtime-dir@ service is managed by systemd-logind we should not touch it or else we break the users' sessions.
+        systemd.services."user-runtime-dir@".stopIfChanged = false;
+        systemd.services."user-runtime-dir@".restartIfChanged = false;
+      }
 
-    # The user-runtime-dir@ service is managed by systemd-logind we should not touch it or else we break the users' sessions.
-    systemd.services."user-runtime-dir@".stopIfChanged = false;
-    systemd.services."user-runtime-dir@".restartIfChanged = false;
-  };
+      (lib.mkIf config.config.services.xserver.enable {
+        # Restarting systemd-logind breaks X11
+        # - upstream commit: https://cgit.freedesktop.org/xorg/xserver/commit/?id=dc48bd653c7e101
+        # - systemd announcement: https://github.com/systemd/systemd/blob/22043e4317ecd2bc7834b48a6d364de76bb26d91/NEWS#L103-L112
+        # - this might be addressed in the future by xorg
+        #systemd.services.systemd-logind.restartTriggers = [ config.environment.etc."systemd/logind.conf".source ];
+        systemd.services.systemd-logind.restartIfChanged = false;
+        systemd.services.systemd-logind.stopIfChanged = false;
+      })
+    ]
+  );
 
   imports =
     let
