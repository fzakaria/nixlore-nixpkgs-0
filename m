From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncoid: catch up missed timer runs (Persistent=true)
Date: Mon, 31 Aug 2026 23:55:48 +0000
Message-ID: <558600.c5486458093@nixpkgs.nixlore.dev>
In-Reply-To: <558600@nixpkgs.nixlore.dev>
References: <558600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558600#issuecomment-5486458093
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, we need to keep the possibility to disable the timer with `cfg.interval = []`, eg.:

```diff
diff --git a/nixos/modules/services/backup/syncoid.nix b/nixos/modules/services/backup/syncoid.nix
index d4f37ac129..da5a21b37f 100644
--- a/nixos/modules/services/backup/syncoid.nix
+++ b/nixos/modules/services/backup/syncoid.nix
@@ -473,17 +473,21 @@
       )
     ) cfg.commands;
 
-    systemd.timers = lib.mapAttrs' (
+    systemd.timers = lib.concatMapAttrs (
       name: c:
-      lib.nameValuePair "syncoid-${escapeUnitName name}" {
-        wantedBy = [ "timers.target" ];
-        timerConfig = {
-          OnCalendar = cfg.interval;
-          # Backup timers should catch up on missed windows (e.g. the
-          # machine was powered off), like restic and btrbk do.
-          Persistent = true;
-        };
-      }
+      lib.optionalAttrs
+        (config.systemd.services."syncoid-${escapeUnitName name}".enable && cfg.interval != [ ])
+        {
+          "syncoid-${escapeUnitName name}" = {
+            wantedBy = [ "timers.target" ];
+            timerConfig = {
+              OnCalendar = cfg.interval;
+              # Backup timers should catch up on missed windows (e.g. the
+              # machine was powered off), like restic and btrbk do.
+              Persistent = true;
+            };
+          };
+        }
     ) cfg.commands;
   };
```
