From: "Leona Maroni" <lm@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/19] nixos/knot-resolver: init
Date: Sat, 06 Dec 2025 00:13:55 +0000
Message-ID: <468271.patch.54d795123f58@nixpkgs.nixlore.dev>
In-Reply-To: <468271@nixpkgs.nixlore.dev>
References: <468271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468271/commits/54d795123f587c9ba05a4ffeaef8e0385d30247d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We decided to split the NixOS modules for knot-resolver 5 and 6. For >=6
we also go forward with the (now standard) name knot-resolver.
This change also adds a warning to services.kresd if users try to use it
with a knot-resolver 6 package.

Co-Authored-By: Vladimír Čunát <v@cunat.cz>
(cherry picked from commit fd66108af069817c76061218f6791289a7607b75)
---
 .../manual/release-notes/rl-2605.section.md   |   2 +-
 nixos/modules/module-list.nix                 |   1 +
 .../services/networking/knot-resolver.nix     | 153 ++++++++++++++++++
 nixos/modules/services/networking/kresd.nix   |   6 +-
 pkgs/by-name/kn/knot-resolver_6/package.nix   |   1 +
 5 files changed, 161 insertions(+), 2 deletions(-)
 create mode 100644 nixos/modules/services/networking/knot-resolver.nix

diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
index 645fd1e4771d..24680dee851a 100644
--- a/nixos/doc/manual/release-notes/rl-2605.section.md
+++ b/nixos/doc/manual/release-notes/rl-2605.section.md
@@ -10,7 +10,7 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
-- Create the first release note entry in this section!
+- [knot-resolver](https://www.knot-resolver.cz/) in version 6. Available as `services.knot-resolver`. A module for knot-resolver 5 was already available as `services.kresd`.
 
 ## Backward Incompatibilities {#sec-release-26.05-incompatibilities}
 
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 50323f0dd888..28b48a79eeed 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1228,6 +1228,7 @@
   ./services/networking/keepalived/default.nix
   ./services/networking/keybase.nix
   ./services/networking/kismet.nix
+  ./services/networking/knot-resolver.nix
   ./services/networking/knot.nix
   ./services/networking/kresd.nix
   ./services/networking/lambdabot.nix
diff --git a/nixos/modules/services/networking/knot-resolver.nix b/nixos/modules/services/networking/knot-resolver.nix
new file mode 100644
index 000000000000..f669aa3db383
--- /dev/null
+++ b/nixos/modules/services/networking/knot-resolver.nix
@@ -0,0 +1,153 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.knot-resolver;
+  # pkgs.writers.yaml_1_1.generate with additional kresctl validate
+  configFile =
+    pkgs.runCommandLocal "knot-resolver.yaml"
+      {
+        nativeBuildInputs = [ pkgs.remarshal_0_17 ];
+        value = builtins.toJSON cfg.settings;
+        passAsFile = [ "value" ];
+      }
+      ''
+        json2yaml "$valuePath" "$out"
+        ${cfg.managerPackage}/bin/kresctl validate "$out"
+      '';
+in
+{
+  meta.maintainers = [
+    lib.maintainers.vcunat # upstream developer
+  ]
+  ++ lib.teams.flyingcircus.members;
+
+  ###### interface
+  options.services.knot-resolver = {
+    enable = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = ''
+        Whether to enable knot-resolver (version 6) domain name server.
+        DNSSEC validation is turned on by default.
+        If you want to use knot-resolver 5, please use services.kresd.
+      '';
+    };
+    package = lib.mkPackageOption pkgs "knot-resolver_6" {
+      example = "knot-resolver_6.override { extraFeatures = true; }";
+    };
+    managerPackage = lib.mkPackageOption pkgs "knot-resolver-manager_6" { };
+    settings = lib.mkOption {
+      type = lib.types.submodule {
+        freeformType = (pkgs.formats.yaml { }).type;
+        options = {
+          network.listen = lib.mkOption {
+            type = lib.types.listOf (
+              lib.types.submodule {
+                freeformType = (pkgs.formats.yaml { }).type;
+              }
+            );
+            description = "List of interfaces to listen to and its configuration.";
+            default = [
+              {
+                interface = [ "127.0.0.1" ];
+                kind = "dns";
+                freebind = false;
+              }
+            ]
+            ++ lib.optionals config.networking.enableIPv6 [
+              {
+                interface = [ "::1" ];
+                kind = "dns";
+                freebind = false;
+              }
+            ];
+            defaultText = lib.literalExpression ''
+              [
+                {
+                  interface = [ "127.0.0.1" ];
+                  kind = "dns";
+                  freebind = false;
+                }
+              ]
+              ++ lib.optionals config.networking.enableIPv6 [
+                {
+                  interface = [ "::1" ];
+                  kind = "dns";
+                  freebind = false;
+                }
+               ];
+            '';
+          };
+          workers = lib.mkOption {
+            type = lib.types.oneOf [
+              (lib.types.enum [ "auto" ])
+              lib.types.ints.unsigned
+            ];
+            default = 1;
+            description = ''
+              The number of running kresd (Knot Resolver daemon) workers. If set to 'auto', it is equal to number of CPUs available.
+            '';
+          };
+        };
+      };
+      default = { };
+      description = ''
+        Nix-based (RFC 42) configuration for Knot Resolver.
+        For configuration reference (described as YAML) see
+        <https://www.knot-resolver.cz/documentation/latest/config-overview.html>
+      '';
+    };
+  };
+
+  ###### implementation
+  config = lib.mkIf cfg.enable {
+    users.users.knot-resolver = {
+      isSystemUser = true;
+      group = "knot-resolver";
+      description = "Knot-resolver daemon user";
+    };
+    users.groups.knot-resolver = { };
+    networking.resolvconf.useLocalResolver = lib.mkDefault true;
+    assertions = lib.optionals (lib.versions.major cfg.package.version == 5) [
+      "services.knot-resolver only works with knot-resolver 6 or later. Please use services.kresd for knot-resolver 5."
+    ];
+
+    environment = {
+      etc."knot-resolver/config.yaml".source = configFile;
+      systemPackages = [
+        # We just avoid including the other binaries, e.g. supervisorctl.
+        (pkgs.runCommandLocal "knot-resolver-cmds" { } ''
+          mkdir -p "$out/bin"
+          ln -s '${cfg.managerPackage}/bin/kresctl' "$out/bin/"
+        '')
+      ];
+    };
+
+    systemd.packages = [ cfg.package ]; # the unit gets patched a bit just below
+    systemd.services."knot-resolver" = {
+      wantedBy = [ "multi-user.target" ];
+      path = [ (lib.getBin cfg.package) ];
+      stopIfChanged = false;
+      reloadTriggers = [
+        configFile
+      ];
+      serviceConfig = {
+        ExecStart = "${cfg.managerPackage}/bin/knot-resolver";
+        ExecReload = "${cfg.managerPackage}/bin/kresctl reload";
+
+        StateDirectory = "knot-resolver";
+        StateDirectoryMode = "0770";
+
+        RuntimeDirectory = "knot-resolver";
+        RuntimeDirectoryMode = "0770";
+
+        CacheDirectory = "knot-resolver";
+        CacheDirectoryMode = "0770";
+      };
+    };
+  };
+}
diff --git a/nixos/modules/services/networking/kresd.nix b/nixos/modules/services/networking/kresd.nix
index f3cf1947d32e..88f6526d19d7 100644
--- a/nixos/modules/services/networking/kresd.nix
+++ b/nixos/modules/services/networking/kresd.nix
@@ -66,9 +66,10 @@ in
       type = lib.types.bool;
       default = false;
       description = ''
-        Whether to enable knot-resolver domain name server.
+        Whether to enable knot-resolver (version 5) domain name server.
         DNSSEC validation is turned on by default.
         You can run `kresd-cli 1` and give commands interactively to kresd@1.service.
+        If you want to user knot-resolver 6, please use services.knot-resolver.
       '';
     };
     package = lib.mkPackageOption pkgs "knot-resolver_5" {
@@ -134,6 +135,9 @@ in
 
   ###### implementation
   config = lib.mkIf cfg.enable {
+    assertions = lib.optionals (lib.versions.major cfg.package.version > 5) [
+      "services.kresd only works with knot-resolver 5. Please use services.knot-resolver for knot-resolver 6 and newer."
+    ];
     environment = {
       etc."knot-resolver/kresd.conf".source = configFile; # not required
       systemPackages = [
diff --git a/pkgs/by-name/kn/knot-resolver_6/package.nix b/pkgs/by-name/kn/knot-resolver_6/package.nix
index 2215d7a597fc..21fa65aab9fa 100644
--- a/pkgs/by-name/kn/knot-resolver_6/package.nix
+++ b/pkgs/by-name/kn/knot-resolver_6/package.nix
@@ -146,6 +146,7 @@ let
       maintainers = [
         maintainers.vcunat # upstream developer
       ];
+      teams = [ teams.flyingcircus ];
       mainProgram = "kresd";
     };
   });
