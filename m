From: "Brian McKenna" <brian@brianmckenna.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keycloak: move build step to make derivation reproducible
Date: Fri, 26 Sep 2025 22:40:36 +0000
Message-ID: <446474.patch.8d72175e6c4f@nixpkgs.nixlore.dev>
In-Reply-To: <446474@nixpkgs.nixlore.dev>
References: <446474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446474/commits/8d72175e6c4fc9e333e8e146b865b5c0949ce660
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build phase was used to do a Quarkus optimisation by caching the
configuration and plugins. Sadly, this re-runs the Hibernate ORM
bytecode generation which uses random strings. It also generates a
properties file with a date in it.

So I've moved the build to the service. It now uses a systemd
StateDirectory to put the generated JAR files and everything else is
linked together into the existing KC_HOME_DIR.

I have tested that Keycloak now starts from scratch, and only rebuilds
when configuration changes.

This fixes both #445665 and #445902
---
 nixos/modules/services/web-apps/keycloak.nix | 51 ++++++++++++++------
 pkgs/by-name/ke/keycloak/config_vars.patch   | 11 +++--
 pkgs/by-name/ke/keycloak/package.nix         | 40 ---------------
 3 files changed, 43 insertions(+), 59 deletions(-)

diff --git a/nixos/modules/services/web-apps/keycloak.nix b/nixos/modules/services/web-apps/keycloak.nix
index 8501c2e874ef..b93c81d24d12 100644
--- a/nixos/modules/services/web-apps/keycloak.nix
+++ b/nixos/modules/services/web-apps/keycloak.nix
@@ -461,7 +461,7 @@ in
         }
 
         mkdir -p "$out"
-        for theme in ${keycloakBuild}/themes/*; do
+        for theme in ${cfg.package}/themes/*; do
           if [ -d "$theme" ]; then
             linkTheme "$theme" "$(basename "$theme")"
           fi
@@ -500,16 +500,24 @@ in
         ]
       )) cfg.settings;
       confFile = pkgs.writeText "keycloak.conf" (keycloakConfig filteredConfig);
-      keycloakBuild = cfg.package.override {
-        inherit confFile;
-        plugins =
-          cfg.package.enabledPlugins
-          ++ cfg.plugins
-          ++ (with cfg.package.plugins; [
-            quarkus-systemd-notify
-            quarkus-systemd-notify-deployment
-          ]);
-      };
+      providers =
+        pkgs.runCommand "keycloak-providers"
+          {
+            plugins = cfg.plugins ++ [
+              cfg.package.plugins.quarkus-systemd-notify
+              cfg.package.plugins.quarkus-systemd-notify-deployment
+            ];
+          }
+          ''
+            mkdir $out
+            for i in $plugins; do
+              if [ -d $i ]; then
+                ${pkgs.lndir}/bin/lndir -silent $i $out
+              else
+                ln -s $i $out/
+              fi
+            done
+          '';
     in
     mkIf cfg.enable {
       assertions = [
@@ -555,7 +563,7 @@ in
         }
       ];
 
-      environment.systemPackages = [ keycloakBuild ];
+      environment.systemPackages = [ cfg.package ];
 
       services.keycloak.settings =
         let
@@ -710,7 +718,7 @@ in
           bindsTo = databaseServices;
           wantedBy = [ "multi-user.target" ];
           path = with pkgs; [
-            keycloakBuild
+            cfg.package
             openssl
             replace-secret
           ];
@@ -734,6 +742,8 @@ in
             DynamicUser = true;
             RuntimeDirectory = "keycloak";
             RuntimeDirectoryMode = "0700";
+            StateDirectory = "keycloak";
+            StateDirectoryMode = "0700";
             AmbientCapabilities = "CAP_NET_BIND_SERVICE";
             Type = "notify"; # Requires quarkus-systemd-notify plugin
             NotifyAccess = "all";
@@ -745,8 +755,6 @@ in
             umask u=rwx,g=,o=
 
             ln -s ${themesBundle} /run/keycloak/themes
-            ln -s ${keycloakBuild}/providers /run/keycloak/
-            ln -s ${keycloakBuild}/lib /run/keycloak/
 
             install -D -m 0600 ${confFile} /run/keycloak/conf/keycloak.conf
 
@@ -757,13 +765,24 @@ in
             # sequences.
             sed -i '/db-/ s|\\|\\\\|g' /run/keycloak/conf/keycloak.conf
 
+            # The Keycloak build phase changes Quarkus JAR files.
+            # Only copy them in if they don't initially exist.
+            mkdir -p /var/lib/keycloak/lib
+            cp --no-preserve=all --update=none -r ${pkgs.keycloak}/lib/quarkus* /var/lib/keycloak/lib/
+            ln -sf ${pkgs.keycloak}/lib/{app,lib} /var/lib/keycloak/lib/
+
+            # providers and lib/quarkus need to be in the home directory AND the lib directory
+            ln -sf ${providers} /run/keycloak/providers
+            ln -snf ${providers} /var/lib/keycloak/providers
+            ln -snf /var/lib/keycloak/lib /run/keycloak/lib
+
           ''
           + optionalString (cfg.sslCertificate != null && cfg.sslCertificateKey != null) ''
             mkdir -p /run/keycloak/ssl
             cp "$CREDENTIALS_DIRECTORY"/ssl_{cert,key} /run/keycloak/ssl/
           ''
           + ''
-            kc.sh --verbose start --optimized ${lib.optionalString (cfg.realmFiles != [ ]) "--import-realm"}
+            kc.sh --verbose start ${lib.optionalString (cfg.realmFiles != [ ]) "--import-realm"}
           '';
           enableStrictShellChecks = true;
         };
diff --git a/pkgs/by-name/ke/keycloak/config_vars.patch b/pkgs/by-name/ke/keycloak/config_vars.patch
index be2d54790c2b..2c77fc327f80 100644
--- a/pkgs/by-name/ke/keycloak/config_vars.patch
+++ b/pkgs/by-name/ke/keycloak/config_vars.patch
@@ -1,8 +1,8 @@
 diff --git a/quarkus/dist/src/main/content/bin/kc.sh b/quarkus/dist/src/main/content/bin/kc.sh
-index d7be862cde..16f9aa78e0 100644
+index 9a6e62e2dd..8faa4bd1f8 100644
 --- a/bin/kc.sh
 +++ b/bin/kc.sh
-@@ -32,8 +32,8 @@ abs_path () {
+@@ -34,12 +34,12 @@ abs_path () {
    fi
  }
  
@@ -11,5 +11,10 @@ index d7be862cde..16f9aa78e0 100644
 +SERVER_OPTS="-Dkc.home.dir=$KC_HOME_DIR"
 +SERVER_OPTS="$SERVER_OPTS -Djboss.server.config.dir=$KC_CONF_DIR"
  SERVER_OPTS="$SERVER_OPTS -Djava.util.logging.manager=org.jboss.logmanager.LogManager"
+ SERVER_OPTS="$SERVER_OPTS -Dpicocli.disable.closures=true"
  SERVER_OPTS="$SERVER_OPTS -Dquarkus-log-max-startup-records=10000"
- CLASSPATH_OPTS="'$(abs_path "../lib/quarkus-run.jar"):$(abs_path "../lib/bootstrap/*")'"
+-CLASSPATH_OPTS="'$(abs_path "../lib/quarkus-run.jar")'"
++CLASSPATH_OPTS="'$KC_HOME_DIR/lib/quarkus-run.jar'"
+ 
+ DEBUG_MODE="${DEBUG:-false}"
+ DEBUG_PORT="${DEBUG_PORT:-8787}"
diff --git a/pkgs/by-name/ke/keycloak/package.nix b/pkgs/by-name/ke/keycloak/package.nix
index 6bca672d32fd..e810820f0e3f 100644
--- a/pkgs/by-name/ke/keycloak/package.nix
+++ b/pkgs/by-name/ke/keycloak/package.nix
@@ -6,22 +6,8 @@
   jre_headless,
   nixosTests,
   callPackage,
-  confFile ? null,
-  plugins ? [ ],
-  extraFeatures ? [ ],
-  disabledFeatures ? [ ],
 }:
 
-let
-  featuresSubcommand = ''
-    ${
-      lib.optionalString (extraFeatures != [ ]) "--features=${lib.concatStringsSep "," extraFeatures}"
-    } \
-    ${lib.optionalString (
-      disabledFeatures != [ ]
-    ) "--features-disabled=${lib.concatStringsSep "," disabledFeatures}"}
-  '';
-in
 stdenv.mkDerivation (finalAttrs: {
   pname = "keycloak";
   version = "26.3.4";
@@ -42,31 +28,6 @@ stdenv.mkDerivation (finalAttrs: {
     ./config_vars.patch
   ];
 
-  buildPhase = ''
-    runHook preBuild
-  ''
-  + lib.optionalString (confFile != null) ''
-    install -m 0600 ${confFile} conf/keycloak.conf
-  ''
-  + ''
-    install_plugin() {
-      if [ -d "$1" ]; then
-        find "$1" -type f \( -iname \*.ear -o -iname \*.jar \) -exec install -p -m 0500 "{}" "providers/" \;
-      else
-        install -p -m 0500 "$1" "providers/"
-      fi
-    }
-    ${lib.concatMapStringsSep "\n" (pl: "install_plugin ${lib.escapeShellArg pl}") plugins}
-  ''
-  + ''
-    patchShebangs bin/kc.sh
-    export KC_HOME_DIR=$(pwd)
-    export KC_CONF_DIR=$(pwd)/conf
-    bin/kc.sh build ${featuresSubcommand}
-
-    runHook postBuild
-  '';
-
   installPhase = ''
     runHook preInstall
 
@@ -87,7 +48,6 @@ stdenv.mkDerivation (finalAttrs: {
   passthru = {
     tests = nixosTests.keycloak;
     plugins = callPackage ./all-plugins.nix { };
-    enabledPlugins = plugins;
   };
 
   meta = {
