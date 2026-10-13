From: "Leona Maroni" <lm@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/varnish: drop as package removed
Date: Tue, 13 Oct 2026 06:27:27 +0000
Message-ID: <573506.patch.8aef46b98d6a@nixpkgs.nixlore.dev>
In-Reply-To: <573506@nixpkgs.nixlore.dev>
References: <573506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573506/commits/8aef46b98d6ad8671f2dbb34dfa73ad827207393
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Varnish 8.0 is EOL, we switched to vinyl-cache
---
 .../manual/release-notes/rl-2605.section.md   |   2 +-
 nixos/modules/module-list.nix                 |   1 -
 .../services/web-servers/varnish/default.nix  | 245 ------------------
 nixos/tests/all-tests.nix                     |   4 -
 nixos/tests/varnish.nix                       | 110 --------
 5 files changed, 1 insertion(+), 361 deletions(-)
 delete mode 100644 nixos/modules/services/web-servers/varnish/default.nix
 delete mode 100644 nixos/tests/varnish.nix

diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
index 7552ce53787e..d954a3be06ec 100644
--- a/nixos/doc/manual/release-notes/rl-2605.section.md
+++ b/nixos/doc/manual/release-notes/rl-2605.section.md
@@ -88,7 +88,7 @@
 
 - [reaction](https://reaction.ppom.me/), a daemon that scans program outputs for repeated patterns, and takes action. A common usage is to scan ssh and webserver logs, and to ban hosts that cause multiple authentication errors. A modern alternative to fail2ban. Available as [services.reaction](#opt-services.reaction.enable).
 
-- [vinyl-cache](https://vinyl-cache.org) as the Varnish Cache project renamed itself. Available as [services.vinyl-cache](#opt-services.vinyl-cache.enable). To aid the migration, the old [services.varnish](#opt-services.varnish.enable) module is still available.
+- [vinyl-cache](https://vinyl-cache.org) as the Varnish Cache project renamed itself. Available as [services.vinyl-cache](#opt-services.vinyl-cache.enable). To aid the migration, the old services.varnish module is still available.
 
 - [papra](https://papra.app/), an open-source document management platform designed to help you organize, secure, and archive your files effortlessly. Available as [services.papra](#opt-services.papra.enable).
 
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 7d7eed6a7293..78a0a0724ef4 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1925,7 +1925,6 @@
   ./services/web-servers/tusd.nix
   ./services/web-servers/unit/default.nix
   ./services/web-servers/uwsgi.nix
-  ./services/web-servers/varnish/default.nix
   ./services/web-servers/vinyl-cache/default.nix
   ./services/x11/clight.nix
   ./services/x11/colord.nix
diff --git a/nixos/modules/services/web-servers/varnish/default.nix b/nixos/modules/services/web-servers/varnish/default.nix
deleted file mode 100644
index 6529a110df31..000000000000
--- a/nixos/modules/services/web-servers/varnish/default.nix
+++ /dev/null
@@ -1,245 +0,0 @@
-{
-  config,
-  lib,
-  pkgs,
-  ...
-}:
-
-let
-  inherit (lib)
-    types
-    mkOption
-    hasPrefix
-    concatMapStringsSep
-    optionalString
-    concatMap
-    ;
-  inherit (builtins) isNull;
-
-  cfg = config.services.varnish;
-
-  # Varnish has very strong opinions and very complicated code around handling
-  # the stateDir. After a lot of back and forth, we decided that we a)
-  # do not want a configurable option here, as most of the handling depends
-  # on the compile time options. Putting everything into /var/run (RAM backed)
-  # is absolutely recommended by Varnish anyways.
-  stateDir = "/var/run/varnishd";
-
-  # from --help:
-  #   -a [<name>=]address[:port][,proto] # HTTP listen address and port
-  #      [,user=<u>][,group=<g>]   # Can be specified multiple times.
-  #      [,mode=<m>]               #   default: ":80,HTTP"
-  #                                # Proto can be "PROXY" or "HTTP" (default)
-  #                                # user, group and mode set permissions for
-  #                                #   a Unix domain socket.
-  commandLineAddresses =
-    (concatMapStringsSep " " (
-      a:
-      "-a "
-      + optionalString (!isNull a.name) "${a.name}="
-      + a.address
-      + optionalString (!isNull a.port) ":${toString a.port}"
-      + optionalString (!isNull a.proto) ",${a.proto}"
-      + optionalString (!isNull a.user) ",user=${a.user}"
-      + optionalString (!isNull a.group) ",group=${a.group}"
-      + optionalString (!isNull a.mode) ",mode=${a.mode}"
-    ) cfg.listen)
-    + lib.optionalString (!isNull cfg.http_address) " -a ${cfg.http_address}";
-  addressSubmodule = types.submodule {
-    options = {
-      name = mkOption {
-        description = "Name is referenced in logs. If name is not specified, 'a0', 'a1', etc. is used.";
-        default = null;
-        type = with types; nullOr str;
-      };
-      address = mkOption {
-        description = ''
-          If given an IP address, it can be a host name ("localhost"), an IPv4 dotted-quad
-          ("127.0.0.1") or an IPv6  address enclosed in square brackets ("[::1]").
-
-          (VCL4.1 and higher) If given an absolute Path ("/path/to/listen.sock") or "@"
-          followed by the name of an abstract socket ("@myvarnishd") accept connections
-          on a Unix domain socket.
-
-          The user, group and mode sub-arguments may be used to specify the permissions
-          of the socket file. These sub-arguments do not apply to  abstract sockets.
-        '';
-        type = types.str;
-      };
-      port = mkOption {
-        description = "The port to use for IP sockets. If port is not specified, port 80 (http) is used.";
-        default = null;
-        type = with types; nullOr port;
-      };
-      proto = mkOption {
-        description = "PROTO can be 'HTTP' (the default) or 'PROXY'.  Both version 1 and 2 of the proxy protocol can be used.";
-        type = types.enum [
-          "HTTP"
-          "PROXY"
-        ];
-        default = "HTTP";
-      };
-      user = mkOption {
-        description = "User name who owns the socket file.";
-        default = null;
-        type = with lib.types; nullOr str;
-      };
-      group = mkOption {
-        description = "Group name who owns the socket file.";
-        default = null;
-        type = with lib.types; nullOr str;
-      };
-      mode = mkOption {
-        description = "Permission of the socket file (3-digit octal value).";
-        default = null;
-        type = with types; nullOr str;
-      };
-    };
-  };
-  checkedAddressModule = types.addCheck addressSubmodule (
-    m:
-    (
-      if ((hasPrefix "@" m.address) || (hasPrefix "/" m.address)) then
-        # this is a unix socket
-        (m.port != null)
-      else
-      # this is not a path-based unix socket
-      if !(hasPrefix "/" m.address) && (m.group != null) || (m.user != null) || (m.mode != null) then
-        false
-      else
-        true
-    )
-  );
-  commandLine =
-    "-f ${pkgs.writeText "default.vcl" cfg.config}"
-    +
-      lib.optionalString (cfg.extraModules != [ ])
-        " -p vmod_path='${
-           lib.makeSearchPathOutput "lib" "lib/varnish/vmods" ([ cfg.package ] ++ cfg.extraModules)
-         }' -r vmod_path";
-in
-{
-  imports = [
-    (lib.mkRemovedOptionModule [
-      "services"
-      "varnish"
-      "stateDir"
-    ] "The `stateDir` option never was functional or useful. varnish uses compile-time settings.")
-  ];
-
-  options = {
-    services.varnish = {
-      enable = lib.mkEnableOption "Varnish Server";
-
-      enableConfigCheck = lib.mkEnableOption "checking the config during build time" // {
-        default = true;
-      };
-
-      package = lib.mkPackageOption pkgs "varnish" { };
-
-      http_address = lib.mkOption {
-        type = with lib.types; nullOr str;
-        default = null;
-        description = ''
-          HTTP listen address and port.
-        '';
-      };
-
-      listen = lib.mkOption {
-        description = "Accept for client requests on the specified listen addresses.";
-        type = lib.types.listOf checkedAddressModule;
-        defaultText = lib.literalExpression ''[ { address="*"; port=6081; } ]'';
-        default = lib.optional (isNull cfg.http_address) {
-          address = "*";
-          port = 6081;
-        };
-      };
-
-      config = lib.mkOption {
-        type = lib.types.lines;
-        description = ''
-          Verbatim default.vcl configuration.
-        '';
-      };
-
-      extraModules = lib.mkOption {
-        type = lib.types.listOf lib.types.package;
-        default = [ ];
-        example = lib.literalExpression "[ pkgs.varnishPackages.geoip ]";
-        description = ''
-          Varnish modules (except 'std').
-        '';
-      };
-
-      extraCommandLine = lib.mkOption {
-        type = lib.types.str;
-        default = "";
-        example = "-s malloc,256M";
-        description = ''
-          Command line switches for varnishd (run 'varnishd -?' to get list of options)
-        '';
-      };
-    };
-
-  };
-
-  config = lib.mkIf cfg.enable {
-    systemd.services.varnish = {
-      description = "Varnish";
-      wantedBy = [ "multi-user.target" ];
-      after = [ "network.target" ];
-      serviceConfig = {
-        Type = "simple";
-        PermissionsStartOnly = true;
-        ExecStart = "${cfg.package}/sbin/varnishd ${commandLineAddresses} -n ${stateDir} -F ${cfg.extraCommandLine} ${commandLine}";
-        Restart = "always";
-        RestartSec = "5s";
-        User = "varnish";
-        Group = "varnish";
-        RuntimeDirectory = lib.removePrefix "/var/run/" stateDir;
-        AmbientCapabilities = "cap_net_bind_service";
-        NoNewPrivileges = true;
-        LimitNOFILE = 131072;
-        LimitMEMLOCK = "infinity";
-      };
-    };
-
-    environment.systemPackages = [ cfg.package ];
-
-    # check .vcl syntax at compile time (e.g. before nixops deployment)
-    system.checks = lib.mkIf cfg.enableConfigCheck [
-      (pkgs.runCommand "check-varnish-syntax" { } ''
-        ${cfg.package}/bin/varnishd -C ${commandLine} 2> $out || (cat $out; exit 1)
-      '')
-    ];
-
-    assertions =
-      (concatMap (m: [
-        {
-          assertion = (hasPrefix "/" m.address) || (hasPrefix "@" m.address) -> m.port == null;
-          message = "Listen ports must not be specified with UNIX sockets: ${builtins.toJSON m}";
-        }
-        {
-          assertion = !(hasPrefix "/" m.address) -> m.user == null && m.group == null && m.mode == null;
-          message = "Abstract UNIX sockets or IP sockets can not be used with user, group, and mode settings: ${builtins.toJSON m}";
-        }
-      ]) cfg.listen)
-      ++ [
-        {
-          assertion = cfg.package.pname != "vinyl-cache";
-          message = "services.varnish only supports Varnish Cache. Please use services.vinyl-cache.";
-        }
-      ];
-
-    warnings =
-      lib.optional (!isNull cfg.http_address)
-        "The option `services.varnish.http_address` is deprecated. Use `services.varnish.listen` instead.";
-
-    users.users.varnish = {
-      group = "varnish";
-      uid = config.ids.uids.varnish;
-    };
-
-    users.groups.varnish.gid = config.ids.uids.varnish;
-  };
-}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 4e04d0703ac6..2a911516049c 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1995,10 +1995,6 @@ in
     imports = [ ./redis.nix ];
     _module.args.package = pkgs.valkey;
   };
-  varnish80 = runTest {
-    imports = [ ./varnish.nix ];
-    _module.args.package = pkgsLinux.varnish80;
-  };
   vault = runTest ./vault.nix;
   vault-agent = runTest ./vault-agent.nix;
   vault-dev = runTest ./vault-dev.nix;
diff --git a/nixos/tests/varnish.nix b/nixos/tests/varnish.nix
deleted file mode 100644
index 2458fdbf5135..000000000000
--- a/nixos/tests/varnish.nix
+++ /dev/null
@@ -1,110 +0,0 @@
-{ config, package, ... }:
-let
-  pkgs = config.node.pkgs;
-
-  testPath = pkgs.hello;
-
-  # Same stateDir logic as in nixos/modules/services/web-servers/varnish/default.nix
-  stateDir = "/var/run/varnishd";
-in
-{
-  name = "varnish-${package.version}";
-  meta = {
-    maintainers = [ ];
-  };
-
-  nodes = {
-    varnish =
-      {
-        config,
-        pkgs,
-        lib,
-        ...
-      }:
-      {
-        services.nix-serve = {
-          enable = true;
-        };
-        nix.enable = true; # disabled by default. See all-tests.nix / tag(no-nix-by-default)
-
-        services.varnish = {
-          inherit package;
-          enable = true;
-          http_address = "0.0.0.0:81";
-          listen = [
-            {
-              address = "0.0.0.0";
-              port = 80;
-              proto = "HTTP";
-            }
-            {
-              name = "proxyport";
-              address = "0.0.0.0";
-              port = 8080;
-              proto = "PROXY";
-            }
-            {
-              address = "/var/run/varnishd/client.http.sock";
-              user = "varnish";
-              group = "varnish";
-              mode = "660";
-            }
-            { address = "@asdf"; }
-          ];
-          config = ''
-            vcl 4.1;
-
-            backend nix-serve {
-              .host = "127.0.0.1";
-              .port = "${toString config.services.nix-serve.port}";
-            }
-          '';
-        };
-
-        networking.firewall.allowedTCPPorts = [ 80 ];
-        system.extraDependencies = [ testPath ];
-
-        assertions =
-          let
-            cmdline = config.systemd.services.varnish.serviceConfig.ExecStart;
-          in
-          map
-            (pattern: {
-              assertion = lib.hasInfix pattern cmdline;
-              message = "Address argument `${pattern}` missing in commandline `${cmdline}`.";
-            })
-            [
-              " -a 0.0.0.0:80,HTTP "
-              " -a proxyport=0.0.0.0:8080,PROXY "
-              " -a /var/run/varnishd/client.http.sock,HTTP,user=varnish,group=varnish,mode=660 "
-              " -a 0.0.0.0:81 "
-              " -a @asdf,HTTP "
-            ];
-      };
-
-    client =
-      { lib, ... }:
-      {
-        nix.settings = {
-          require-sigs = false;
-          substituters = lib.mkForce [ "http://varnish" ];
-        };
-        nix.enable = true; # disabled by default. See all-tests.nix / tag(no-nix-by-default)
-      };
-  };
-
-  testScript = ''
-    start_all()
-    varnish.wait_for_open_port(80)
-
-
-    client.wait_until_succeeds("curl -f http://varnish/nix-cache-info");
-
-    client.wait_until_succeeds("nix-store -r ${testPath}")
-    client.succeed("${testPath}/bin/hello")
-
-    output = varnish.succeed("varnishadm status")
-    print(output)
-    assert "Child in state running" in output, "Unexpected varnishadm response"
-  '';
-}
