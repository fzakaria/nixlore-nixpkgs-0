From: "Samuel Holland" <samuel@sholland.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] extlinux-conf-builder: Allow customizing the configuration file path
Date: Sun, 01 Feb 2026 17:12:57 +0000
Message-ID: <485973.patch.7d254d6e5341@nixpkgs.nixlore.dev>
In-Reply-To: <485973@nixpkgs.nixlore.dev>
References: <485973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485973/commits/7d254d6e5341fc21b05e0ca81038bf875ba9368a
X-GitHub-Login: smaeul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some bootloaders support an extlinux-compatible configuration file, but
look for it at a different path than `extlinux/extlinux.conf`. For
example, OpenPOWER petitboot requires a file named `syslinux.cfg`[1].

[1]: https://github.com/open-power/petitboot/blob/v1.15/discover/syslinux-parser.c#L39
---
 .../generic-extlinux-compatible/default.nix   | 10 +++++-
 .../extlinux-conf-builder.sh                  | 33 +++++++++++--------
 2 files changed, 28 insertions(+), 15 deletions(-)

diff --git a/nixos/modules/system/boot/loader/generic-extlinux-compatible/default.nix b/nixos/modules/system/boot/loader/generic-extlinux-compatible/default.nix
index 41c4ba88996e..9d550704121c 100644
--- a/nixos/modules/system/boot/loader/generic-extlinux-compatible/default.nix
+++ b/nixos/modules/system/boot/loader/generic-extlinux-compatible/default.nix
@@ -53,6 +53,14 @@ in
         '';
       };
 
+      configurationFile = mkOption {
+        default = "extlinux/extlinux.conf";
+        type = types.str;
+        description = ''
+          Path to the configuration file relative to each boot directory.
+        '';
+      };
+
       configurationLimit = mkOption {
         default = 20;
         example = 10;
@@ -105,7 +113,7 @@ in
   config =
     let
       builderArgs =
-        "-g ${toString cfg.configurationLimit} -t ${timeoutStr}"
+        "-f ${cfg.configurationFile} -g ${toString cfg.configurationLimit} -t ${timeoutStr}"
         + lib.optionalString (dtCfg.name != null) " -n ${dtCfg.name}"
         + lib.optionalString (!cfg.useGenerationDeviceTree) " -r";
       installBootLoader = pkgs.writeScript "install-extlinux-conf.sh" (
diff --git a/nixos/modules/system/boot/loader/generic-extlinux-compatible/extlinux-conf-builder.sh b/nixos/modules/system/boot/loader/generic-extlinux-compatible/extlinux-conf-builder.sh
index 2d761a9466a5..0c8c8d0e3030 100644
--- a/nixos/modules/system/boot/loader/generic-extlinux-compatible/extlinux-conf-builder.sh
+++ b/nixos/modules/system/boot/loader/generic-extlinux-compatible/extlinux-conf-builder.sh
@@ -9,13 +9,14 @@ usage() {
     exit 1
 }
 
-timeout=                # Timeout in centiseconds
-menu=1                  # Enable menu by default
-default=                # Default configuration
-target=/boot            # Target directory
-numGenerations=0        # Number of other generations to include in the menu
-
-while getopts "t:c:d:g:n:r" opt; do
+timeout=                        # Timeout in centiseconds
+menu=1                          # Enable menu by default
+default=                        # Default configuration
+target=/boot                    # Target directory
+numGenerations=0                # Number of other generations to include in the menu
+confFile=extlinux/extlinux.conf # Configuration file relative to target directory
+
+while getopts "t:c:d:f:g:n:r" opt; do
     case "$opt" in
         t) # U-Boot interprets '0' as infinite
             if [ "$OPTARG" -lt 0 ]; then
@@ -33,6 +34,7 @@ while getopts "t:c:d:g:n:r" opt; do
             ;;
         c) default="$OPTARG" ;;
         d) target="$OPTARG" ;;
+        f) confFile="$OPTARG" ;;
         g) numGenerations="$OPTARG" ;;
         n) dtbName="$OPTARG" ;;
         r) noDeviceTree=1 ;;
@@ -42,8 +44,11 @@ done
 
 [ "$timeout" = "" -o "$default" = "" ] && usage
 
+confDir=$(dirname "$confFile")
+relNixOSDir=$(realpath -m --relative-to="$confDir" nixos)
+
 mkdir -p $target/nixos
-mkdir -p $target/extlinux
+mkdir -p $target/$confDir
 
 # Convert a path to a file in the Nix store such as
 # /nix/store/<hash>-<name>/file to <hash>-<name>-<file>.
@@ -100,8 +105,8 @@ addEntry() {
     else
         echo "  MENU LABEL NixOS - Configuration $tag ($timestamp - $nixosLabel)"
     fi
-    echo "  LINUX ../nixos/$(basename $kernel)"
-    echo "  INITRD ../nixos/$(basename $initrd)"
+    echo "  LINUX ${relNixOSDir}/$(basename $kernel)"
+    echo "  INITRD ${relNixOSDir}/$(basename $initrd)"
     echo "  APPEND init=$path/init $extraParams"
 
     if [ -n "$noDeviceTree" ]; then
@@ -111,9 +116,9 @@ addEntry() {
     if [ -d "$dtbDir" ]; then
         # if a dtbName was specified explicitly, use that, else use FDTDIR
         if [ -n "$dtbName" ]; then
-            echo "  FDT ../nixos/$(basename $dtbs)/${dtbName}"
+            echo "  FDT ${relNixOSDir}/$(basename $dtbs)/${dtbName}"
         else
-            echo "  FDTDIR ../nixos/$(basename $dtbs)"
+            echo "  FDTDIR ${relNixOSDir}/$(basename $dtbs)"
         fi
     else
         if [ -n "$dtbName" ]; then
@@ -123,7 +128,7 @@ addEntry() {
     fi
 }
 
-tmpFile="$target/extlinux/extlinux.conf.tmp.$$"
+tmpFile="$target/$confFile.tmp.$$"
 
 trap "rm -f $tmpFile" EXIT
 
@@ -160,7 +165,7 @@ if [ "$numGenerations" -gt 0 ]; then
     done >> $tmpFile
 fi
 
-mv -f $tmpFile $target/extlinux/extlinux.conf
+mv -f $tmpFile $target/$confFile
 
 # Remove obsolete files from $target/nixos.
 for fn in $target/nixos/*; do
