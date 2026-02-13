From: =?utf-8?q?Dawid_Ci=C4=99=C5=BCarkiewicz?= <dpc@dpc.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fedimint: 0.7.1 -> 0.13.0
Date: Fri, 13 Feb 2026 05:06:18 +0000
Message-ID: <490008.patch.7aed94ea3bac@nixpkgs.nixlore.dev>
In-Reply-To: <490008@nixpkgs.nixlore.dev>
References: <490008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490008/commits/7aed94ea3bac663fc8c0cbdd68e7a416960cc7d3
X-GitHub-Login: dpc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Tau (GPT-5.6-sol, GPT-6.2-sol)
---
 doc/release-notes/rl-2611.section.md          |  30 ++
 .../manual/release-notes/rl-2611.section.md   |  46 +++
 .../modules/services/networking/fedimintd.nix | 294 +++++++++++++++---
 nixos/tests/fedimintd.nix                     | 213 ++++++++++++-
 pkgs/by-name/fe/fedimint/package.nix          | 171 +++++-----
 5 files changed, 626 insertions(+), 128 deletions(-)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 7619aa29d03c..5518918bc742 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -104,6 +104,36 @@
 
 - `geeqie` has been updated to 3.3, which ports it from GTK3 to GTK4. All `--action` command-line parameters have changed and some default shortcuts now follow GNOME conventions. On first start, shortcuts and `geeqierc.xml` are converted one way, and the old file is kept as a backup. Standalone collection windows were removed in 3.2. See the [upstream NEWS](https://github.com/BestImageViewer/geeqie/blob/v3.3/NEWS).
 
+- `fedimint` has been updated to `0.13.0`. This removes the legacy Bitcoin
+  RPC configuration and Electrum support. Direct package users must migrate
+  their deployment configuration following the [upstream release
+  guidance](https://github.com/fedimint/fedimint/releases/tag/v0.13.0) and
+  review the [0.8.0](https://github.com/fedimint/fedimint/releases/tag/v0.8.0),
+  [0.9.0](https://github.com/fedimint/fedimint/releases/tag/v0.9.0),
+  [0.10.0](https://github.com/fedimint/fedimint/releases/tag/v0.10.0),
+  [0.11.0](https://github.com/fedimint/fedimint/releases/tag/v0.11.0), and
+  [0.12.0](https://github.com/fedimint/fedimint/releases/tag/v0.12.0) release
+  notes. Do not treat the old Nixpkgs `0.7.1` package as a directly tested
+  upgrade source: first move to `0.10.1`, whose release notes document
+  compatibility with earlier 0.x releases, then upgrade directly to `0.13.0`.
+  Never pass through `0.11.0` or `0.11.1`.
+
+  Iroh federations upgrading from a release older than `0.12.0` must coordinate
+  the upgrade because the new P2P transport is wire-incompatible with older
+  releases. Consensus pauses while neither old nor new guardians have quorum;
+  upstream's
+  [networking guidance](https://github.com/fedimint/fedimint/blob/v0.13.0/docs/networking.md)
+  does not support rolling back across this transport boundary. Separately,
+  once the transitional Iroh 1.0 client identity is advertised, its listener
+  must remain enabled and reachable and downgrading to a binary without it is
+  unsupported.
+
+  Fedimint 0.12 also stops encrypting newly written guardian configuration
+  files. Legacy encrypted configurations remain readable, but operators must
+  protect filesystem and backup access to the data directory. Gateway
+  operators should upgrade promptly to pick up the Lightning payment-handling
+  security fixes included in this release.
+
 - []{#x86_64-darwin-26.11}
 
   Support for `x86_64-darwin` has been dropped, due to Apple’s deprecation of the platform and limited build infrastructure and developer time.
diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 1b7f1704454f..fe2c3fd16151 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -383,6 +383,52 @@
 
 - `services.alps` has been rewritten, see [upstream repository](https://github.com/migadu/alps) for configuration.
 
+- `services.fedimintd` has been updated for Fedimint 0.13.0. The old
+  `bitcoin.rpc.url` and `bitcoin.rpc.kind` options were removed, so existing
+  configurations using them fail evaluation. `bitcoin.rpc.secretFile` was
+  renamed to `bitcoin.bitcoindSecretFile`. Use `bitcoin.bitcoindUrl`,
+  `bitcoin.bitcoindUser`, and `bitcoin.bitcoindSecretFile` for bitcoind, or
+  `bitcoin.esploraUrl` for Esplora. The password file contains only the
+  password, is read at runtime, and must not be a bitcoind cookie file. URLs
+  with embedded credentials and the Electrum backend are no longer supported.
+  If you configure both backends, use a trusted Esplora endpoint on the same
+  chain as bitcoind. A detected chain mismatch prevents the service from starting.
+  The Iroh endpoint now shares `api_ws.bind` and `api_ws.port`.
+  `api_iroh.enable` selects Iroh for API and P2P during initial federation
+  setup and cannot change an existing federation's persisted transport.
+  Disabling it for a new TCP federation requires public `p2p.url` and
+  `api_ws.url` values. The legacy Iroh UDP firewall port remains open by
+  default to preserve existing Iroh federations; disable
+  `api_iroh.openFirewall` for a known TCP-only federation.
+  Fedimint now starts metrics for every instance; configure a distinct
+  `metrics.port` for each enabled instance. Configurations using
+  `environment.FM_BIND_METRICS` must instead set `metrics.bind` and
+  `metrics.port`. The module also adds runtime credential options
+  `passwordUiFile` and `passwordApiFile`, and the transitional Iroh 1.0 endpoint
+  under `api_iroh_next`.
+
+  A direct `0.7.1` to `0.13.0` guardian upgrade is not supported upstream. First
+  upgrade to [`0.10.1`](https://github.com/fedimint/fedimint/releases/tag/v0.10.1),
+  which documents compatibility with earlier 0.x releases, then upgrade directly
+  to [`0.13.0`](https://github.com/fedimint/fedimint/releases/tag/v0.13.0).
+  Never pass through `0.11.0` or `0.11.1`.
+
+  Iroh federations upgrading from a release older than `0.12.0` must coordinate
+  the upgrade because the guardian P2P transport is wire-incompatible with
+  older releases. Consensus stops while neither side has quorum; upstream's
+  [networking
+  guidance](https://github.com/fedimint/fedimint/blob/v0.13.0/docs/networking.md)
+  does not support rollback across that transport boundary. Separately,
+  federations that use the legacy Iroh API should set
+  `api_iroh_next.openFirewall = true` (or allow UDP on its configured port
+  externally) before advertising the new client identity.
+  After advertisement, the endpoint must remain enabled and
+  reachable and downgrading to a binary without it is unsupported.
+
+  Fedimint 0.12 no longer encrypts newly written guardian configuration files.
+  Legacy encrypted configurations remain readable, but protect filesystem and
+  backup access to each instance's data directory.
+
 - Nginx no longer includes the unmaintained dav module per default.
   If you happened to use it via a `dav_*` directive, you can include it with `services.nginx.additionalModules = [ pkgs.nginxModules.dav ]` again.
 
diff --git a/nixos/modules/services/networking/fedimintd.nix b/nixos/modules/services/networking/fedimintd.nix
index ec84e8351dd9..28db87cf75fa 100644
--- a/nixos/modules/services/networking/fedimintd.nix
+++ b/nixos/modules/services/networking/fedimintd.nix
@@ -27,20 +27,70 @@ let
       ...
     }:
     {
+      imports = [
+        ../../misc/assertions.nix
+        (lib.mkRenamedOptionModule [ "bitcoin" "rpc" "secretFile" ] [ "bitcoin" "bitcoindSecretFile" ])
+        (lib.mkRemovedOptionModule [ "bitcoin" "rpc" "url" ] ''
+          Current Fedimint releases no longer have a generic Bitcoin RPC URL. Set
+          `bitcoin.bitcoindUrl` and `bitcoin.bitcoindUser` for bitcoind, or
+          `bitcoin.esploraUrl` for Esplora. URLs with embedded credentials are
+          not supported; use `bitcoin.bitcoindSecretFile` for the password.
+        '')
+        (lib.mkRemovedOptionModule [ "bitcoin" "rpc" "kind" ] ''
+          Fedimint selects its Bitcoin backend from `bitcoin.bitcoindUrl`
+          and `bitcoin.esploraUrl`. The Electrum backend is no longer
+          supported.
+        '')
+      ];
+
       options = {
         enable = mkEnableOption "fedimintd";
 
         package = mkPackageOption pkgs "fedimint" { };
 
+        passwordUiFile = mkOption {
+          type = types.nullOr types.str;
+          default = null;
+          description = ''
+            Runtime file containing the password for the guardian admin UI
+            login form. The file is loaded through a systemd credential and
+            does not need to be readable by the dynamic service user.
+            Point this at a runtime path such as `/run/secrets/...`; a
+            store-backed file still exposes its contents in the Nix store.
+
+            When unset, fedimintd falls back to `password.private` in the data
+            directory, then to passwordless mode.
+          '';
+          example = "/run/secrets/fedimintd-password-ui";
+        };
+
+        passwordApiFile = mkOption {
+          type = types.nullOr types.str;
+          default = null;
+          description = ''
+            Runtime file containing the password for authenticating admin RPCs
+            on the public API. The file is loaded through a systemd credential
+            and does not need to be readable by the dynamic service user.
+            Point this at a runtime path such as `/run/secrets/...`; a
+            store-backed file still exposes its contents in the Nix store.
+
+            When unset, admin RPCs return HTTP 401 instead of falling back to a
+            password stored in the data directory.
+          '';
+          example = "/run/secrets/fedimintd-password-api";
+        };
+
         environment = mkOption {
           type = types.attrsOf types.str;
           description = "Extra Environment variables to pass to the fedimintd.";
           default = {
             RUST_BACKTRACE = "1";
+            RUST_LIB_BACKTRACE = "0";
           };
           example = {
             RUST_LOG = "info,fm=debug";
             RUST_BACKTRACE = "1";
+            RUST_LIB_BACKTRACE = "0";
           };
         };
 
@@ -48,12 +98,16 @@ let
           openFirewall = mkOption {
             type = types.bool;
             default = true;
-            description = "Opens port in firewall for fedimintd's p2p port (both TCP and UDP)";
+            description = ''
+              Opens both TCP and UDP on the P2P port. The transport is persisted
+              in the federation configuration, so the module cannot infer it
+              from the initial-setup option during later upgrades.
+            '';
           };
           port = mkOption {
             type = types.port;
             default = 8173;
-            description = "Port to bind on for p2p connections from peers (both TCP and UDP)";
+            description = "Port to bind on for p2p connections from peers (TCP, and UDP when Iroh is selected during initial federation setup).";
           };
           bind = mkOption {
             type = types.str;
@@ -62,6 +116,7 @@ let
           };
           url = mkOption {
             type = types.nullOr types.str;
+            default = null;
             example = "fedimint://p2p.myfedimint.com:8173";
             description = ''
               Public address for p2p connections from peers (if TCP is used)
@@ -81,31 +136,80 @@ let
           };
           bind = mkOption {
             type = types.str;
-            default = "127.0.0.1";
+            default = "0.0.0.0";
             description = "Address to bind on for API connections relied by the reverse proxy/tls terminator.";
           };
           url = mkOption {
             type = types.nullOr types.str;
+            default = null;
             description = ''
               Public URL of the API address of the reverse proxy/tls terminator. Usually starting with `wss://`.
             '';
           };
         };
         api_iroh = {
+          enable = mkOption {
+            type = types.bool;
+            default = true;
+            description = ''
+              Selects Iroh for both API and P2P transport during initial federation setup.
+              Fedimint persists this choice in the federation configuration, so do not change
+              it for an existing federation. Set it to false only when creating a new TCP
+              federation; this requires public `p2p.url` and `api_ws.url` values.
+            '';
+          };
           openFirewall = mkOption {
             type = types.bool;
             default = true;
-            description = "Opens UDP port in firewall for fedimintd's API Iroh endpoint";
+            description = ''
+              Opens the UDP port in the firewall for Fedimint's legacy Iroh API
+              endpoint. This is independent of `api_iroh.enable`, because that
+              option only selects the transport during initial setup and an
+              existing federation keeps its persisted transport.
+            '';
           };
           port = mkOption {
             type = types.port;
             default = 8174;
-            description = "UDP Port to bind Iroh endpoint for API connections";
+            description = "UDP port for the Iroh API endpoint. It must match the WebSocket API port.";
+          };
+          bind = mkOption {
+            type = types.str;
+            default = "0.0.0.0";
+            description = "Address for the Iroh API endpoint. It must match the WebSocket API bind address.";
+          };
+        };
+        api_iroh_next = {
+          enable = mkOption {
+            type = types.bool;
+            default = true;
+            description = ''
+              Enables the transitional Iroh 1.0 client API for federations
+              configured with the legacy Iroh API.
+
+              Once this endpoint is advertised, disabling it makes fedimintd
+              fail to start. The endpoint must remain enabled and reachable.
+            '';
+          };
+          openFirewall = mkOption {
+            type = types.bool;
+            default = false;
+            description = ''
+              Opens the UDP port for fedimintd's transitional Iroh 1.0 API
+              endpoint. Enable this only for a federation that uses the legacy
+              Iroh API. Once the endpoint is advertised, it must remain
+              reachable.
+            '';
+          };
+          port = mkOption {
+            type = types.port;
+            default = 8184;
+            description = "UDP port to bind the transitional Iroh 1.0 API endpoint.";
           };
           bind = mkOption {
             type = types.str;
             default = "0.0.0.0";
-            description = "Address to bind on for Iroh endpoint for API connections";
+            description = "Address to bind the transitional Iroh 1.0 API endpoint.";
           };
         };
         ui = {
@@ -125,6 +229,23 @@ let
             description = "Address to bind on for UI connections";
           };
         };
+        metrics = {
+          openFirewall = mkOption {
+            type = types.bool;
+            default = false;
+            description = "Opens the TCP port in the firewall for Fedimint metrics.";
+          };
+          port = mkOption {
+            type = types.port;
+            default = 8176;
+            description = "TCP port to bind for Fedimint metrics. Each enabled instance needs a unique metrics port.";
+          };
+          bind = mkOption {
+            type = types.str;
+            default = "127.0.0.1";
+            description = "Address to bind for Fedimint metrics.";
+          };
+        };
         bitcoin = {
           network = mkOption {
             type = types.str;
@@ -132,34 +253,39 @@ let
             example = "bitcoin";
             description = "Bitcoin network to participate in.";
           };
-          rpc = {
-            url = mkOption {
-              type = types.str;
-              default = "http://127.0.0.1:38332";
-              example = "signet";
-              description = "Bitcoin node (bitcoind/electrum/esplora) address to connect to";
-            };
 
-            kind = mkOption {
-              type = types.str;
-              default = "bitcoind";
-              example = "electrum";
-              description = "Kind of a bitcoin node.";
-            };
+          bitcoindUrl = mkOption {
+            type = types.nullOr types.str;
+            default = null;
+            example = "http://127.0.0.1:38332";
+            description = "Bitcoind RPC URL without embedded credentials.";
+          };
 
-            secretFile = mkOption {
-              type = types.nullOr types.path;
-              default = null;
-              description = ''
-                If set the URL specified in `bitcoin.rpc.url` will get the content of this file added
-                as an URL password, so `http://user@example.com` will turn into `http://user:SOMESECRET@example.com`.
+          bitcoindUser = mkOption {
+            type = types.nullOr types.str;
+            default = null;
+            example = "bitcoin";
+            description = "Bitcoind RPC user";
+          };
 
-                Example:
+          bitcoindSecretFile = mkOption {
+            type = types.nullOr types.str;
+            default = null;
+            description = ''
+              Runtime file containing the bitcoind RPC password. This is not a
+              bitcoind cookie file. Point this at a runtime path such as
+              `/run/secrets/...` so the password does not enter the Nix store;
+              a store-backed file still exposes its contents there.
+            '';
+          };
 
-                `/etc/nix-bitcoin-secrets/bitcoin-rpcpassword-public` (for nix-bitcoin default)
-              '';
-            };
+          esploraUrl = mkOption {
+            type = types.nullOr types.str;
+            default = null;
+            example = "https://mempool.space/signet/api";
+            description = "Esplora HTTP API base URL.";
           };
+
         };
 
         consensus.finalityDelay = mkOption {
@@ -233,6 +359,48 @@ in
     in
     mkIf (eachFedimintd != { }) {
 
+      assertions =
+        concatLists (
+          mapAttrsToList (fedimintdName: cfg: [
+            {
+              assertion =
+                (cfg.bitcoin.bitcoindUrl == null)
+                || (cfg.bitcoin.bitcoindUser != null && cfg.bitcoin.bitcoindSecretFile != null);
+              message = "Fedimintd instance '${fedimintdName}' requires bitcoindUser and bitcoindSecretFile when bitcoindUrl is set.";
+            }
+            {
+              assertion = cfg.bitcoin.bitcoindUrl != null || cfg.bitcoin.esploraUrl != null;
+              message = "Fedimintd instance '${fedimintdName}' requires bitcoindUrl or esploraUrl.";
+            }
+            {
+              assertion =
+                !cfg.api_iroh.enable
+                || (cfg.api_iroh.bind == cfg.api_ws.bind && cfg.api_iroh.port == cfg.api_ws.port);
+              message = "Fedimintd instance '${fedimintdName}' requires api_iroh.bind and api_iroh.port to match api_ws because both transports share one API listener.";
+            }
+            {
+              assertion = cfg.api_iroh.enable || (cfg.p2p.url != null && cfg.api_ws.url != null);
+              message = "Fedimintd instance '${fedimintdName}' requires p2p.url and api_ws.url when api_iroh is disabled for TCP transport.";
+            }
+            {
+              assertion = !(cfg.environment ? FM_BIND_METRICS);
+              message = "Fedimintd instance '${fedimintdName}' must use metrics.bind and metrics.port instead of environment.FM_BIND_METRICS.";
+            }
+          ]) eachFedimintd
+        )
+        ++ [
+          {
+            assertion =
+              builtins.length (lib.unique (mapAttrsToList (fedimintdName: cfg: cfg.metrics.port) eachFedimintd))
+              == builtins.length (builtins.attrNames eachFedimintd);
+            message = "Enabled Fedimintd instances require unique metrics.port values: ${
+              lib.concatStringsSep ", " (
+                mapAttrsToList (fedimintdName: cfg: "${fedimintdName} (${toString cfg.metrics.port})") eachFedimintd
+              )
+            }.";
+          }
+        ];
+
       networking.firewall.allowedTCPPorts = concatLists (
         mapAttrsToList (
           fedimintdName: cfg:
@@ -240,6 +408,7 @@ in
             lib.optional cfg.api_ws.openFirewall cfg.api_ws.port
             ++ lib.optional cfg.p2p.openFirewall cfg.p2p.port
             ++ lib.optional cfg.ui.openFirewall cfg.ui.port
+            ++ lib.optional cfg.metrics.openFirewall cfg.metrics.port
           )
         ) eachFedimintd
       );
@@ -249,6 +418,7 @@ in
           fedimintdName: cfg:
           (
             lib.optional cfg.api_iroh.openFirewall cfg.api_iroh.port
+            ++ lib.optional (cfg.api_iroh_next.enable && cfg.api_iroh_next.openFirewall) cfg.api_iroh_next.port
             ++ lib.optional cfg.p2p.openFirewall cfg.p2p.port
           )
         ) eachFedimintd
@@ -258,21 +428,15 @@ in
         fedimintdName: cfg:
         (nameValuePair "fedimintd-${fedimintdName}" (
           let
-            startScript = pkgs.writeShellScriptBin "fedimintd" (
-              (
-                if cfg.bitcoin.rpc.secretFile != null then
-                  ''
-                    >&2 echo "Setting FM_FORCE_BITCOIN_RPC_URL using password from ${cfg.bitcoin.rpc.secretFile}"
-                    secret=$(${pkgs.coreutils}/bin/head -n 1 "${cfg.bitcoin.rpc.secretFile}" || exit 1)
-                    export FM_FORCE_BITCOIN_RPC_URL=$(echo "$FM_BITCOIN_RPC_URL" | sed "s|^\(\w\+://[^@]\+\)\(@.*\)|\1:''${secret}\2|")
-                  ''
-                else
-                  ""
-              )
-              + ''
-                exec ${cfg.package}/bin/fedimintd
-              ''
-            );
+            startScript = pkgs.writeShellScript "fedimintd-${fedimintdName}-start" ''
+              if [[ -e "''${CREDENTIALS_DIRECTORY}/password-ui" ]]; then
+                export FM_PASSWORD_UI="$(<"''${CREDENTIALS_DIRECTORY}/password-ui")"
+              fi
+              if [[ -e "''${CREDENTIALS_DIRECTORY}/password-api" ]]; then
+                export FM_PASSWORD_API="$(<"''${CREDENTIALS_DIRECTORY}/password-api")"
+              fi
+              exec ${cfg.package}/bin/fedimintd
+            '';
           in
           {
             description = "Fedimint Server";
@@ -281,15 +445,24 @@ in
             environment = lib.mkMerge [
               {
                 FM_BIND_P2P = "${cfg.p2p.bind}:${toString cfg.p2p.port}";
-                FM_BIND_API_WS = "${cfg.api_ws.bind}:${toString cfg.api_ws.port}";
-                FM_BIND_API_IROH = "${cfg.api_iroh.bind}:${toString cfg.api_iroh.port}";
+                FM_BIND_API = "${cfg.api_ws.bind}:${toString cfg.api_ws.port}";
                 FM_BIND_UI = "${cfg.ui.bind}:${toString cfg.ui.port}";
                 FM_DATA_DIR = cfg.dataDir;
+                FM_IROH_NEXT_ENABLE = lib.boolToString cfg.api_iroh_next.enable;
+                FM_ENABLE_IROH = lib.boolToString cfg.api_iroh.enable;
                 FM_BITCOIN_NETWORK = cfg.bitcoin.network;
-                FM_BITCOIN_RPC_URL = cfg.bitcoin.rpc.url;
-                FM_BITCOIN_RPC_KIND = cfg.bitcoin.rpc.kind;
               }
 
+              (lib.optionalAttrs (cfg.bitcoin.bitcoindUrl != null) {
+                FM_BITCOIND_URL = cfg.bitcoin.bitcoindUrl;
+                FM_BITCOIND_URL_PASSWORD_FILE = cfg.bitcoin.bitcoindSecretFile;
+                FM_BITCOIND_USERNAME = cfg.bitcoin.bitcoindUser;
+              })
+
+              (lib.optionalAttrs (cfg.bitcoin.esploraUrl != null) {
+                FM_ESPLORA_URL = cfg.bitcoin.esploraUrl;
+              })
+
               (lib.optionalAttrs (cfg.p2p.url != null) {
                 FM_P2P_URL = cfg.p2p.url;
               })
@@ -298,14 +471,25 @@ in
                 FM_API_URL = cfg.api_ws.url;
               })
 
-              cfg.environment
+              (lib.optionalAttrs cfg.api_iroh_next.enable {
+                FM_BIND_API_NEXT = "${cfg.api_iroh_next.bind}:${toString cfg.api_iroh_next.port}";
+              })
+
+              (builtins.removeAttrs cfg.environment [ "FM_BIND_METRICS" ])
+
+              {
+                FM_BIND_METRICS = "${cfg.metrics.bind}:${toString cfg.metrics.port}";
+              }
             ];
             serviceConfig = {
               DynamicUser = true;
 
               StateDirectory = "fedimintd-${fedimintdName}";
               StateDirectoryMode = "0700";
-              ExecStart = "${startScript}/bin/fedimintd";
+              ExecStart = startScript;
+              LoadCredential =
+                lib.optional (cfg.passwordUiFile != null) "password-ui:${cfg.passwordUiFile}"
+                ++ lib.optional (cfg.passwordApiFile != null) "password-api:${cfg.passwordApiFile}";
 
               Restart = "always";
               RestartSec = 10;
@@ -332,7 +516,15 @@ in
               ];
               RestrictNamespaces = true;
               RestrictRealtime = true;
-              SocketBindAllow = "udp:${toString cfg.api_iroh.port}";
+              SocketBindAllow = [
+                "tcp:${toString cfg.p2p.port}"
+                "udp:${toString cfg.p2p.port}"
+                "tcp:${toString cfg.api_ws.port}"
+                "tcp:${toString cfg.ui.port}"
+                "tcp:${toString cfg.metrics.port}"
+                "udp:${toString cfg.api_iroh.port}"
+              ]
+              ++ lib.optional cfg.api_iroh_next.enable "udp:${toString cfg.api_iroh_next.port}";
               SystemCallArchitectures = "native";
               SystemCallFilter = [
                 "@system-service"
diff --git a/nixos/tests/fedimintd.nix b/nixos/tests/fedimintd.nix
index ade63fcb252a..bd57c2001dd6 100644
--- a/nixos/tests/fedimintd.nix
+++ b/nixos/tests/fedimintd.nix
@@ -1,7 +1,151 @@
-# This test runs the fedimintd and verifies that it starts
+# This test checks fedimintd module evaluation, generated service settings, and startup.
 
 { pkgs, ... }:
 
+let
+  evalFedimintd =
+    module:
+    (import ../lib/eval-config.nix {
+      system = builtins.currentSystem;
+      modules = [
+        ../modules/services/networking/fedimintd.nix
+        module
+      ];
+    }).config;
+
+  # NixOS checks assertions when the toplevel type is forced.
+  evalFedimintdToplevel = module: (evalFedimintd module).system.build.toplevel.type;
+
+  irohConfig = evalFedimintd {
+    services.fedimintd.iroh = {
+      enable = true;
+      api_ws.openFirewall = true;
+      api_iroh.openFirewall = true;
+      bitcoin.esploraUrl = "https://mempool.space/signet/api";
+    };
+  };
+
+  tcpConfig = evalFedimintd {
+    services.fedimintd.tcp = {
+      enable = true;
+      api_iroh.enable = false;
+      api_iroh.openFirewall = false;
+      api_ws.openFirewall = true;
+      p2p.url = "fedimint://p2p.example.com:8173";
+      api_ws.url = "wss://api.example.com/ws/";
+      bitcoin.esploraUrl = "https://mempool.space/signet/api";
+    };
+  };
+
+  metricsConfig = evalFedimintd {
+    services.fedimintd = {
+      first = {
+        enable = true;
+        metrics = {
+          port = 18178;
+          openFirewall = true;
+        };
+        bitcoin.esploraUrl = "https://mempool.space/signet/api";
+      };
+      second = {
+        enable = true;
+        metrics.port = 18179;
+        bitcoin.esploraUrl = "https://mempool.space/signet/api";
+      };
+    };
+  };
+
+  disabledIrohNextConfig = evalFedimintd {
+    services.fedimintd.disabled-iroh-next = {
+      enable = true;
+      api_iroh_next.enable = false;
+      bitcoin.esploraUrl = "https://mempool.space/signet/api";
+    };
+  };
+  disabledIrohNextEnvironment =
+    disabledIrohNextConfig.systemd.services.fedimintd-disabled-iroh-next.environment;
+
+  firewallChecks =
+    builtins.elem 8173 irohConfig.networking.firewall.allowedTCPPorts
+    && builtins.elem 8173 irohConfig.networking.firewall.allowedUDPPorts
+    && builtins.elem 8173 tcpConfig.networking.firewall.allowedTCPPorts
+    && builtins.elem 8173 tcpConfig.networking.firewall.allowedUDPPorts
+    && builtins.elem 8174 irohConfig.networking.firewall.allowedTCPPorts
+    && builtins.elem 8174 irohConfig.networking.firewall.allowedUDPPorts
+    && builtins.elem 8174 tcpConfig.networking.firewall.allowedTCPPorts
+    && !(builtins.elem 8174 tcpConfig.networking.firewall.allowedUDPPorts)
+    && !(builtins.elem 8184 irohConfig.networking.firewall.allowedUDPPorts)
+    && builtins.elem 18178 metricsConfig.networking.firewall.allowedTCPPorts
+    && !(builtins.elem 18179 metricsConfig.networking.firewall.allowedTCPPorts);
+
+  environmentChecks =
+    metricsConfig.systemd.services.fedimintd-first.environment.FM_BIND_METRICS == "127.0.0.1:18178"
+    && metricsConfig.systemd.services.fedimintd-second.environment.FM_BIND_METRICS == "127.0.0.1:18179"
+    && disabledIrohNextEnvironment.FM_IROH_NEXT_ENABLE == "false"
+    && !(disabledIrohNextEnvironment ? FM_BIND_API_NEXT);
+in
+assert
+  !((builtins.tryEval (evalFedimintdToplevel {
+    services.fedimintd.invalid-bitcoind = {
+      enable = true;
+      bitcoin = {
+        bitcoindUrl = "http://127.0.0.1:38332";
+        bitcoindUser = "bitcoin";
+      };
+    };
+  })).success
+  );
+assert
+  !((builtins.tryEval (evalFedimintdToplevel {
+    services.fedimintd.invalid-iroh = {
+      enable = true;
+      api_ws.port = 18174;
+      api_iroh.port = 18175;
+      bitcoin.esploraUrl = "https://mempool.space/signet/api";
+    };
+  })).success
+  );
+assert
+  !((builtins.tryEval (evalFedimintdToplevel {
+    services.fedimintd.invalid-backend = {
+      enable = true;
+    };
+  })).success
+  );
+assert
+  !((builtins.tryEval (evalFedimintdToplevel {
+    services.fedimintd.invalid-tcp-urls = {
+      enable = true;
+      api_iroh.enable = false;
+      bitcoin.esploraUrl = "https://mempool.space/signet/api";
+    };
+  })).success
+  );
+assert firewallChecks;
+assert environmentChecks;
+assert
+  !((builtins.tryEval (evalFedimintdToplevel {
+    services.fedimintd = {
+      first = {
+        enable = true;
+        bitcoin.esploraUrl = "https://mempool.space/signet/api";
+      };
+      second = {
+        enable = true;
+        bitcoin.esploraUrl = "https://mempool.space/signet/api";
+      };
+    };
+  })).success
+  );
+assert
+  !((builtins.tryEval (evalFedimintdToplevel {
+    services.fedimintd.legacy-metrics = {
+      enable = true;
+      environment.FM_BIND_METRICS = "127.0.0.1:18178";
+      bitcoin.esploraUrl = "https://mempool.space/signet/api";
+    };
+  })).success
+  );
 {
   name = "fedimintd";
 
@@ -14,14 +158,60 @@
     {
       services.fedimintd."mainnet" = {
         enable = true;
+        passwordUiFile = "/etc/fedimintd-password-ui";
+        passwordApiFile = "/etc/fedimintd-password-api";
         p2p = {
           url = "fedimint://example.com";
         };
         api_ws = {
           url = "wss://example.com";
+          port = 18174;
+        };
+        api_iroh = {
+          port = 18174;
+        };
+        bitcoin = {
+          esploraUrl = "https://mempool.space/signet/api";
         };
         environment = { };
       };
+      environment.etc.fedimintd-password-ui.text = "ui-pass";
+      environment.etc.fedimintd-password-api.text = "api-pass";
+    };
+
+  nodes.bitcoind =
+    { ... }:
+    {
+      services.fedimintd.bitcoind = {
+        enable = true;
+        api_ws.port = 18176;
+        api_iroh = {
+          port = 18176;
+        };
+        bitcoin = {
+          bitcoindUrl = "http://127.0.0.1:38332";
+          bitcoindUser = "bitcoin";
+          bitcoindSecretFile = "/run/secrets/fedimintd-bitcoind-password";
+        };
+      };
+
+      # The test checks the generated unit without requiring a bitcoind server.
+      systemd.services.fedimintd-bitcoind.unitConfig.ConditionPathExists = "/run/does-not-exist";
+    };
+
+  nodes.no-iroh =
+    { ... }:
+    {
+      services.fedimintd.no-iroh = {
+        enable = true;
+        p2p.url = "fedimint://p2p.example.com:8173";
+        api_ws = {
+          port = 18177;
+          url = "wss://api.example.com/ws/";
+        };
+        api_iroh.enable = false;
+        bitcoin.esploraUrl = "https://mempool.space/signet/api";
+      };
     };
 
   testScript =
@@ -31,5 +221,26 @@
 
       machine.wait_for_unit("fedimintd-mainnet.service")
       machine.wait_for_open_port(${toString nodes.machine.services.fedimintd.mainnet.api_ws.port})
+      machine.succeed("systemctl cat fedimintd-mainnet.service | grep -F 'FM_BIND_API=0.0.0.0:${toString nodes.machine.services.fedimintd.mainnet.api_ws.port}'")
+      machine.succeed("systemctl cat fedimintd-mainnet.service | grep -F FM_ENABLE_IROH=true")
+      machine.fail("systemctl cat fedimintd-mainnet.service | grep -F ui-pass")
+      machine.fail("systemctl cat fedimintd-mainnet.service | grep -F api-pass")
+      machine.succeed("systemctl cat fedimintd-mainnet.service | grep -F LoadCredential=password-ui:/etc/fedimintd-password-ui")
+      machine.succeed("systemctl cat fedimintd-mainnet.service | grep -F LoadCredential=password-api:/etc/fedimintd-password-api")
+      machine.succeed("xargs -0 -n1 < /proc/$(systemctl show fedimintd-mainnet.service --property=MainPID --value)/environ | grep -Fx FM_PASSWORD_UI=ui-pass")
+      machine.succeed("xargs -0 -n1 < /proc/$(systemctl show fedimintd-mainnet.service --property=MainPID --value)/environ | grep -Fx FM_PASSWORD_API=api-pass")
+      machine.succeed("systemctl cat fedimintd-mainnet.service | grep -F FM_IROH_NEXT_ENABLE=true")
+      machine.succeed("systemctl cat fedimintd-mainnet.service | grep -F FM_BIND_API_NEXT=0.0.0.0:8184")
+      bitcoind.succeed("systemctl cat fedimintd-bitcoind.service | grep -F FM_BITCOIND_URL=http://127.0.0.1:38332")
+      bitcoind.succeed("systemctl cat fedimintd-bitcoind.service | grep -F FM_BITCOIND_USERNAME=bitcoin")
+      bitcoind.succeed("systemctl cat fedimintd-bitcoind.service | grep -F FM_BITCOIND_URL_PASSWORD_FILE=/run/secrets/fedimintd-bitcoind-password")
+      bitcoind.fail("systemctl cat fedimintd-bitcoind.service | grep -F FM_BITCOIND_PASSWORD=")
+      no_iroh.wait_for_unit("fedimintd-no-iroh.service")
+      no_iroh.wait_for_open_port(18177)
+      no_iroh.succeed("systemctl cat fedimintd-no-iroh.service | grep -F 'FM_BIND_API=0.0.0.0:18177'")
+      no_iroh.succeed("systemctl cat fedimintd-no-iroh.service | grep -F FM_P2P_URL=fedimint://p2p.example.com:8173")
+      no_iroh.succeed("systemctl cat fedimintd-no-iroh.service | grep -F FM_API_URL=wss://api.example.com/ws/")
+      no_iroh.succeed("systemctl cat fedimintd-no-iroh.service | grep -F FM_ENABLE_IROH=false")
+      no_iroh.succeed("systemctl cat fedimintd-no-iroh.service | grep -F SocketBindAllow=udp:8184")
     '';
 }
diff --git a/pkgs/by-name/fe/fedimint/package.nix b/pkgs/by-name/fe/fedimint/package.nix
index 6b6e350358f2..9b6b6fa701b0 100644
--- a/pkgs/by-name/fe/fedimint/package.nix
+++ b/pkgs/by-name/fe/fedimint/package.nix
@@ -1,86 +1,105 @@
 {
   lib,
+  aws-lc,
   buildPackages,
+  cmake,
   fetchFromGitHub,
   openssl,
   pkg-config,
   protobuf,
+  rust-jemalloc-sys-unprefixed,
   rustPlatform,
-  version ? "0.7.1",
-  hash ? "sha256-7meBYUN7sG1OAtMEm6I66+ptf4EfsbA+dm5/4P3IRV4=",
-  cargoHash ? "sha256-4cFuasH2hvrnzTBTFifHEMtXZKsBv7OVpuwPlV19GGw=",
+  sqlite,
+  stdenv,
+  zstd,
 }:
 
-rustPlatform.buildRustPackage rec {
-  pname = "fedimint";
-  inherit version;
-
-  src = fetchFromGitHub {
-    owner = "fedimint";
-    repo = "fedimint";
-    rev = "v${version}";
-    inherit hash;
-  };
-
-  inherit cargoHash;
-
-  nativeBuildInputs = [
-    protobuf
-    pkg-config
-    rustPlatform.bindgenHook
-  ];
-
-  buildInputs = [
-    openssl
-  ];
-
-  outputs = [
-    "out"
-    "fedimintCli"
-    "fedimint"
-    "gateway"
-    "gatewayCli"
-    "devimint"
-  ];
-
-  postInstall = ''
-    mkdir -p $fedimint/bin $fedimintCli/bin $gateway/bin $gatewayCli/bin $devimint/bin
-
-    # delete fuzzing targets and other binaries no one cares about
-    binsToKeep=(fedimint-cli fedimint-dbtool recoverytool fedimintd gatewayd gateway-cli devimint)
-    keepPattern=$(printf "|%s" "''${binsToKeep[@]}")
-    keepPattern=''${keepPattern:1}
-    find "$out/bin" -maxdepth 1 -type f | grep -Ev "(''${keepPattern})" | xargs rm -f
-
-    cp -a $releaseDir/fedimint-cli  $fedimintCli/bin/
-    cp -a $releaseDir/fedimint-dbtool  $fedimintCli/bin/
-    cp -a $releaseDir/fedimint-recoverytool  $fedimintCli/bin/
-
-    cp -a $releaseDir/fedimintd  $fedimint/bin/
-
-    cp -a $releaseDir/gateway-cli $gatewayCli/bin/
-
-    cp -a $releaseDir/gatewayd $gateway/bin/
-
-    cp -a $releaseDir/devimint $devimint/bin/
-  '';
-
-  env = {
-    PROTOC = "${buildPackages.protobuf}/bin/protoc";
-    PROTOC_INCLUDE = "${protobuf}/include";
-    OPENSSL_DIR = openssl.dev;
-
-    FEDIMINT_BUILD_FORCE_GIT_HASH = "0000000000000000000000000000000000000000";
-  };
-
-  # currently broken, will require some upstream fixes
-  doCheck = false;
-
-  meta = {
-    description = "Federated E-Cash Mint";
-    homepage = "https://github.com/fedimint/fedimint";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ dpc ];
-    mainProgram = "fedimint-cli";
-  };
-}
+rustPlatform.buildRustPackage (
+  rec {
+    pname = "fedimint";
+    version = "0.13.0";
+
+    src = fetchFromGitHub {
+      owner = "fedimint";
+      repo = "fedimint";
+      rev = "v${version}";
+      hash = "sha256-4f4ywRgU4LBh2wsxMjABV9Dr8KzcdP0np/E3T5cIK/U=";
+    };
+
+    cargoHash = "sha256-8QphXPcOT1tiAK0I/QZ3zVm+WwrwUFbNzncR3gB7Wwc=";
+
+    nativeBuildInputs = [
+      cmake
+      protobuf
+      pkg-config
+      rustPlatform.bindgenHook
+    ];
+
+    buildInputs = [
+      aws-lc
+      openssl
+    ]
+    # librocksdb-sys enables unprefixed_malloc_on_supported_platforms.
+    ++ lib.optional (!stdenv.hostPlatform.isMusl) rust-jemalloc-sys-unprefixed
+    ++ [
+      sqlite
+      zstd
+    ];
+
+    outputs = [
+      "out"
+      "fedimintCli"
+      "fedimint"
+      "gateway"
+      "gatewayCli"
+      "devimint"
+    ];
+
+    postInstall = ''
+      mkdir -p $fedimint/bin $fedimintCli/bin $gateway/bin $gatewayCli/bin $devimint/bin
+
+      # delete fuzzing targets and other binaries no one cares about
+      binsToKeep=(fedimint-cli fedimint-dbtool recoverytool fedimintd gatewayd gateway-cli devimint)
+      keepPattern=$(printf "|%s" "''${binsToKeep[@]}")
+      keepPattern=''${keepPattern:1}
+      find "$out/bin" -maxdepth 1 -type f | grep -Ev "(''${keepPattern})" | xargs rm -f
+
+      cp -a $releaseDir/fedimint-cli  $fedimintCli/bin/
+      cp -a $releaseDir/fedimint-dbtool  $fedimintCli/bin/
+      cp -a $releaseDir/fedimint-recoverytool  $fedimintCli/bin/
+
+      cp -a $releaseDir/fedimintd  $fedimint/bin/
+
+      cp -a $releaseDir/gateway-cli $gatewayCli/bin/
+
+      cp -a $releaseDir/gatewayd $gateway/bin/
+
+      cp -a $releaseDir/devimint $devimint/bin/
+    '';
+
+    env = {
+      PROTOC = "${buildPackages.protobuf}/bin/protoc";
+      PROTOC_INCLUDE = "${protobuf}/include";
+
+      FEDIMINT_BUILD_FORCE_GIT_HASH = "0000000000000000000000000000000000000000";
+    };
+
+    # currently broken, will require some upstream fixes
+    doCheck = false;
+
+    meta = {
+      description = "Federated E-Cash Mint";
+      homepage = "https://github.com/fedimint/fedimint";
+      license = lib.licenses.mit;
+      maintainers = with lib.maintainers; [ dpc ];
+      mainProgram = "fedimint-cli";
+    };
+  }
+  // lib.optionalAttrs stdenv.hostPlatform.isMusl {
+    # The locked tikv-jemalloc-sys expects unprefixed symbols on musl, but the
+    # system package uses a prefix there. Keep the upstream allocator build.
+    preBuild = ''
+      unset JEMALLOC_OVERRIDE
+    '';
+  }
+)
