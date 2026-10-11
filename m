From: "Gabriel Santos" <gabrielsantosdesouza@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/fourget: init
Date: Sun, 11 Oct 2026 17:51:16 +0000
Message-ID: <572902.patch.f534776d31ff@nixpkgs.nixlore.dev>
In-Reply-To: <572902@nixpkgs.nixlore.dev>
References: <572902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572902/commits/f534776d31ff3e00afb63a70eb923e963a8e6375
X-GitHub-Login: gs-101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (Gemini 3.8 Flash)
---
 .../manual/release-notes/rl-2611.section.md   |   4 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/web-apps/fourget.nix   | 228 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   2 +
 nixos/tests/fourget.nix                       |  60 +++++
 pkgs/by-name/_4/_4get/package.nix             |   5 +
 6 files changed, 300 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/fourget.nix
 create mode 100644 nixos/tests/fourget.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index e855f9077971..940a10cf741c 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -26,6 +26,10 @@
 
 - [openbao-agent](https://openbao.org/docs/agent-and-proxy/agent/), a client daemon that authenticates to OpenBao and renders secrets to files via templates. Available as [services.openbao-agent](#opt-services.openbao-agent.instances).
 
+- [4get](https://git.lolcat.ca/lolcat/4get), a privacy-respecting metasearch
+  engine, is available through
+  [services.fourget](#opt-services.fourget.enable).
+
 - [Portmaster](https://safing.io/portmaster/), a privacy-focused application
   firewall, is available through
   [services.portmaster](#opt-services.portmaster.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 2b0ad3963f2a..d124b1a9927d 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1721,6 +1721,7 @@
   ./services/web-apps/flame.nix
   ./services/web-apps/flarum.nix
   ./services/web-apps/fluidd.nix
+  ./services/web-apps/fourget.nix
   ./services/web-apps/freescout.nix
   ./services/web-apps/freshrss.nix
   ./services/web-apps/froide-govplan.nix
diff --git a/nixos/modules/services/web-apps/fourget.nix b/nixos/modules/services/web-apps/fourget.nix
new file mode 100644
index 000000000000..58fee34fd608
--- /dev/null
+++ b/nixos/modules/services/web-apps/fourget.nix
@@ -0,0 +1,228 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  inherit (lib)
+    concatMapStringsSep
+    concatStringsSep
+    escape
+    literalExpression
+    mapAttrsToList
+    mkAliasOptionModule
+    mkDefault
+    mkEnableOption
+    mkIf
+    mkOption
+    mkPackageOption
+    types
+    ;
+
+  cfg = config.services.fourget;
+
+  toPhpVal =
+    v:
+    if builtins.isNull v then
+      "null"
+    else if builtins.isBool v then
+      (if v then "true" else "false")
+    else if builtins.isInt v then
+      toString v
+    else if builtins.isString v then
+      "\"${escape [ "\"" "\\" ] v}\""
+    else if builtins.isList v then
+      "[ " + (concatMapStringsSep ", " toPhpVal v) + " ]"
+    else if builtins.isAttrs v then
+      "[ " + (concatStringsSep ", " (mapAttrsToList (k: val: "\"${k}\" => " + toPhpVal val) v)) + " ]"
+    else
+      toString v;
+
+  configContent = ''
+    <?php
+    if (!class_exists("default_config")) {
+        require_once "${cfg.package}/data/config.default.php";
+    }
+
+    class config extends default_config {
+    ${concatStringsSep "\n" (
+      mapAttrsToList (name: value: "  const ${name} = ${toPhpVal value};") cfg.settings
+    )}
+    }
+
+    ${cfg.extraConfig}
+  '';
+
+  configFile = pkgs.writeText "fourget-config.php" configContent;
+
+  servedRoot = pkgs.runCommand "fourget-served-root" { } ''
+    mkdir -p $out
+    cp --reflink=auto --no-preserve=mode -r ${cfg.package}/* $out/
+
+    rm -rf $out/icons
+    ln -sf ${cfg.stateDir}/icons $out/icons
+
+    mkdir -p $out/data
+    rm -rf $out/data/sessions
+    ln -sf ${cfg.stateDir}/sessions $out/data/sessions
+  '';
+
+  phpPackage = cfg.phpPackage.withExtensions (
+    { all, ... }: with all;
+    [
+      imagick
+      apcu
+    ]
+  );
+in
+{
+  imports = [
+    (mkAliasOptionModule [ "services" "_4get" ] [ "services" "fourget" ])
+  ];
+
+  options.services.fourget = {
+    enable = mkEnableOption "4get, a privacy-respecting metasearch engine";
+
+    package = mkPackageOption pkgs "_4get" { };
+
+    finalPackage = mkOption {
+      type = types.package;
+      default = servedRoot;
+      defaultText = literalExpression "servedRoot";
+      readOnly = true;
+      description = ''
+        The finalized 4get root package containing the web application source
+        with symlinks to the state directory.
+      '';
+    };
+
+    stateDir = mkOption {
+      type = types.path;
+      default = "/var/lib/fourget";
+      description = ''
+        State directory for 4get, storing cached icons and session databases.
+      '';
+    };
+
+    user = mkOption {
+      type = types.str;
+      default = "fourget";
+      description = "User account under which fourget runs.";
+    };
+
+    group = mkOption {
+      type = types.str;
+      default = "fourget";
+      description = "Group account under which fourget runs.";
+    };
+
+    settings = mkOption {
+      type = types.submodule {
+        freeformType = types.attrsOf types.anything;
+        options = {
+          SERVER_NAME = mkOption {
+            type = types.str;
+            default = "4get";
+            description = "Server name displayed on pages.";
+          };
+
+          DEFAULT_THEME = mkOption {
+            type = types.str;
+            default = "Dark";
+            description = "Default theme to use.";
+          };
+        };
+      };
+      default = { };
+      description = ''
+        Configuration constants for 4get. These override the default values in
+        <filename>data/config.php</filename>.
+      '';
+    };
+
+    extraConfig = mkOption {
+      type = types.lines;
+      default = "";
+      description = ''
+        Extra PHP code appended to the 4get configuration file.
+      '';
+    };
+
+    enableCurlImpersonate = mkOption {
+      type = types.bool;
+      default = true;
+      description = ''
+        Whether to load curl-impersonate in PHP-FPM to bypass browser integrity
+        checks on certain search engines.
+      '';
+    };
+
+    phpPackage = mkPackageOption pkgs "php" { };
+
+    poolConfig = mkOption {
+      type = types.attrsOf types.anything;
+      default = { };
+      description = ''
+        Extra configuration options for the 4get PHP-FPM pool.
+      '';
+    };
+  };
+
+  config = mkIf cfg.enable {
+    services.phpfpm.pools.fourget = {
+      inherit (cfg) user group;
+      inherit phpPackage;
+      phpEnv = {
+        FOURGET_CONFIG = "${configFile}";
+      }
+      // lib.optionalAttrs cfg.enableCurlImpersonate {
+        LD_PRELOAD = "${pkgs.curl-impersonate}/lib/libcurl-impersonate.so";
+        CURL_IMPERSONATE = "firefox117";
+      };
+      settings = {
+        "listen.owner" = mkDefault (
+          if config.services.nginx.enable then
+            config.services.nginx.user
+          else if config.services.caddy.enable then
+            config.services.caddy.user
+          else
+            cfg.user
+        );
+        "listen.group" = mkDefault (
+          if config.services.nginx.enable then
+            config.services.nginx.group
+          else if config.services.caddy.enable then
+            config.services.caddy.group
+          else
+            cfg.group
+        );
+        "listen.mode" = mkDefault "0660";
+        "chdir" = "${servedRoot}";
+        "pm" = mkDefault "dynamic";
+        "pm.max_children" = mkDefault 32;
+        "pm.start_servers" = mkDefault 2;
+        "pm.min_spare_servers" = mkDefault 1;
+        "pm.max_spare_servers" = mkDefault 4;
+      }
+      // cfg.poolConfig;
+    };
+
+    systemd.tmpfiles.rules = [
+      "d ${cfg.stateDir} 0755 ${cfg.user} ${cfg.group} - -"
+      "d ${cfg.stateDir}/icons 0755 ${cfg.user} ${cfg.group} - -"
+      "d ${cfg.stateDir}/sessions 0700 ${cfg.user} ${cfg.group} - -"
+    ];
+
+    users.users.${cfg.user} = {
+      isSystemUser = true;
+      group = cfg.group;
+      description = "4get service user";
+      home = cfg.stateDir;
+    };
+
+    users.groups.${cfg.group} = { };
+  };
+
+  meta.maintainers = with lib.maintainers; [ gs-101 ];
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 8d9789c14c29..dfad2f80f5b7 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -231,6 +231,7 @@ in
   # NixOS vm tests and non-vm unit tests
 
   # keep-sorted start case=no numeric=no block=yes
+
   _3proxy = runTest ./3proxy.nix;
   aaaaxy = runTest ./aaaaxy.nix;
   accountsservice = runTest ./accountsservice.nix;
@@ -703,6 +704,7 @@ in
     inherit runTest;
     forgejoPackage = pkgsLinux.forgejo-lts;
   };
+  fourget = runTest ./fourget.nix;
   freescout = import ./freescout {
     inherit runTest;
   };
diff --git a/nixos/tests/fourget.nix b/nixos/tests/fourget.nix
new file mode 100644
index 000000000000..f06c4d173ae4
--- /dev/null
+++ b/nixos/tests/fourget.nix
@@ -0,0 +1,60 @@
+{ lib, ... }:
+
+{
+  name = "fourget";
+  meta.maintainers = with lib.maintainers; [ gs-101 ];
+
+  nodes.machine =
+    { config, pkgs, ... }:
+    let
+      cfg = config.services.fourget;
+    in
+    {
+      services.fourget = {
+        enable = true;
+        settings = {
+          SERVER_NAME = "Test 4get";
+        };
+      };
+
+      services.nginx = {
+        enable = true;
+        virtualHosts.localhost = {
+          root = "${cfg.finalPackage}";
+          locations = {
+            "/" = {
+              tryFiles = "$uri @php";
+            };
+            "@php" = {
+              extraConfig = ''
+                try_files $uri.php $uri/index.php =404;
+                fastcgi_pass unix:${config.services.phpfpm.pools.fourget.socket};
+                fastcgi_index index.php;
+                include ${config.services.nginx.package}/conf/fastcgi.conf;
+                fastcgi_intercept_errors on;
+              '';
+            };
+            "~* ^(/[a-zA-Z0-9_/-]+)\\.php$" = {
+              extraConfig = ''
+                return 301 $1;
+              '';
+            };
+          };
+        };
+      };
+    };
+
+  testScript = ''
+    machine.wait_for_unit("phpfpm-fourget.service")
+    machine.wait_for_unit("nginx.service")
+    machine.wait_for_open_port(80)
+
+    # Check home page
+    response = machine.succeed("curl -fsSL http://localhost/")
+    assert "Test 4get" in response
+
+    # Check about page
+    about = machine.succeed("curl -fsSL http://localhost/about")
+    assert "Test 4get" in about
+  '';
+}
diff --git a/pkgs/by-name/_4/_4get/package.nix b/pkgs/by-name/_4/_4get/package.nix
index 2817351582b0..ccb29f276131 100644
--- a/pkgs/by-name/_4/_4get/package.nix
+++ b/pkgs/by-name/_4/_4get/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenvNoCC,
   fetchFromGitea,
+  nixosTests,
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
@@ -52,6 +53,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  passthru.tests = {
+    inherit (nixosTests) fourget;
+  };
+
   meta = {
     description = "Privacy-respecting proxy search engine";
     homepage = "https://git.lolcat.ca/lolcat/4get";
