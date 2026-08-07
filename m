From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/getty: writeDash -> writeShellApplication for autologinOnce
Date: Fri, 07 Aug 2026 10:16:47 +0000
Message-ID: <550137.patch.c9678586835d@nixpkgs.nixlore.dev>
In-Reply-To: <550137@nixpkgs.nixlore.dev>
References: <550137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550137/commits/c9678586835dad07d94f67b5052b962c7d223a3c
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/ttys/getty.nix | 28 ++++++++++++++-------------
 1 file changed, 15 insertions(+), 13 deletions(-)

diff --git a/nixos/modules/services/ttys/getty.nix b/nixos/modules/services/ttys/getty.nix
index ba74041418ee..226391d6731f 100644
--- a/nixos/modules/services/ttys/getty.nix
+++ b/nixos/modules/services/ttys/getty.nix
@@ -28,14 +28,19 @@ let
 
   gettyCmd = args: "${lib.getExe' pkgs.util-linux "agetty"} ${escapeShellArgs baseArgs} ${args}";
 
-  autologinOnceScript = otherArgs: ''
-    autologged="/run/agetty.autologged"
-    if test "$TTY" = tty1 && ! test -f "$autologged"; then
-      touch "$autologged"
-      exec ${gettyCmd "${otherArgs} --autologin ${cfg.autologinUser}"}
-    fi
-    exec ${gettyCmd otherArgs}
-  '';
+  autologinOnceScript =
+    otherArgs:
+    pkgs.writeShellApplication {
+      name = "autologin-once";
+      text = ''
+        autologged="/run/agetty.autologged"
+        if test "$TTY" = tty1 && ! test -f "$autologged"; then
+          touch "$autologged"
+          exec ${gettyCmd "${otherArgs} --autologin ${cfg.autologinUser}"}
+        fi
+        exec ${gettyCmd otherArgs}
+      '';
+    };
 
 in
 
@@ -177,13 +182,10 @@ in
         # override upstream default with an empty ExecStart
         ""
         (
-          let
-            args = "--noclear --keep-baud $TTY 115200,38400,9600 $TERM";
-          in
           if cfg.autologinOnce then
-            (pkgs.writers.writeDash "getty" (autologinOnceScript args))
+            lib.getExe (autologinOnceScript ''--noclear --keep-baud "$TTY" 115200,38400,9600 "$TERM"'')
           else
-            gettyCmd args
+            gettyCmd "--noclear --keep-baud %I 115200,38400,9600 $TERM"
         )
       ];
       environment.TTY = "%I";
