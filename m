From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] nixos/quake3-server: add default baseq3
Date: Tue, 04 Aug 2026 06:59:46 +0000
Message-ID: <549043.patch.74c2c3687fd6@nixpkgs.nixlore.dev>
In-Reply-To: <549043@nixpkgs.nixlore.dev>
References: <549043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549043/commits/74c2c3687fd690fb86a05ef3b37b14696219fb34
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/games/quake3-server.nix  | 38 +++++++------------
 1 file changed, 14 insertions(+), 24 deletions(-)

diff --git a/nixos/modules/services/games/quake3-server.nix b/nixos/modules/services/games/quake3-server.nix
index 5b08e1877b82..e1346097ec68 100644
--- a/nixos/modules/services/games/quake3-server.nix
+++ b/nixos/modules/services/games/quake3-server.nix
@@ -28,31 +28,11 @@ let
     ${cfg.extraConfig}
   '';
 
-  defaultBaseq3 = pkgs.requireFile rec {
-    name = "baseq3";
-    hashMode = "recursive";
-    sha256 = "5dd8ee09eabd45e80450f31d7a8b69b846f59738726929298d8a813ce5725ed3";
-    message = ''
-      Unfortunately, we cannot download ${name} automatically.
-      Please purchase a legitimate copy of Quake 3 and change into the installation directory.
-
-      You can either add all relevant files to the nix-store like this:
-      mkdir /tmp/baseq3
-      cp baseq3/pak*.pk3 /tmp/baseq3
-      nix-store --add-fixed sha256 --recursive /tmp/baseq3
-
-      Alternatively you can set services.quake3-server.baseq3 to a path and
-      copy the baseq3 directory into the .q3a subdirectory of that path.
-    '';
-  };
-
   home = pkgs.runCommand "quake3-home" { } ''
     mkdir -p $out/.q3a/baseq3
-
-    for file in ${cfg.baseq3}/*; do
-      ln -s $file $out/.q3a/baseq3/$(basename $file)
+    for file in $(find -L ${cfg.baseq3} -maxdepth 2 -name '*.pk3'); do
+      ln -s "$file" "$out/.q3a/baseq3/$(basename "$file")"
     done
-
     ln -s ${configFile} $out/.q3a/baseq3/nix.cfg
   '';
 in
@@ -136,13 +116,23 @@ in
 
       baseq3 = mkOption {
         type = types.either types.package types.path;
-        default = defaultBaseq3;
-        defaultText = literalMD "Manually downloaded Quake 3 installation directory.";
+        default = pkgs.symlinkJoin {
+          name = "quake3-demo-content";
+          paths = [
+            pkgs.quake3demodata
+            pkgs.quake3pointrelease
+          ];
+        };
+        defaultText = "Freely redistributable Quake 3 demo data (`pak0`) plus the 1.32 point release files (`pak1`-`pak8`), merged together.";
         example = "/var/lib/q3ds";
         description = ''
           Path to the baseq3 files (pak*.pk3). If this is on the nix store (type = package) all .pk3 files should be saved
           in the top-level directory. If this is on another filesystem (e.g /var/lib/baseq3) the .pk3 files are searched in
           $baseq3/.q3a/baseq3/
+
+          Defaults to the freely redistributable demo data (pak0) merged
+          with the 1.32 point release files (pak1-pak8), so the game runs
+          out of the box without owning a retail copy.
         '';
       };
     };
