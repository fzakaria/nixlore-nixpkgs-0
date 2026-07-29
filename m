From: "prescientmoon" <git@moonythm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 052/100] nixos-vars: clean up examples slightly
Date: Wed, 29 Jul 2026 18:51:59 +0000
Message-ID: <547171.patch.61da959564ce@nixpkgs.nixlore.dev>
In-Reply-To: <547171@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171/commits/61da959564cec23a923d77c6501a280824e085e1
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nixos-vars/example/config/backend-age.nix |  8 ---
 .../example/config/backend-plain.nix          | 58 ++++++++++++-------
 2 files changed, 38 insertions(+), 28 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-vars/example/config/backend-age.nix b/pkgs/by-name/ni/nixos-vars/example/config/backend-age.nix
index 1dcf7a0a1338..fb3be25a5c20 100644
--- a/pkgs/by-name/ni/nixos-vars/example/config/backend-age.nix
+++ b/pkgs/by-name/ni/nixos-vars/example/config/backend-age.nix
@@ -47,14 +47,6 @@ let
         '';
       }
     );
-
-  # unimplemented =
-  #   pkgs:
-  #   pkgs.writeScript "unimplemented" ''
-  #     #!/bin/sh
-  #     echo "Not implemented :(" 1>&2
-  #     exit 1
-  #   '';
 in
 {
   options.vars.age = {
diff --git a/pkgs/by-name/ni/nixos-vars/example/config/backend-plain.nix b/pkgs/by-name/ni/nixos-vars/example/config/backend-plain.nix
index b816d7f381b3..a0c93fb8b8b4 100644
--- a/pkgs/by-name/ni/nixos-vars/example/config/backend-plain.nix
+++ b/pkgs/by-name/ni/nixos-vars/example/config/backend-plain.nix
@@ -1,6 +1,7 @@
+{ lib, config, ... }:
 let
-  rootHost = "/tmp/vars-demo";
-  rootTarget = "/tmp/deployed-vars-demo";
+  cfg = config.vars.plain;
+
   mkScript =
     name: text: pkgs:
     pkgs.lib.getExe (
@@ -11,26 +12,46 @@ let
     );
 in
 {
-  vars = {
+  options.vars.plain = {
+    hostDirectory = lib.mkOption {
+      type = lib.types.str;
+      default = "/var/lib/vars-ng-ng-plain/host/${config.networking.hostName}";
+      description = ''
+        The directory where the plain backend will store variables on the host
+        machine.
+      '';
+    };
+
+    targetDirectory = lib.mkOption {
+      type = lib.types.str;
+      default = "/var/lib/vars-ng-ng-plain/target";
+      description = ''
+        The directory where the age backend will store variables on the target
+        machine.
+      '';
+    };
+  };
+
+  config.vars = {
     defaultGeneratorBackend = "plain";
     generatorBackends.plain = {
       get = mkScript "get" ''
         out=''${out:?} # Make shellcheck happy
-        cat ${rootHost}/generators/"$1"/files/"$2" > "$out"
+        cat ${cfg.hostDirectory}/generators/"$1"/files/"$2" > "$out"
       '';
       set = mkScript "set" ''
         in=''${in:?} # Make shellcheck happy
-        mkdir -p ${rootHost}/generators/"$1"/files/
-        cat "$in" > ${rootHost}/generators/"$1"/files/"$2"
+        mkdir -p ${cfg.hostDirectory}/generators/"$1"/files/
+        cat "$in" > ${cfg.hostDirectory}/generators/"$1"/files/"$2"
       '';
       exists = mkScript "exists" ''
-        if [[ ! -f ${rootHost}/generators/"$1"/files/"$2" ]]; then
+        if [[ ! -f ${cfg.hostDirectory}/generators/"$1"/files/"$2" ]]; then
           exit 42
         fi
       '';
 
       delete = mkScript "delete" ''
-        rm -rf ${rootHost}/generators/"$1"/files/"$2"
+        rm -rf ${cfg.hostDirectory}/generators/"$1"/files/"$2"
       '';
 
       # This example showcases that scripts can be written in any language
@@ -38,34 +59,31 @@ in
         pkgs:
         pkgs.writers.writePython3 "list" { } ''
           from pathlib import Path
-          base = Path("${rootHost}/generators")
+          base = Path("${cfg.hostDirectory}/generators")
           if base.exists():
               for generator in base.iterdir():
                   for file in (generator / "files").iterdir():
                       print(f"{generator.name} {file.name}")
         '';
 
-      fixup = mkScript "fixup" "";
-
-      deploy = mkScript "deploy" ''
-        echo "Not implemented :(" 1>&2 
-        exit 1
-      '';
-
       deployLocal = mkScript "deployLocal" ''
+        # NOTE: this script will not parse the input file list (my bash-fu is
+        # not strong enough...). It will instead push all the secrets to the
+        # target machine :p
+
         if [[ ! -d "$1" ]]; then
           echo "System root not found" 1>&2 
           exit 1
         fi
 
-        if [[ -d "${rootHost}/generators" ]]; then
-          for generator in "${rootHost}/generators"/*; do
+        if [[ -d "${cfg.hostDirectory}/generators" ]]; then
+          for generator in "${cfg.hostDirectory}/generators"/*; do
             [[ -d "$generator" ]] || continue
             files="$generator/files"
             [[ -d "$files" ]] || continue
             for file in "$files"/*; do
               [[ -e "$file" ]] || continue
-              dir="$1/${rootTarget}/$(basename "$generator")"
+              dir="$1/${cfg.targetDirectory}/$(basename "$generator")"
               mkdir -p "$dir"
               cp "$file" "$dir/$(basename "$file")"
             done
@@ -76,7 +94,7 @@ in
       fileModule =
         { generator, name, ... }:
         {
-          path = "${rootTarget}/${generator.name}/${name}";
+          path = "${cfg.targetDirectory}/${generator.name}/${name}";
         };
     };
   };
