From: "Oleksandr Usov" <a.s.usov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/hddtemp: fix strict shell checks
Date: Mon, 31 Aug 2026 22:03:45 +0000
Message-ID: <558593.patch.92e6aacf3061@nixpkgs.nixlore.dev>
In-Reply-To: <558593@nixpkgs.nixlore.dev>
References: <558593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558593/commits/92e6aacf3061366726b5c024604b351115bb9625
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9682bf1836aa8810748520cc47152ef47285dd63)
---
 nixos/modules/hardware/sensor/hddtemp.nix | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/hardware/sensor/hddtemp.nix b/nixos/modules/hardware/sensor/hddtemp.nix
index 2d7ef17f7ae9..803e3570bc02 100644
--- a/nixos/modules/hardware/sensor/hddtemp.nix
+++ b/nixos/modules/hardware/sensor/hddtemp.nix
@@ -14,11 +14,11 @@ let
 
     file=/var/lib/hddtemp/hddtemp.db
 
-    raw_drives=""
-    ${lib.concatStringsSep "\n" (map (drives: "raw_drives+=\"${drives} \"") cfg.drives)}
-    drives=""
-    for i in $raw_drives; do
-      drives+=" $(realpath $i)"
+    declare -a raw_drives
+    raw_drives=( ${lib.escapeShellArgs cfg.drives} )
+    declare -a drives
+    for i in "''${raw_drives[@]}"; do
+      drives+=( "$(realpath "$i")" )
     done
 
     cp ${pkgs.hddtemp}/share/hddtemp/hddtemp.db $file
@@ -28,12 +28,15 @@ let
       --daemon \
       --unit=${cfg.unit} \
       --file=$file \
-      $drives
+      "''${drives[@]}"
   '';
 
 in
 {
-  meta.maintainers = with lib.maintainers; [ peterhoeg ];
+  meta.maintainers = with lib.maintainers; [
+    peterhoeg
+    usovalx
+  ];
 
   ###### interface
 
@@ -82,6 +85,7 @@ in
       description = "HDD/SSD temperature";
       documentation = [ "man:hddtemp(8)" ];
       wantedBy = [ "multi-user.target" ];
+      enableStrictShellChecks = true;
       inherit script;
       serviceConfig = {
         Type = "forking";
