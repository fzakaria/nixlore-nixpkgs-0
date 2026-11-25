From: "Oleksandr Usov" <a.s.usov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hddtemp: allow to use shell wildcards & eval when building a list of drives to monitor
Date: Wed, 25 Nov 2026 16:41:40 +0000
Message-ID: <593155.patch.309d72be0e44@nixpkgs.nixlore.dev>
In-Reply-To: <593155@nixpkgs.nixlore.dev>
References: <593155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593155/commits/309d72be0e4498e8e013316ce65ce204f2338471
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7babf5f6197ff5d2c5561d691cfd4c1c6ea99a81)
---
 nixos/modules/hardware/sensor/hddtemp.nix         | 11 ++++++++---
 nixos/modules/services/hardware/hddfancontrol.nix |  2 +-
 nixos/tests/hddtemp.nix                           |  2 +-
 3 files changed, 10 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/hardware/sensor/hddtemp.nix b/nixos/modules/hardware/sensor/hddtemp.nix
index 803e3570bc02..f90d4012e7fe 100644
--- a/nixos/modules/hardware/sensor/hddtemp.nix
+++ b/nixos/modules/hardware/sensor/hddtemp.nix
@@ -14,8 +14,9 @@ let
 
     file=/var/lib/hddtemp/hddtemp.db
 
-    declare -a raw_drives
-    raw_drives=( ${lib.escapeShellArgs cfg.drives} )
+    # Intentionally unquoted to allow shell expansion and evaluation.
+    # shellcheck disable=SC2207
+    raw_drives=( ${lib.concatStringsSep " " cfg.drives} )
     declare -a drives
     for i in "''${raw_drives[@]}"; do
       drives+=( "$(realpath "$i")" )
@@ -51,7 +52,11 @@ in
       };
 
       drives = mkOption {
-        description = "List of drives to monitor. If you pass /dev/disk/by-path/* entries the symlinks will be resolved as hddtemp doesn't like names with colons.";
+        description = ''
+          List of drives or shell expressions that expand to drives to monitor.
+          Expressions are evaluated when the service starts, so shell wildcards
+          and command substitutions can be used.
+        '';
         type = types.listOf types.str;
       };
 
diff --git a/nixos/modules/services/hardware/hddfancontrol.nix b/nixos/modules/services/hardware/hddfancontrol.nix
index 567d6295ed1c..91fb6817a7d4 100644
--- a/nixos/modules/services/hardware/hddfancontrol.nix
+++ b/nixos/modules/services/hardware/hddfancontrol.nix
@@ -62,7 +62,7 @@ in
                   '';
                   example = [
                     "/dev/sda"
-                    "`find /dev/disk/by-id -name \"scsi*\" -and -not -name \"*-part*\" -printf \"%p \"`"
+                    "$(find /dev/disk/by-id -name \"scsi*\" -and -not -name \"*-part*\" -printf \"%p \")"
                   ];
                 };
 
diff --git a/nixos/tests/hddtemp.nix b/nixos/tests/hddtemp.nix
index dad1ca522621..a6808ba438bb 100644
--- a/nixos/tests/hddtemp.nix
+++ b/nixos/tests/hddtemp.nix
@@ -16,7 +16,7 @@
       hardware.sensor.hddtemp = {
         enable = true;
         drives = [
-          "/dev/sda"
+          ''$(find /dev -maxdepth 1 -name "sd*" -printf "%p ")''
         ];
         extraArgs = [ "--listen=127.0.0.1" ];
         dbEntries = [
