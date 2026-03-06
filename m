From: "cashmere" <cashmere@autistici.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] sshpiper: init at 1.5.3
Date: Fri, 06 Mar 2026 03:50:15 +0000
Message-ID: <497076.patch.836b0d2b7d56@nixpkgs.nixlore.dev>
In-Reply-To: <497076@nixpkgs.nixlore.dev>
References: <497076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497076/commits/836b0d2b7d569b21d79f255dfface6d2f235b5e4
X-GitHub-Login: cashmeredev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |   5 +
 nixos/modules/module-list.nix                 |   1 +
 .../modules/services/networking/sshpiper.nix  | 335 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/sshpiper.nix                      | 108 ++++++
 pkgs/by-name/ss/sshpiper/package.nix          | 100 ++++++
 6 files changed, 550 insertions(+)
 create mode 100644 nixos/modules/services/networking/sshpiper.nix
 create mode 100644 nixos/tests/sshpiper.nix
 create mode 100644 pkgs/by-name/ss/sshpiper/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 3fb6c89bf258..b74ce28faac3 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4432,6 +4432,11 @@
     githubId = 1945;
     name = "Casey Rodarmor";
   };
+  cashmeredev = {
+    github = "cashmeredev";
+    githubId = 126001665;
+    name = "cashmeredev";
+  };
   catap = {
     email = "kirill@korins.ky";
     github = "catap";
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 0e98f50ab6e7..b9e373dc92e3 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1385,6 +1385,7 @@
   ./services/networking/spiped.nix
   ./services/networking/squid.nix
   ./services/networking/ssh/sshd.nix
+  ./services/networking/sshpiper.nix
   ./services/networking/sslh.nix
   ./services/networking/strongswan-swanctl/module.nix
   ./services/networking/strongswan.nix
diff --git a/nixos/modules/services/networking/sshpiper.nix b/nixos/modules/services/networking/sshpiper.nix
new file mode 100644
index 000000000000..1469a3171546
--- /dev/null
+++ b/nixos/modules/services/networking/sshpiper.nix
@@ -0,0 +1,335 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.services.sshpiper;
+
+  stateDir = "/var/lib/sshpiper";
+  authorizedKeysPath = "${stateDir}/authorized_keys";
+  upstreamKeyPath = "${stateDir}/upstream_key";
+
+  fromSubmodule = lib.types.submodule {
+    options = {
+      username = lib.mkOption {
+        type = lib.types.str;
+        description = ''
+          Username to match on the downstream (client) side.
+          Can be a regex pattern when {option}`usernameRegexMatch` is set.
+        '';
+      };
+
+      usernameRegexMatch = lib.mkOption {
+        type = lib.types.bool;
+        default = false;
+        description = ''
+          Whether to interpret {option}`username` as a regular expression.
+          When enabled, capture groups can be referenced in the upstream
+          username with `$0`, `$1`, etc.
+        '';
+      };
+    };
+  };
+
+  toSubmodule = lib.types.submodule {
+    options = {
+      host = lib.mkOption {
+        type = lib.types.str;
+        description = ''
+          Address of the upstream SSH server in `host:port` format.
+        '';
+        example = "127.0.0.1:22";
+      };
+
+      username = lib.mkOption {
+        type = lib.types.str;
+        description = ''
+          Username for the upstream connection. Supports capture group
+          references (`$0`, `$1`, ...) when the corresponding `from` entry
+          uses regex matching.
+        '';
+      };
+
+      ignoreHostkey = lib.mkOption {
+        type = lib.types.bool;
+        default = true;
+        description = ''
+          Whether to skip host key verification for the upstream server.
+        '';
+      };
+    };
+  };
+
+  pipeSubmodule = lib.types.submodule {
+    options = {
+      from = lib.mkOption {
+        type = lib.types.listOf fromSubmodule;
+        description = ''
+          List of downstream matching rules. A connection matches this pipe
+          when any entry in the list matches.
+        '';
+      };
+
+      to = lib.mkOption {
+        type = toSubmodule;
+        description = ''
+          Upstream server to connect to when this pipe matches.
+        '';
+      };
+    };
+  };
+
+  # Build the yaml config, injecting authorized_keys and upstream key paths
+  # into every pipe so users don't have to manage these manually.
+  processedPipes = map (
+    pipe:
+    let
+      fromEntries = map (
+        f:
+        {
+          username = f.username;
+        }
+        // lib.optionalAttrs f.usernameRegexMatch {
+          username_regex_match = true;
+        }
+        // lib.optionalAttrs (cfg.authorizedKeys != [ ]) {
+          authorized_keys = authorizedKeysPath;
+        }
+      ) pipe.from;
+
+      toEntry = {
+        inherit (pipe.to) host username;
+        private_key = upstreamKeyPath;
+      }
+      // lib.optionalAttrs pipe.to.ignoreHostkey {
+        ignore_hostkey = true;
+      };
+    in
+    {
+      from = fromEntries;
+      to = toEntry;
+    }
+  ) cfg.pipes;
+
+  configFile = pkgs.writeText "sshpiper.yaml" (
+    builtins.toJSON {
+      version = "1.0";
+      pipes = processedPipes;
+    }
+  );
+
+  authorizedKeysFile = pkgs.writeText "sshpiper-authorized-keys" (
+    lib.concatStringsSep "\n" cfg.authorizedKeys
+  );
+in
+{
+  options.services.sshpiper = {
+    enable = lib.mkEnableOption "sshpiper, a reverse proxy for SSH";
+
+    package = lib.mkPackageOption pkgs "sshpiper" { };
+
+    address = lib.mkOption {
+      type = lib.types.str;
+      default = "0.0.0.0";
+      description = ''
+        Address for sshpiper to listen on.
+      '';
+    };
+
+    port = lib.mkOption {
+      type = lib.types.port;
+      default = 2222;
+      description = ''
+        Port for sshpiper to listen on.
+      '';
+    };
+
+    openFirewall = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = ''
+        Whether to open the listening port in the firewall.
+      '';
+    };
+
+    logLevel = lib.mkOption {
+      type = lib.types.enum [
+        "trace"
+        "debug"
+        "info"
+        "warn"
+        "error"
+      ];
+      default = "info";
+      description = ''
+        Log verbosity level.
+      '';
+    };
+
+    serverKeyPath = lib.mkOption {
+      type = lib.types.str;
+      default = "${stateDir}/server_key";
+      description = ''
+        Path to the server host key. The key is presented to connecting
+        clients during the SSH handshake.
+      '';
+    };
+
+    serverKeyGenerateMode = lib.mkOption {
+      type = lib.types.enum [
+        "disable"
+        "notexist"
+        "always"
+      ];
+      default = "notexist";
+      description = ''
+        Controls automatic generation of the server host key.
+
+        - `disable`: never generate a key; one must be provided.
+        - `notexist`: generate a key only when {option}`serverKeyPath` does
+          not exist yet.
+        - `always`: regenerate the key on every start.
+      '';
+    };
+
+    pipes = lib.mkOption {
+      type = lib.types.listOf pipeSubmodule;
+      default = [ ];
+      description = ''
+        List of routing pipes. Each pipe maps one or more downstream
+        username patterns to an upstream SSH server.
+      '';
+      example = lib.literalExpression ''
+        [
+          {
+            from = [
+              { username = "git"; }
+            ];
+            to = {
+              host = "127.0.0.1:3000";
+              username = "git";
+            };
+          }
+          {
+            from = [
+              { username = ".*"; usernameRegexMatch = true; }
+            ];
+            to = {
+              host = "127.0.0.1:22";
+              username = "$0";
+            };
+          }
+        ]
+      '';
+    };
+
+    authorizedKeys = lib.mkOption {
+      type = lib.types.listOf lib.types.str;
+      default = [ ];
+      description = ''
+        SSH public keys that are allowed to connect through sshpiper.
+        These are written to an authorized_keys file and referenced by
+        every pipe's `from` entries.
+      '';
+    };
+
+    extraArgs = lib.mkOption {
+      type = lib.types.listOf lib.types.str;
+      default = [ ];
+      description = ''
+        Additional command-line arguments passed to `sshpiperd` before the
+        plugin arguments. Can be used to set options not covered by this
+        module, such as `--banner-text` or `--login-grace-time`.
+      '';
+      example = [
+        "--login-grace-time"
+        "60s"
+      ];
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    networking.firewall.allowedTCPPorts = lib.mkIf cfg.openFirewall [ cfg.port ];
+
+    systemd.tmpfiles.rules = lib.optionals (cfg.authorizedKeys != [ ]) [
+      "L+ ${authorizedKeysPath} - - - - ${authorizedKeysFile}"
+    ];
+
+    systemd.services.sshpiper = {
+      description = "sshpiper SSH reverse proxy";
+
+      wants = [ "network-online.target" ];
+      after = [ "network-online.target" ];
+      wantedBy = [ "multi-user.target" ];
+
+      preStart = ''
+        if [ ! -f ${upstreamKeyPath} ]; then
+          (umask 077; ${lib.getExe' pkgs.openssh "ssh-keygen"} -t ed25519 \
+            -f ${upstreamKeyPath} -N "" -C "sshpiper-upstream")
+        fi
+      '';
+
+      serviceConfig = {
+        ExecStart =
+          let
+            args = [
+              (lib.getExe cfg.package)
+              "--address"
+              cfg.address
+              "--port"
+              (toString cfg.port)
+              "--server-key"
+              cfg.serverKeyPath
+              "--server-key-generate-mode"
+              cfg.serverKeyGenerateMode
+              "--log-level"
+              cfg.logLevel
+            ]
+            ++ cfg.extraArgs
+            ++ [
+              "${cfg.package}/lib/sshpiper/plugins/yaml"
+              "--no-check-perm"
+              "--config"
+              (toString configFile)
+            ];
+          in
+          lib.concatStringsSep " " args;
+
+        StateDirectory = "sshpiper";
+        RuntimeDirectory = "sshpiper";
+
+        DynamicUser = true;
+
+        Restart = "on-failure";
+        RestartSec = 5;
+
+        AmbientCapabilities = [ "CAP_NET_BIND_SERVICE" ];
+        CapabilityBoundingSet = [ "CAP_NET_BIND_SERVICE" ];
+        NoNewPrivileges = true;
+        ProtectSystem = "strict";
+        ProtectHome = true;
+        PrivateTmp = true;
+        PrivateDevices = true;
+        ProtectHostname = true;
+        ProtectKernelTunables = true;
+        ProtectKernelModules = true;
+        ProtectControlGroups = true;
+        RestrictAddressFamilies = [
+          "AF_INET"
+          "AF_INET6"
+          "AF_UNIX"
+        ];
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        LockPersonality = true;
+        SystemCallArchitectures = "native";
+      };
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [ cashmeredev ];
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 8985130a6f8d..1d58e4822aaa 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1500,6 +1500,7 @@ in
   squid = runTest ./squid.nix;
   ssh-agent-auth = runTest ./ssh-agent-auth.nix;
   ssh-audit = runTest ./ssh-audit.nix;
+  sshpiper = handleTest ./sshpiper.nix { };
   sshwifty = runTest ./web-apps/sshwifty/default.nix;
   sslh = handleTest ./sslh.nix { };
   sssd-ldap = handleTestOn [ "x86_64-linux" "aarch64-linux" ] ./sssd-ldap.nix { };
diff --git a/nixos/tests/sshpiper.nix b/nixos/tests/sshpiper.nix
new file mode 100644
index 000000000000..f82c77792daa
--- /dev/null
+++ b/nixos/tests/sshpiper.nix
@@ -0,0 +1,108 @@
+{
+  pkgs,
+  lib,
+  ...
+}:
+let
+  inherit (import ./ssh-keys.nix pkgs)
+    snakeOilEd25519PrivateKey
+    snakeOilEd25519PublicKey
+    ;
+in
+{
+  name = "sshpiper";
+  meta.maintainers = with lib.maintainers; [ cashmeredev ];
+
+  nodes = {
+    server = {
+      networking = {
+        useNetworkd = true;
+        useDHCP = false;
+        firewall.enable = false;
+      };
+
+      systemd.network.networks."01-eth1" = {
+        name = "eth1";
+        networkConfig.Address = "10.0.0.1/24";
+      };
+
+      services.openssh = {
+        enable = true;
+        settings = {
+          PasswordAuthentication = false;
+          PermitRootLogin = "no";
+        };
+      };
+
+      # The upstream key is generated at runtime by the sshpiper service.
+      # We inject it into the server's authorized_keys in the test script.
+      users.users.testuser = {
+        isNormalUser = true;
+      };
+    };
+
+    proxy = {
+      networking = {
+        useNetworkd = true;
+        useDHCP = false;
+        firewall.enable = false;
+      };
+
+      systemd.network.networks."01-eth1" = {
+        name = "eth1";
+        networkConfig.Address = "10.0.0.2/24";
+      };
+
+      services.sshpiper = {
+        enable = true;
+        port = 2222;
+        logLevel = "debug";
+
+        authorizedKeys = [
+          snakeOilEd25519PublicKey
+        ];
+
+        pipes = [
+          {
+            from = [
+              { username = "testuser"; }
+            ];
+            to = {
+              host = "10.0.0.1:22";
+              username = "testuser";
+            };
+          }
+        ];
+      };
+    };
+  };
+
+  testScript = ''
+    start_all()
+
+    server.wait_for_unit("sshd.service")
+    server.wait_for_open_port(22)
+
+    proxy.wait_for_unit("sshpiper.service")
+    proxy.wait_for_open_port(2222)
+
+    # Add the sshpiper upstream public key to the server's testuser so that
+    # the proxied connection is accepted.
+    proxy.wait_for_file("/var/lib/sshpiper/upstream_key.pub")
+    upstream_pub = proxy.succeed("cat /var/lib/sshpiper/upstream_key.pub").strip()
+    server.succeed(
+        f"mkdir -p ~testuser/.ssh && echo '{upstream_pub}' >> ~testuser/.ssh/authorized_keys && "
+        "chown -R testuser:users ~testuser/.ssh && chmod 700 ~testuser/.ssh && "
+        "chmod 600 ~testuser/.ssh/authorized_keys"
+    )
+
+    # Connect through sshpiper and run a command on the server.
+    proxy.succeed("cat ${snakeOilEd25519PrivateKey} > /tmp/privkey && chmod 600 /tmp/privkey")
+    result = proxy.succeed(
+        "ssh -o StrictHostKeyChecking=no -o UserKnownHostsFile=/dev/null "
+        "-i /tmp/privkey "
+        "-p 2222 testuser@127.0.0.1 echo hello-from-sshpiper"
+    )
+    assert "hello-from-sshpiper" in result, f"unexpected output: {result}"
+  '';
+}
diff --git a/pkgs/by-name/ss/sshpiper/package.nix b/pkgs/by-name/ss/sshpiper/package.nix
new file mode 100644
index 000000000000..7c7b8ea1259b
--- /dev/null
+++ b/pkgs/by-name/ss/sshpiper/package.nix
@@ -0,0 +1,100 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nixosTests,
+}:
+
+let
+  version = "1.5.3";
+
+  src = fetchFromGitHub {
+    owner = "tg123";
+    repo = "sshpiper";
+    tag = "v${version}";
+    hash = "sha256-rxQwRXfY+9eqiAFH2XYysIIqRXmZ3Q2GVbogE9reouk=";
+    fetchSubmodules = true;
+  };
+
+  vendorHash = "sha256-6aFosAOyJkxVpRZCCCMQK7myIzOV3uE8Bon5qtklL/U=";
+
+  common = {
+    inherit src version vendorHash;
+
+    env.CGO_ENABLED = "0";
+
+    ldflags = [
+      "-s"
+      "-w"
+      "-X main.mainver=${version}"
+    ];
+  };
+
+  buildPlugin =
+    name:
+    buildGoModule (
+      common
+      // {
+        pname = "sshpiper-plugin-${name}";
+        subPackages = [ "plugin/${name}" ];
+        tags = [ "full" ];
+
+        postInstall = ''
+          mkdir -p $out/lib/sshpiper/plugins
+          mv $out/bin/${name} $out/lib/sshpiper/plugins/${name}
+          rmdir $out/bin
+        '';
+
+        meta = {
+          description = "sshpiper ${name} plugin";
+          homepage = "https://github.com/tg123/sshpiper";
+          license = lib.licenses.mit;
+          platforms = lib.platforms.linux;
+        };
+      }
+    );
+
+  plugins = map buildPlugin [
+    "failtoban"
+    "fixed"
+    "lua"
+    "metrics"
+    "username-router"
+    "workingdir"
+    "yaml"
+  ];
+in
+buildGoModule (
+  common
+  // {
+    pname = "sshpiper";
+    subPackages = [ "cmd/sshpiperd" ];
+
+    postInstall = ''
+      mkdir -p $out/lib/sshpiper/plugins
+      for plugin in ${lib.concatMapStringsSep " " (p: "${p}/lib/sshpiper/plugins/*") plugins}; do
+        ln -s "$plugin" "$out/lib/sshpiper/plugins/$(basename "$plugin")"
+      done
+    '';
+
+    passthru.tests = {
+      nixos = nixosTests.sshpiper;
+    };
+
+    meta = {
+      description = "Reverse proxy for SSH";
+      longDescription = ''
+        sshpiper is a reverse proxy for SSH. It sits between SSH clients and
+        servers, routing connections to different upstream servers based on
+        username, public key, or other criteria. All SSH features are
+        supported, including shell access, scp, port forwarding, and SFTP.
+        Routing is handled by plugins such as yaml, workingdir, or lua.
+      '';
+      homepage = "https://github.com/tg123/sshpiper";
+      license = lib.licenses.mit;
+      maintainers = with lib.maintainers; [ cashmeredev ];
+      mainProgram = "sshpiperd";
+      platforms = lib.platforms.linux;
+    };
+  }
+)
