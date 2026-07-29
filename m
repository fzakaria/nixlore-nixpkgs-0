From: "prescientmoon" <git@moonythm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 021/100] nixos-vars: Support non root store paths for deferred packages
Date: Wed, 29 Jul 2026 18:51:28 +0000
Message-ID: <547171.patch.17db18c75983@nixpkgs.nixlore.dev>
In-Reply-To: <547171@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171/commits/17db18c7598323b1f10dc6fa11917409e8b30910
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These work by creating a wrapper script, like discussed last meeting.
This does add a bit of evaluation overhead (as the output store path
must be computed at evaluation time for every such script!), althouh we
make sure not to downgrade the existing cases by checking whether what
we receive is already a derivation or not (if it is, we can move on).

Signed-off-by: prescientmoon <git@moonythm.dev>
---
 pkgs/by-name/ni/nixos-vars/example/config.nix | 38 ++++++++++---------
 .../ni/nixos-vars/nix_vars/nix/jsonify.nix    | 17 ++++++++-
 .../ni/nixos-vars/nix_vars/nix/module.nix     |  2 +-
 3 files changed, 37 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-vars/example/config.nix b/pkgs/by-name/ni/nixos-vars/example/config.nix
index 3421d8e0ec67..51934280c8c8 100644
--- a/pkgs/by-name/ni/nixos-vars/example/config.nix
+++ b/pkgs/by-name/ni/nixos-vars/example/config.nix
@@ -1,29 +1,31 @@
 let
   noop = pkgs: pkgs.writeShellScript "noop" "echo 'Unimplemented!'";
   root = "/tmp/vars-demo";
+  mkBackendScript =
+    name: text: pkgs:
+    pkgs.lib.getExe (
+      pkgs.writeShellApplication {
+        inherit name text;
+        runtimeInputs = [ pkgs.coreutils ];
+      }
+    );
 in
 {
   vars = {
     defaultGeneratorBackend = "example";
     generatorBackends.example = {
-      get =
-        pkgs:
-        pkgs.writeShellScript "get" ''
-          ${pkgs.coreutils}/bin/cat ${root}/generators/"$1"/files/"$2" > $out
-        '';
-      set =
-        pkgs:
-        pkgs.writeShellScript "set" ''
-          ${pkgs.coreutils}/bin/mkdir -p ${root}/generators/"$1"/files/
-          ${pkgs.coreutils}/bin/cat "$in" > ${root}/generators/"$1"/files/"$2"
-        '';
-      exists =
-        pkgs:
-        pkgs.writeShellScript "exists" ''
-          if [[ ! -f ${root}/generators/"$1"/files/"$2" ]]; then
-            exit 42
-          fi
-        '';
+      get = mkBackendScript "get" ''
+        cat ${root}/generators/"$1"/files/"$2" > $out
+      '';
+      set = mkBackendScript "set" ''
+        mkdir -p ${root}/generators/"$1"/files/
+        cat "$in" > ${root}/generators/"$1"/files/"$2"
+      '';
+      exists = mkBackendScript "exists" ''
+        if [[ ! -f ${root}/generators/"$1"/files/"$2" ]]; then
+          exit 42
+        fi
+      '';
       deploy = noop;
       fixup = noop; # This one's optional, but I wanted to make sure that works
     };
diff --git a/pkgs/by-name/ni/nixos-vars/nix_vars/nix/jsonify.nix b/pkgs/by-name/ni/nixos-vars/nix_vars/nix/jsonify.nix
index f3de2729c40a..cac2207994a2 100644
--- a/pkgs/by-name/ni/nixos-vars/nix_vars/nix/jsonify.nix
+++ b/pkgs/by-name/ni/nixos-vars/nix_vars/nix/jsonify.nix
@@ -39,7 +39,22 @@ let
         ];
       }).config.vars;
 
-  evalDeferredPackage = pkg: if pkg == null then null else (pkg pkgsHost').drvPath;
+  evalDeferredPackage =
+    pkg:
+    if pkg == null then
+      null
+    else
+      let
+        forced = pkg pkgsHost';
+        drv =
+          if forced.type or null == "derivation" then
+            forced
+          else
+            pkgsHost'.writeShellScript "vars-wrapper-script" ''
+              exec ${forced} "$@"
+            '';
+      in
+      drv.drvPath;
 in
 # Make this call idempotent
 if config._type or null == "vars-configuration" then
diff --git a/pkgs/by-name/ni/nixos-vars/nix_vars/nix/module.nix b/pkgs/by-name/ni/nixos-vars/nix_vars/nix/module.nix
index e843cbb78914..03cc2f18acda 100644
--- a/pkgs/by-name/ni/nixos-vars/nix_vars/nix/module.nix
+++ b/pkgs/by-name/ni/nixos-vars/nix_vars/nix/module.nix
@@ -7,7 +7,7 @@ let
     description:
     lib.mkOption {
       inherit description;
-      type = lib.types.functionTo lib.types.package;
+      type = lib.types.functionTo lib.types.pathInStore;
       example = pkgs: pkgs.writeShellScript "echo 'Hi!'";
     };
 
