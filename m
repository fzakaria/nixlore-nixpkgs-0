From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/getty: remove dash from closure if autologinOnce is disabled
Date: Fri, 07 Aug 2026 10:16:46 +0000
Message-ID: <550137.patch.200f33a7332b@nixpkgs.nixlore.dev>
In-Reply-To: <550137@nixpkgs.nixlore.dev>
References: <550137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550137/commits/200f33a7332b8897c5a107606bd99259c93cdbba
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

autologinOnce sets up a lock file in /run to prevent later automatic logins.
This needs some extra logic to check wether the lock exists already,
and then logging in a user. This extra check is implemented in `dash` and
skipped entirely if autologinOnce is disabled, yet dash was still used.

Instead, if autologinOnce is disabled, getty should just start immediately
from ExecStart, without additional script interpreters on the way.
---
 nixos/modules/services/ttys/getty.nix | 27 ++++++++++++++++-----------
 1 file changed, 16 insertions(+), 11 deletions(-)

diff --git a/nixos/modules/services/ttys/getty.nix b/nixos/modules/services/ttys/getty.nix
index 693716e738d7..ba74041418ee 100644
--- a/nixos/modules/services/ttys/getty.nix
+++ b/nixos/modules/services/ttys/getty.nix
@@ -28,16 +28,13 @@ let
 
   gettyCmd = args: "${lib.getExe' pkgs.util-linux "agetty"} ${escapeShellArgs baseArgs} ${args}";
 
-  autologinScript = ''
-    otherArgs="--noclear --keep-baud $TTY 115200,38400,9600 $TERM";
-    ${lib.optionalString cfg.autologinOnce ''
-      autologged="/run/agetty.autologged"
-      if test "$TTY" = tty1 && ! test -f "$autologged"; then
-        touch "$autologged"
-        exec ${gettyCmd "$otherArgs --autologin ${cfg.autologinUser}"}
-      fi
-    ''}
-    exec ${gettyCmd "$otherArgs"}
+  autologinOnceScript = otherArgs: ''
+    autologged="/run/agetty.autologged"
+    if test "$TTY" = tty1 && ! test -f "$autologged"; then
+      touch "$autologged"
+      exec ${gettyCmd "${otherArgs} --autologin ${cfg.autologinUser}"}
+    fi
+    exec ${gettyCmd otherArgs}
   '';
 
 in
@@ -179,7 +176,15 @@ in
       serviceConfig.ExecStart = [
         # override upstream default with an empty ExecStart
         ""
-        (pkgs.writers.writeDash "getty" autologinScript)
+        (
+          let
+            args = "--noclear --keep-baud $TTY 115200,38400,9600 $TERM";
+          in
+          if cfg.autologinOnce then
+            (pkgs.writers.writeDash "getty" (autologinOnceScript args))
+          else
+            gettyCmd args
+        )
       ];
       environment.TTY = "%I";
       restartIfChanged = false;
