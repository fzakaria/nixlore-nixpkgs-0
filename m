From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: fix prelude builtins warnings
Date: Thu, 23 Apr 2026 20:57:01 +0000
Message-ID: <512909.patch.aa81034c8afc@nixpkgs.nixlore.dev>
In-Reply-To: <512909@nixpkgs.nixlore.dev>
References: <512909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512909/commits/aa81034c8afcbc211a014b274904f58b987d287d
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/debug.nix                                          |  2 +-
 lib/fileset/internal.nix                               |  1 -
 lib/filesystem.nix                                     |  1 -
 maintainers/scripts/update-ruby-packages.checks.nix    |  2 +-
 nixos/lib/testing/network.nix                          |  3 +--
 .../continuous-integration/gitlab-runner/runner.nix    |  2 --
 nixos/modules/services/desktops/system76-scheduler.nix |  2 --
 .../services/home-automation/wyoming/openwakeword.nix  |  4 ----
 .../modules/services/home-automation/wyoming/piper.nix |  4 ----
 nixos/modules/services/mail/dovecot.nix                |  2 +-
 nixos/modules/services/networking/amuled.nix           |  2 +-
 nixos/modules/services/networking/harmonia.nix         |  2 +-
 nixos/modules/services/web-apps/drasl.nix              |  3 +--
 nixos/modules/services/web-apps/goupile.nix            |  2 +-
 nixos/modules/services/web-apps/writefreely.nix        |  1 -
 nixos/modules/services/web-servers/varnish/default.nix |  1 -
 nixos/tests/guix/publish.nix                           |  1 -
 nixos/tests/ncps-ha-pg-redis.nix                       |  2 +-
 nixos/tests/pocket-id.nix                              |  1 -
 nixos/tests/stirling-pdf-desktop.nix                   |  2 +-
 nixos/tests/web-apps/goupile/default.nix               |  2 +-
 .../dart/build-dart-application/default.nix            |  2 +-
 pkgs/build-support/lake/default.nix                    |  2 +-
 pkgs/build-support/node/import-npm-lock/default.nix    |  1 -
 pkgs/by-name/bl/blightmud/package.nix                  |  2 +-
 pkgs/by-name/el/ela-widget-tools/package.nix           |  2 +-
 pkgs/by-name/gr/grcov/package.nix                      |  2 +-
 pkgs/by-name/in/inventree/package.nix                  |  2 +-
 pkgs/by-name/ke/keepass/package.nix                    |  3 +--
 pkgs/by-name/mi/mill/package.nix                       |  2 +-
 pkgs/by-name/mk/mkp224o/package.nix                    |  2 +-
 pkgs/by-name/op/openbao/ui.nix                         |  2 +-
 pkgs/development/compilers/factor-lang/0.100.nix       |  2 +-
 pkgs/development/compilers/factor-lang/0.101.nix       |  2 +-
 pkgs/development/compilers/factor-lang/0.99.nix        |  2 +-
 pkgs/development/compilers/idris2/build-idris.nix      |  2 +-
 pkgs/development/compilers/squeak/default.nix          |  2 +-
 .../cuda-modules/_cuda/manifests/default.nix           |  2 +-
 .../development/cuda-modules/backendStdenv/default.nix |  2 --
 .../cuda-modules/packages/tests/cmake/package.nix      |  4 ++--
 .../os-specific/bsd/freebsd/pkgs/drm-kmod-firmware.nix |  2 +-
 .../bsd/freebsd/pkgs/iwlwifi-firmware/package.nix      |  2 +-
 .../bsd/freebsd/pkgs/nvidia-driver/package.nix         |  2 +-
 .../freebsd/pkgs/nvidia-drm-kmod-firmware/package.nix  |  2 +-
 .../bsd/freebsd/pkgs/nvidia-drm-kmod/package.nix       |  4 ++--
 pkgs/os-specific/bsd/freebsd/pkgs/nvidia-libs.nix      | 10 +++++-----
 pkgs/os-specific/bsd/freebsd/pkgs/nvidia-nvml.nix      |  2 +-
 pkgs/os-specific/bsd/freebsd/pkgs/nvidia-x11.nix       |  2 +-
 pkgs/os-specific/bsd/freebsd/pkgs/uathload.nix         |  2 +-
 pkgs/os-specific/linux/firmware/ath9k/default.nix      |  1 -
 50 files changed, 43 insertions(+), 68 deletions(-)

diff --git a/lib/debug.nix b/lib/debug.nix
index 0132da9d779e..a91f2ca4cb01 100644
--- a/lib/debug.nix
+++ b/lib/debug.nix
@@ -653,7 +653,7 @@ rec {
       in
       throw (
         builtins.seq traceFailures (
-          "${builtins.toString (builtins.length failures)} ${description} failed:\n- "
+          "${toString (builtins.length failures)} ${description} failed:\n- "
           + (concatMapStringsSep "\n- " (failure: failure.name) failures)
           + "\n\n"
           + builtins.toJSON failures
diff --git a/lib/fileset/internal.nix b/lib/fileset/internal.nix
index 675027c1fee0..1d1a1663017d 100644
--- a/lib/fileset/internal.nix
+++ b/lib/fileset/internal.nix
@@ -12,7 +12,6 @@ let
     split
     trace
     typeOf
-    fetchGit
     ;
 
   inherit (lib.attrsets)
diff --git a/lib/filesystem.nix b/lib/filesystem.nix
index 9f05c05eb7cd..f4d03acda1d1 100644
--- a/lib/filesystem.nix
+++ b/lib/filesystem.nix
@@ -8,7 +8,6 @@
 let
   inherit (builtins)
     pathExists
-    toString
     ;
 
   inherit (lib.filesystem)
diff --git a/maintainers/scripts/update-ruby-packages.checks.nix b/maintainers/scripts/update-ruby-packages.checks.nix
index d08c695f0e1d..fb9c166a21fa 100644
--- a/maintainers/scripts/update-ruby-packages.checks.nix
+++ b/maintainers/scripts/update-ruby-packages.checks.nix
@@ -179,7 +179,7 @@ let
 in
 if (length failedChecks) > 0 then
   # Fail the update script via `abort` on checks failure.
-  builtins.abort ''
+  abort ''
     ${"\n"}Gem upgrade aborted with the following failures:
 
     ${concatMapStringsSep "\n" (msg: " - ${msg}") failedChecks}
diff --git a/nixos/lib/testing/network.nix b/nixos/lib/testing/network.nix
index 570b854d8e28..75ddf25e3aa2 100644
--- a/nixos/lib/testing/network.nix
+++ b/nixos/lib/testing/network.nix
@@ -83,8 +83,7 @@ let
                     vlanId = remoteIfaceMeta.vlan or null;
                   in
                   if vlanId != null && builtins.elem vlanId localVlans then
-                    builtins.map (addr: addr.address) ifaceCfg.ipv4.addresses
-                    ++ builtins.map (addr: addr.address) ifaceCfg.ipv6.addresses
+                    map (addr: addr.address) ifaceCfg.ipv4.addresses ++ map (addr: addr.address) ifaceCfg.ipv6.addresses
                   else
                     [ ]
                 ) remoteInterfaces
diff --git a/nixos/modules/services/continuous-integration/gitlab-runner/runner.nix b/nixos/modules/services/continuous-integration/gitlab-runner/runner.nix
index 693229b87d97..a929e3437fac 100644
--- a/nixos/modules/services/continuous-integration/gitlab-runner/runner.nix
+++ b/nixos/modules/services/continuous-integration/gitlab-runner/runner.nix
@@ -8,10 +8,8 @@
 let
   inherit (builtins)
     hashString
-    map
     substring
     toJSON
-    toString
     unsafeDiscardStringContext
     ;
 
diff --git a/nixos/modules/services/desktops/system76-scheduler.nix b/nixos/modules/services/desktops/system76-scheduler.nix
index 379e4a78c9e3..7a093cbca3a2 100644
--- a/nixos/modules/services/desktops/system76-scheduler.nix
+++ b/nixos/modules/services/desktops/system76-scheduler.nix
@@ -10,8 +10,6 @@ let
 
   inherit (builtins)
     concatStringsSep
-    map
-    toString
     attrNames
     ;
   inherit (lib)
diff --git a/nixos/modules/services/home-automation/wyoming/openwakeword.nix b/nixos/modules/services/home-automation/wyoming/openwakeword.nix
index cedca3e7330d..89972951eec5 100644
--- a/nixos/modules/services/home-automation/wyoming/openwakeword.nix
+++ b/nixos/modules/services/home-automation/wyoming/openwakeword.nix
@@ -19,10 +19,6 @@ let
     types
     ;
 
-  inherit (builtins)
-    toString
-    ;
-
   inherit (utils)
     escapeSystemdExecArgs
     ;
diff --git a/nixos/modules/services/home-automation/wyoming/piper.nix b/nixos/modules/services/home-automation/wyoming/piper.nix
index e4c1971830f3..b9b8424b6f4b 100644
--- a/nixos/modules/services/home-automation/wyoming/piper.nix
+++ b/nixos/modules/services/home-automation/wyoming/piper.nix
@@ -17,10 +17,6 @@ let
     types
     ;
 
-  inherit (builtins)
-    toString
-    ;
-
   inherit (utils)
     escapeSystemdExecArgs
     ;
diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
index 2c00b3ee6529..60d6d10149ee 100644
--- a/nixos/modules/services/mail/dovecot.nix
+++ b/nixos/modules/services/mail/dovecot.nix
@@ -150,7 +150,7 @@ let
     let
       configVersion = cfg.settings.dovecot_config_version;
       storageVersion = cfg.settings.dovecot_storage_version;
-      remainingSettings = builtins.removeAttrs cfg.settings [
+      remainingSettings = removeAttrs cfg.settings [
         "dovecot_config_version"
         "dovecot_storage_version"
       ];
diff --git a/nixos/modules/services/networking/amuled.nix b/nixos/modules/services/networking/amuled.nix
index 32e7dd7c46b2..b7c4cd30c11c 100644
--- a/nixos/modules/services/networking/amuled.nix
+++ b/nixos/modules/services/networking/amuled.nix
@@ -253,7 +253,7 @@ in
         section:
         lib.concatMapAttrsStringSep "" (
           param: value: ''
-            crudini --inplace --set "$AMULE_CONF" "${section}" "${param}" "${builtins.toString value}"
+            crudini --inplace --set "$AMULE_CONF" "${section}" "${param}" "${toString value}"
           ''
         )
       ) cfg.settings)
diff --git a/nixos/modules/services/networking/harmonia.nix b/nixos/modules/services/networking/harmonia.nix
index 2eba1bdccad3..d804e3086ccf 100644
--- a/nixos/modules/services/networking/harmonia.nix
+++ b/nixos/modules/services/networking/harmonia.nix
@@ -233,7 +233,7 @@ in
             ProtectHome = true;
             # SQLite needs write access for WAL mode
             ReadWritePaths = [
-              (builtins.dirOf daemonCfg.dbPath) # Need write access for WAL and SHM files
+              (dirOf daemonCfg.dbPath) # Need write access for WAL and SHM files
             ];
             ReadOnlyPaths = [
               daemonCfg.storeDir
diff --git a/nixos/modules/services/web-apps/drasl.nix b/nixos/modules/services/web-apps/drasl.nix
index 1c84da7f0a43..6b6a2698bdc3 100644
--- a/nixos/modules/services/web-apps/drasl.nix
+++ b/nixos/modules/services/web-apps/drasl.nix
@@ -9,8 +9,7 @@ let
   format = pkgs.formats.toml { };
   filterAttrs = x: lib.filterAttrs (n: v: n != "ClientSecretFile" || v != null) x;
   getIndex =
-    item:
-    builtins.toString (lib.lists.findFirstIndex (x: x == item) null cfg.settings.RegistrationOIDC);
+    item: toString (lib.lists.findFirstIndex (x: x == item) null cfg.settings.RegistrationOIDC);
   secretFiles = lib.filter (
     x: lib.hasAttr "ClientSecretFile" (filterAttrs x)
   ) cfg.settings.RegistrationOIDC;
diff --git a/nixos/modules/services/web-apps/goupile.nix b/nixos/modules/services/web-apps/goupile.nix
index 2472cc3588a5..baf138c65d9a 100644
--- a/nixos/modules/services/web-apps/goupile.nix
+++ b/nixos/modules/services/web-apps/goupile.nix
@@ -71,7 +71,7 @@ in
         services.nginx = {
           enable = lib.mkDefault true;
           virtualHosts.${cfg.hostName} = {
-            locations."/".proxyPass = "http://127.0.0.1:${builtins.toString cfg.settings.HTTP.Port}";
+            locations."/".proxyPass = "http://127.0.0.1:${toString cfg.settings.HTTP.Port}";
           };
         };
       }
diff --git a/nixos/modules/services/web-apps/writefreely.nix b/nixos/modules/services/web-apps/writefreely.nix
index fe7b9ef6f00b..335a5a4801cf 100644
--- a/nixos/modules/services/web-apps/writefreely.nix
+++ b/nixos/modules/services/web-apps/writefreely.nix
@@ -6,7 +6,6 @@
 }:
 
 let
-  inherit (builtins) toString;
   inherit (lib)
     types
     mkIf
diff --git a/nixos/modules/services/web-servers/varnish/default.nix b/nixos/modules/services/web-servers/varnish/default.nix
index 3d6a41498a70..6148beec3ba0 100644
--- a/nixos/modules/services/web-servers/varnish/default.nix
+++ b/nixos/modules/services/web-servers/varnish/default.nix
@@ -14,7 +14,6 @@ let
     optionalString
     concatMap
     ;
-  inherit (builtins) isNull;
 
   cfg = config.services.varnish;
 
diff --git a/nixos/tests/guix/publish.nix b/nixos/tests/guix/publish.nix
index 1b631ea94c14..90c3a286b54f 100644
--- a/nixos/tests/guix/publish.nix
+++ b/nixos/tests/guix/publish.nix
@@ -6,7 +6,6 @@ import ../make-test-python.nix (
   { pkgs, lib, ... }:
   let
     publishPort = 8181;
-    inherit (builtins) toString;
   in
   {
     name = "guix-publish";
diff --git a/nixos/tests/ncps-ha-pg-redis.nix b/nixos/tests/ncps-ha-pg-redis.nix
index 80b8925b38e9..3c26d376a09a 100644
--- a/nixos/tests/ncps-ha-pg-redis.nix
+++ b/nixos/tests/ncps-ha-pg-redis.nix
@@ -37,7 +37,7 @@ let
 
         lock.backend = "redis";
 
-        secretKeyPath = builtins.toString (
+        secretKeyPath = toString (
           pkgs.writeText "ncps-cache-key" "ncps:dcrGsrku0KvltFhrR5lVIMqyloAdo0y8vYZOeIFUSLJS2IToL7dPHSSCk/fi+PJf8EorpBn8PU7MNhfvZoI8mA=="
         );
 
diff --git a/nixos/tests/pocket-id.nix b/nixos/tests/pocket-id.nix
index d79866882c17..db4d9f7ec826 100644
--- a/nixos/tests/pocket-id.nix
+++ b/nixos/tests/pocket-id.nix
@@ -61,7 +61,6 @@ in
     let
       settingsSqlite = nodes.machineSqlite.services.pocket-id.settings;
       settingsPostgres = nodes.machinePostgres.services.pocket-id.settings;
-      inherit (builtins) toString;
     in
     ''
       machineSqlite.wait_for_unit("pocket-id.service")
diff --git a/nixos/tests/stirling-pdf-desktop.nix b/nixos/tests/stirling-pdf-desktop.nix
index bf32496bf922..72c5e20c6cc9 100644
--- a/nixos/tests/stirling-pdf-desktop.nix
+++ b/nixos/tests/stirling-pdf-desktop.nix
@@ -43,7 +43,7 @@ in
         imports = [ ./common/wayland-cage.nix ];
         services.cage.program = lib.getExe pkgs.stirling-pdf-desktop;
         systemd.tmpfiles.settings."stirling-provisioning.json"."/etc/stirling-pdf/stirling-provisioning.json"."L+".argument =
-          builtins.toString (
+          toString (
             pkgs.writeText "stirling-provisioning.json" ''
               {
                 "serverUrl": "${server}",
diff --git a/nixos/tests/web-apps/goupile/default.nix b/nixos/tests/web-apps/goupile/default.nix
index 54246b01e6a7..567baf08f67f 100644
--- a/nixos/tests/web-apps/goupile/default.nix
+++ b/nixos/tests/web-apps/goupile/default.nix
@@ -96,7 +96,7 @@ in
   testScript =
     { nodes, ... }:
     let
-      port = builtins.toString nodes.machine.services.goupile.settings.HTTP.Port;
+      port = toString nodes.machine.services.goupile.settings.HTTP.Port;
     in
     # py
     ''
diff --git a/pkgs/build-support/dart/build-dart-application/default.nix b/pkgs/build-support/dart/build-dart-application/default.nix
index ed07a06551b5..5f444f583b1f 100644
--- a/pkgs/build-support/dart/build-dart-application/default.nix
+++ b/pkgs/build-support/dart/build-dart-application/default.nix
@@ -144,7 +144,7 @@ lib.extendMkDerivation {
       !(builtins.isString dartOutputType && dartOutputType != "")
       -> throw "dartOutputType must be a non-empty string";
 
-    (builtins.removeAttrs args [
+    (removeAttrs args [
       "gitHashes"
       "sdkSourceBuilders"
       "pubspecLock"
diff --git a/pkgs/build-support/lake/default.nix b/pkgs/build-support/lake/default.nix
index 114a8354fa89..b96dfe18d43c 100644
--- a/pkgs/build-support/lake/default.nix
+++ b/pkgs/build-support/lake/default.nix
@@ -92,7 +92,7 @@ lib.extendMkDerivation {
             patches = finalAttrs.patches or [ ];
             prePatch = finalAttrs.prePatch or "";
             postPatch = finalAttrs.postPatch or "";
-            excludePackages = builtins.map (dep: dep.passthru.lakePackageName or dep.pname) allLeanDeps;
+            excludePackages = map (dep: dep.passthru.lakePackageName or dep.pname) allLeanDeps;
           }).overrideAttrs
             (lib.toExtension overrideLakeDepsAttrs);
 
diff --git a/pkgs/build-support/node/import-npm-lock/default.nix b/pkgs/build-support/node/import-npm-lock/default.nix
index e52f10a9cd40..896d1e6015dc 100644
--- a/pkgs/build-support/node/import-npm-lock/default.nix
+++ b/pkgs/build-support/node/import-npm-lock/default.nix
@@ -13,7 +13,6 @@ let
     elemAt
     toJSON
     toFile
-    removeAttrs
     ;
   inherit (lib) importJSON mapAttrs;
 
diff --git a/pkgs/by-name/bl/blightmud/package.nix b/pkgs/by-name/bl/blightmud/package.nix
index c40a2e9ce116..ccb17a1f5452 100644
--- a/pkgs/by-name/bl/blightmud/package.nix
+++ b/pkgs/by-name/bl/blightmud/package.nix
@@ -73,7 +73,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
         "test_mccp2_negotiation"
       ];
     in
-    builtins.map (x: "--skip=" + x) skipList;
+    map (x: "--skip=" + x) skipList;
 
   meta = {
     description = "Terminal MUD client written in Rust";
diff --git a/pkgs/by-name/el/ela-widget-tools/package.nix b/pkgs/by-name/el/ela-widget-tools/package.nix
index 8ef1683718e6..faa0f05e8db7 100644
--- a/pkgs/by-name/el/ela-widget-tools/package.nix
+++ b/pkgs/by-name/el/ela-widget-tools/package.nix
@@ -27,7 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
       ];
       includePaths = builtins.concatStringsSep " " (
         lib.flatten (
-          builtins.map includeBaseFor [
+          map includeBaseFor [
             "QtCore"
             "QtGui"
             "QtWidgets"
diff --git a/pkgs/by-name/gr/grcov/package.nix b/pkgs/by-name/gr/grcov/package.nix
index 1444dea0bf22..6efae8eb7a8d 100644
--- a/pkgs/by-name/gr/grcov/package.nix
+++ b/pkgs/by-name/gr/grcov/package.nix
@@ -31,7 +31,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
         "test_integration_zip_zip"
       ];
     in
-    builtins.map (x: "--skip=" + x) skipList;
+    map (x: "--skip=" + x) skipList;
 
   meta = {
     description = "Rust tool to collect and aggregate code coverage data for multiple source files";
diff --git a/pkgs/by-name/in/inventree/package.nix b/pkgs/by-name/in/inventree/package.nix
index d43f84756647..b8ae74ffd813 100644
--- a/pkgs/by-name/in/inventree/package.nix
+++ b/pkgs/by-name/in/inventree/package.nix
@@ -188,7 +188,7 @@ python3Packages.buildPythonApplication rec {
         # TODO figure out why this fails
         "test_setting_object"
       ];
-      skippedFuncScripts = builtins.map (funcName: ''
+      skippedFuncScripts = map (funcName: ''
         grep -rlZ ${funcName} . | while IFS= read -r -d "" file; do
           substituteInPlace "$file" --replace-fail "${funcName}" "skip_${funcName}"
         done
diff --git a/pkgs/by-name/ke/keepass/package.nix b/pkgs/by-name/ke/keepass/package.nix
index 8274bfbf9c4c..f3c4d13cde5b 100644
--- a/pkgs/by-name/ke/keepass/package.nix
+++ b/pkgs/by-name/ke/keepass/package.nix
@@ -27,14 +27,13 @@ let
   # plugin derivations in the Nix store and nowhere else.
   pluginLoadPathsPatch =
     let
-      inherit (builtins) toString;
       inherit (lib.strings)
         readFile
         concatStrings
         replaceStrings
         unsafeDiscardStringContext
         ;
-      inherit (lib.lists) map length;
+      inherit (lib.lists) length;
       inherit (lib) add;
 
       outputLc = toString (add 7 (length plugins));
diff --git a/pkgs/by-name/mi/mill/package.nix b/pkgs/by-name/mi/mill/package.nix
index 3f95a76c87fd..117a2133807f 100644
--- a/pkgs/by-name/mi/mill/package.nix
+++ b/pkgs/by-name/mi/mill/package.nix
@@ -79,7 +79,7 @@ stdenvNoCC.mkDerivation rec {
     latestVersion="$(curl -sS $metadataUrl | xmllint --xpath '/metadata/versioning/release/text()' -)"
 
     ${lib.strings.concatStrings (
-      builtins.map (
+      map (
         platform:
         let
           suffix = suffixMap.${platform} or (throw "Platform not in suffixMap: ${platform}");
diff --git a/pkgs/by-name/mk/mkp224o/package.nix b/pkgs/by-name/mk/mkp224o/package.nix
index e9e32193ed74..27a61cdbf3fa 100644
--- a/pkgs/by-name/mk/mkp224o/package.nix
+++ b/pkgs/by-name/mk/mkp224o/package.nix
@@ -60,7 +60,7 @@ stdenv.mkDerivation rec {
             inherit version src;
             configureFlags =
               configureFlags
-              ++ [ "--enable-batchnum=${builtins.toString batchSize}" ]
+              ++ [ "--enable-batchnum=${toString batchSize}" ]
               ++ lib.optionals regexSupport [ "--enable-regex=yes" ];
             nativeBuildInputs = [ autoreconfHook ];
             buildInputs = [ libsodium ] ++ lib.optionals regexSupport [ pcre2 ];
diff --git a/pkgs/by-name/op/openbao/ui.nix b/pkgs/by-name/op/openbao/ui.nix
index 0a6e634e2b5e..63933cd54270 100644
--- a/pkgs/by-name/op/openbao/ui.nix
+++ b/pkgs/by-name/op/openbao/ui.nix
@@ -47,7 +47,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   dontInstall = true;
 
-  meta = (builtins.removeAttrs openbao.meta [ "mainProgram" ]) // {
+  meta = (removeAttrs openbao.meta [ "mainProgram" ]) // {
     description = openbao.meta.description + " - web UI";
   };
 })
diff --git a/pkgs/development/compilers/factor-lang/0.100.nix b/pkgs/development/compilers/factor-lang/0.100.nix
index ba99d9958df1..1aa32ff4a527 100644
--- a/pkgs/development/compilers/factor-lang/0.100.nix
+++ b/pkgs/development/compilers/factor-lang/0.100.nix
@@ -8,7 +8,7 @@ callPackage ./unwrapped.nix (
       hash = "sha256-ei1x6mgEoDVe1mKfoWSGC9RgZCONovAPYfIdAlOGi+0=";
     };
   }
-  // (builtins.removeAttrs args [
+  // (removeAttrs args [
     "callPackage"
     "fetchurl"
   ])
diff --git a/pkgs/development/compilers/factor-lang/0.101.nix b/pkgs/development/compilers/factor-lang/0.101.nix
index 6785080abb78..7c9a000fd54c 100644
--- a/pkgs/development/compilers/factor-lang/0.101.nix
+++ b/pkgs/development/compilers/factor-lang/0.101.nix
@@ -8,7 +8,7 @@ callPackage ./unwrapped.nix (
       hash = "sha256-uIuk309xZt+sV7WUza/tpeJRA6CnXAajL15X6S6vtFY=";
     };
   }
-  // (builtins.removeAttrs args [
+  // (removeAttrs args [
     "callPackage"
     "fetchurl"
   ])
diff --git a/pkgs/development/compilers/factor-lang/0.99.nix b/pkgs/development/compilers/factor-lang/0.99.nix
index 16e849f2a87e..72dbf878417f 100644
--- a/pkgs/development/compilers/factor-lang/0.99.nix
+++ b/pkgs/development/compilers/factor-lang/0.99.nix
@@ -8,7 +8,7 @@ callPackage ./unwrapped.nix (
       sha256 = "f5626bb3119bd77de9ac3392fdbe188bffc26557fab3ea34f7ca21e372a8443e";
     };
   }
-  // (builtins.removeAttrs args [
+  // (removeAttrs args [
     "callPackage"
     "fetchurl"
   ])
diff --git a/pkgs/development/compilers/idris2/build-idris.nix b/pkgs/development/compilers/idris2/build-idris.nix
index 93fb40f2af86..f7511cb8389d 100644
--- a/pkgs/development/compilers/idris2/build-idris.nix
+++ b/pkgs/development/compilers/idris2/build-idris.nix
@@ -50,7 +50,7 @@ let
   libSuffix = "lib/${idrName}";
   libDirs = libs: (lib.makeSearchPath libSuffix libs) + ":${idris2}/${idrName}";
   supportDir = "${idris2.libidris2_support}/lib";
-  drvAttrs = builtins.removeAttrs attrs [
+  drvAttrs = removeAttrs attrs [
     "ipkgName"
     "idrisLibraries"
   ];
diff --git a/pkgs/development/compilers/squeak/default.nix b/pkgs/development/compilers/squeak/default.nix
index fad38fd45b47..8a0a939c27cf 100644
--- a/pkgs/development/compilers/squeak/default.nix
+++ b/pkgs/development/compilers/squeak/default.nix
@@ -34,7 +34,7 @@
 }@args:
 
 let
-  inherit (builtins) elemAt toString;
+  inherit (builtins) elemAt;
 
   nullableOr = o: default: if o == null then default else o;
 
diff --git a/pkgs/development/cuda-modules/_cuda/manifests/default.nix b/pkgs/development/cuda-modules/_cuda/manifests/default.nix
index 8f33ebbfb413..f6b6ddacf836 100644
--- a/pkgs/development/cuda-modules/_cuda/manifests/default.nix
+++ b/pkgs/development/cuda-modules/_cuda/manifests/default.nix
@@ -16,4 +16,4 @@ lib.mapAttrs (
       "${version}" = lib.importJSON (redistManifestDir + "/${fileName}");
     }
   ) (builtins.readDir redistManifestDir)
-) (builtins.removeAttrs (builtins.readDir ./.) [ "default.nix" ])
+) (removeAttrs (builtins.readDir ./.) [ "default.nix" ])
diff --git a/pkgs/development/cuda-modules/backendStdenv/default.nix b/pkgs/development/cuda-modules/backendStdenv/default.nix
index 762e0901f88b..0c1123367fb3 100644
--- a/pkgs/development/cuda-modules/backendStdenv/default.nix
+++ b/pkgs/development/cuda-modules/backendStdenv/default.nix
@@ -16,9 +16,7 @@
 }:
 let
   inherit (builtins)
-    throw
     toJSON
-    toString
     ;
   inherit (_cuda.db) allSortedCudaCapabilities cudaCapabilityToInfo nvccCompatibilities;
   inherit (_cuda.lib)
diff --git a/pkgs/development/cuda-modules/packages/tests/cmake/package.nix b/pkgs/development/cuda-modules/packages/tests/cmake/package.nix
index 3a1ce899624d..465f303ef130 100644
--- a/pkgs/development/cuda-modules/packages/tests/cmake/package.nix
+++ b/pkgs/development/cuda-modules/packages/tests/cmake/package.nix
@@ -59,8 +59,8 @@ let
         __structuredAttrs = true;
         strictDeps = true;
 
-        testSuiteName = builtins.throw "testSuiteName must be set";
-        testName = builtins.throw "testName must be set";
+        testSuiteName = throw "testSuiteName must be set";
+        testName = throw "testName must be set";
 
         name = "${cudaNamePrefix}-${finalAttrs.pname}-${finalAttrs.version}";
         pname = "tests-cmake-${finalAttrs.testSuiteName}-${finalAttrs.testName}";
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/drm-kmod-firmware.nix b/pkgs/os-specific/bsd/freebsd/pkgs/drm-kmod-firmware.nix
index f603795eebe9..5bcb293de760 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/drm-kmod-firmware.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/drm-kmod-firmware.nix
@@ -45,7 +45,7 @@ mkDerivation rec {
 
   env = sys.passthru.env;
   SYSDIR = "${sys.src}/sys";
-  KERN_DEBUGDIR = "${builtins.placeholder "debug"}/lib/debug";
+  KERN_DEBUGDIR = "${placeholder "debug"}/lib/debug";
   KERN_DEBUGDIR_KODIR = "${KERN_DEBUGDIR}/kernel";
   KERN_DEBUGDIR_KMODDIR = "${KERN_DEBUGDIR}/kernel";
 
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/iwlwifi-firmware/package.nix b/pkgs/os-specific/bsd/freebsd/pkgs/iwlwifi-firmware/package.nix
index fc357098f95a..7fa3d2d4eb32 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/iwlwifi-firmware/package.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/iwlwifi-firmware/package.nix
@@ -25,7 +25,7 @@ mkDerivation rec {
 
   env = sys.passthru.env;
   SYSDIR = "${sys.src}/sys";
-  KERN_DEBUGDIR = "${builtins.placeholder "debug"}/lib/debug";
+  KERN_DEBUGDIR = "${placeholder "debug"}/lib/debug";
   KERN_DEBUGDIR_KODIR = "${KERN_DEBUGDIR}/kernel";
   KERN_DEBUGDIR_KMODDIR = "${KERN_DEBUGDIR}/kernel";
   KMODDIR = "${placeholder "out"}/kernel";
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/nvidia-driver/package.nix b/pkgs/os-specific/bsd/freebsd/pkgs/nvidia-driver/package.nix
index 81bbed336fa3..279be2d9afb4 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/nvidia-driver/package.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/nvidia-driver/package.nix
@@ -32,7 +32,7 @@ mkDerivation rec {
     "BSDSRCTOP=${sys.src}"
     "SYSDIR=${sys.src}/sys"
     "DRMKMODDIR=${drm-kmod.src}"
-    "KMODDIR=${builtins.placeholder "out"}/kernel"
+    "KMODDIR=${placeholder "out"}/kernel"
     "NO_XREF=1"
     "DEBUG_FLAGS=-g"
   ];
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/nvidia-drm-kmod-firmware/package.nix b/pkgs/os-specific/bsd/freebsd/pkgs/nvidia-drm-kmod-firmware/package.nix
index 70f523abd1e7..1bef33093a12 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/nvidia-drm-kmod-firmware/package.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/nvidia-drm-kmod-firmware/package.nix
@@ -18,7 +18,7 @@ mkDerivation {
 
   makeFlags = [
     "SYSDIR=${sys.src}/sys"
-    "KMODDIR=${builtins.placeholder "out"}/kernel"
+    "KMODDIR=${placeholder "out"}/kernel"
     "NO_XREF=1"
   ];
 
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/nvidia-drm-kmod/package.nix b/pkgs/os-specific/bsd/freebsd/pkgs/nvidia-drm-kmod/package.nix
index 7c1d55622ebc..d8e5120b54e0 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/nvidia-drm-kmod/package.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/nvidia-drm-kmod/package.nix
@@ -67,8 +67,8 @@ mkDerivation rec {
     "DEBUG_FLAGS=-g"
   ];
 
-  KMODDIR = "${builtins.placeholder "out"}/kernel";
-  KERN_DEBUGDIR = "${builtins.placeholder "debug"}/lib/debug";
+  KMODDIR = "${placeholder "out"}/kernel";
+  KERN_DEBUGDIR = "${placeholder "debug"}/lib/debug";
   KERN_DEBUGDIR_KODIR = "${KERN_DEBUGDIR}/kernel";
   KERN_DEBUGDIR_KMODDIR = "${KERN_DEBUGDIR}/kernel";
 
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/nvidia-libs.nix b/pkgs/os-specific/bsd/freebsd/pkgs/nvidia-libs.nix
index 2f541a0150f8..ce97c4844fc4 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/nvidia-libs.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/nvidia-libs.nix
@@ -38,11 +38,11 @@ mkDerivation {
     libx11
   ];
 
-  env.LOCALBASE = "${builtins.placeholder "out"}";
-  env.VKICD_PATH = "${builtins.placeholder "out"}/share/vulkan/icd.d";
-  env.VKLAYERS_PATH = "${builtins.placeholder "out"}/share/vulkan/implicit_layer.d";
-  env.EGL_GLVND_JSON_PATH = "${builtins.placeholder "out"}/share/glvnd/egl_vendor.d";
-  env.EGL_EXTERNAL_PLATFORM_JSON_PATH = "${builtins.placeholder "out"}/share/egl/egl_external_platform.d";
+  env.LOCALBASE = "${placeholder "out"}";
+  env.VKICD_PATH = "${placeholder "out"}/share/vulkan/icd.d";
+  env.VKLAYERS_PATH = "${placeholder "out"}/share/vulkan/implicit_layer.d";
+  env.EGL_GLVND_JSON_PATH = "${placeholder "out"}/share/glvnd/egl_vendor.d";
+  env.EGL_EXTERNAL_PLATFORM_JSON_PATH = "${placeholder "out"}/share/egl/egl_external_platform.d";
 
   postPatch = ''
     substituteInPlace lib/libGLX_nvidia/Makefile \
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/nvidia-nvml.nix b/pkgs/os-specific/bsd/freebsd/pkgs/nvidia-nvml.nix
index eaf0dbda7e04..9f27b68f7886 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/nvidia-nvml.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/nvidia-nvml.nix
@@ -17,7 +17,7 @@ mkDerivation {
   runtimeDependencies = [ nvidia-libs ];
   buildInputs = [ nvidia-libs ];
 
-  env.LOCALBASE = "${builtins.placeholder "out"}";
+  env.LOCALBASE = "${placeholder "out"}";
 
   dontBuild = true;
   installPhase = ''
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/nvidia-x11.nix b/pkgs/os-specific/bsd/freebsd/pkgs/nvidia-x11.nix
index 84243e4b7a11..459dbe37d6e7 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/nvidia-x11.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/nvidia-x11.nix
@@ -18,7 +18,7 @@ mkDerivation {
     nvidia-libs
   ];
 
-  env.LOCALBASE = "${builtins.placeholder "out"}";
+  env.LOCALBASE = "${placeholder "out"}";
 
   dontBuild = true;
   installPhase = ''
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/uathload.nix b/pkgs/os-specific/bsd/freebsd/pkgs/uathload.nix
index b6a9d3ed1407..187941131dad 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/uathload.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/uathload.nix
@@ -15,6 +15,6 @@ mkDerivation {
     bintrans
   ];
   postPatch = ''
-    substituteInPlace usr.sbin/uathload/uathload.c --replace-fail _PATH_FIRMWARE '"${builtins.placeholder "out"}/share/firmware"'
+    substituteInPlace usr.sbin/uathload/uathload.c --replace-fail _PATH_FIRMWARE '"${placeholder "out"}/share/firmware"'
   '';
 }
diff --git a/pkgs/os-specific/linux/firmware/ath9k/default.nix b/pkgs/os-specific/linux/firmware/ath9k/default.nix
index 08569929b794..dd1a55a6bc9e 100644
--- a/pkgs/os-specific/linux/firmware/ath9k/default.nix
+++ b/pkgs/os-specific/linux/firmware/ath9k/default.nix
@@ -71,7 +71,6 @@ stdenv.mkDerivation (finalAttrs: {
         listToAttrs
         pipe
         ;
-      inherit (builtins) map;
       urls-and-hashes = import (./. + "/urls-and-hashes-${finalAttrs.version}.nix");
       make-links =
         pipe
