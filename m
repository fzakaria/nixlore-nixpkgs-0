From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] nixos/{sane,scanservjs}: get rid of SANE environment variable nonsense
Date: Tue, 03 Nov 2026 15:15:45 +0000
Message-ID: <582714.patch.290c529d6514@nixpkgs.nixlore.dev>
In-Reply-To: <582714@nixpkgs.nixlore.dev>
References: <582714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582714/commits/290c529d6514178e3e23cea880922fbbae70fa71
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/sane.nix      | 20 ++-----------------
 .../modules/services/hardware/scanservjs.nix  |  6 +-----
 pkgs/applications/graphics/sane/config.nix    |  8 +-------
 3 files changed, 4 insertions(+), 30 deletions(-)

diff --git a/nixos/modules/services/hardware/sane.nix b/nixos/modules/services/hardware/sane.nix
index 0b89cf2bc98a..a22f9e801929 100644
--- a/nixos/modules/services/hardware/sane.nix
+++ b/nixos/modules/services/hardware/sane.nix
@@ -29,11 +29,6 @@ let
     '';
   };
 
-  env = {
-    SANE_CONFIG_DIR = "/etc/sane-config";
-    LD_LIBRARY_PATH = [ "/etc/sane-libs" ];
-  };
-
   backends = [
     pkg
     netConf
@@ -96,16 +91,10 @@ in
       example = [ "v4l" ];
       description = ''
         Names of backends which are enabled by default but should be disabled.
-        See `$SANE_CONFIG_DIR/dll.conf` for the list of possible names.
+        See `/etc/sane.d/dll.conf` for the list of possible names.
       '';
     };
 
-    hardware.sane.configDir = lib.mkOption {
-      type = lib.types.str;
-      internal = true;
-      description = "The value of SANE_CONFIG_DIR.";
-    };
-
     hardware.sane.netConf = lib.mkOption {
       type = lib.types.lines;
       default = "";
@@ -171,12 +160,8 @@ in
 
   config = lib.mkMerge [
     (lib.mkIf enabled {
-      hardware.sane.configDir = lib.mkDefault "${saneConfig}/etc/sane.d";
-
       environment.systemPackages = backends;
-      environment.sessionVariables = env;
-      environment.etc."sane-config".source = config.hardware.sane.configDir;
-      environment.etc."sane-libs".source = "${saneConfig}/lib/sane";
+      environment.etc."sane.d".source = "${saneConfig}/etc/sane.d";
       services.udev.packages = backends;
       # sane sets up udev rules that tag scanners with `uaccess`. This way, physically logged in users
       # can access them without belonging to the `scanner` group. However, the `scanner` user used by saned
@@ -198,7 +183,6 @@ in
 
       systemd.services."saned@" = {
         description = "Scanner Service";
-        environment = lib.mapAttrs (name: val: toString val) env;
         serviceConfig = {
           User = "scanner";
           Group = "scanner";
diff --git a/nixos/modules/services/hardware/scanservjs.nix b/nixos/modules/services/hardware/scanservjs.nix
index c923ddb5a7b5..6d5679e7bd73 100644
--- a/nixos/modules/services/hardware/scanservjs.nix
+++ b/nixos/modules/services/hardware/scanservjs.nix
@@ -143,11 +143,7 @@ in
         imagemagick
         tesseract
       ];
-      environment = {
-        NIX_SCANSERVJS_CONFIG_PATH = configFile;
-        SANE_CONFIG_DIR = "/etc/sane-config";
-        LD_LIBRARY_PATH = "/etc/sane-libs";
-      };
+      environment.NIX_SCANSERVJS_CONFIG_PATH = configFile;
       serviceConfig = {
         ExecStart = lib.getExe package;
         Restart = "always";
diff --git a/pkgs/applications/graphics/sane/config.nix b/pkgs/applications/graphics/sane/config.nix
index 1d85bd850efb..fce7b57f8330 100644
--- a/pkgs/applications/graphics/sane/config.nix
+++ b/pkgs/applications/graphics/sane/config.nix
@@ -7,12 +7,6 @@
 
 let
   installSanePath = path: ''
-    if [ -e "${path}/lib/sane" ]; then
-      find "${path}/lib/sane" -maxdepth 1 -not -type d | while read backend; do
-        symlink "$backend" "$out/lib/sane/$(basename "$backend")"
-      done
-    fi
-
     if [ -e "${path}/etc/sane.d" ]; then
       find "${path}/etc/sane.d" -maxdepth 1 -not -type d | while read conf; do
         name="$(basename $conf)"
@@ -48,7 +42,7 @@ stdenv.mkDerivation {
       ln -sfn "$target" "$linkname"
     }
 
-    mkdir -p $out/etc/sane.d $out/etc/sane.d/dll.d $out/lib/sane
+    mkdir -p $out/etc/sane.d $out/etc/sane.d/dll.d
   ''
   + (lib.concatMapStrings installSanePath paths)
   + (lib.concatMapStrings disableBackend disabledDefaultBackends);
