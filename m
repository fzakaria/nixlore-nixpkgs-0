From: =?utf-8?b?4Y6g4Y6hLiDQhc+1cmfPtSDRtGljdG9y?= <ser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] gomodel: init at 0.1.102, add nixos module
Date: Sat, 10 Oct 2026 10:47:07 +0000
Message-ID: <572448.patch.72eb1d9d27cf@nixpkgs.nixlore.dev>
In-Reply-To: <572448@nixpkgs.nixlore.dev>
References: <572448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572448/commits/72eb1d9d27cf050321e2210292222aa145d4cc57
X-GitHub-Login: ser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GoModel is an OpenAI- and Anthropic-compatible AI gateway written in Go,
positioned as a faster, leaner alternative to LiteLLM and Portkey.

Features (from upstream README):
- Request caching, cost tracking, budgets, rate limits
- Virtual models, automatic failover, provider rotation
- MCP gateway, plugin system, workflow engine
- Svelte 5 web dashboard (built and embedded via //go:embed)

Build notes:
- buildGo127Module + npmHooks.npmConfigHook + fetchNpmDeps for the
  embedded Svelte dashboard at web/dashboard/.
- prePatch lowers go.mod's go directive from 1.27.2 to 1.27.1; 1.27.2
  is a patch release with no new language or stdlib features, so this
  only widens the accepted toolchain. Remove the prePatch when nixpkgs
  bumps Go past 1.27.2.
- doCheck = false: the test suite requires live Redis/Postgres/Mongo.

Security: upstream retracted v0.1.52..v0.1.79 due to an unauthenticated
MCP /mcp endpoint DNS-rebinding issue (GHSA-2qr4-wwx3-mq4g). This
package starts at v0.1.101, well past the fix.

NixOS module (services.gomodel):
- Runs the gateway under systemd with DynamicUser, StateDirectory
  (private under /var/lib/private), and standard hardening
  (ProtectSystem=strict, PrivateTmp, PrivateDevices, PrivateUsers,
  RestrictAddressFamilies, RestrictNamespaces, RestrictRealtime,
  RestrictSUIDSGID, SystemCallFilter, UMask=0077).
- Configuration is exposed as a typed NixOS option backed by
  pkgs.formats.yaml with freeformType, so any upstream key is accepted
  while still letting us ship typed defaults (port, etc.).
- Optional openFirewall opens services.gomodel.port on
  networking.firewall.allowedTCPPorts.
- Secrets can be passed via environmentFiles; PORT is delivered through
  a small generated file prepended to the user list so systemd
  Environment= precedence keeps the operator port authoritative.
---
 maintainers/maintainer-list.nix         |   6 +
 nixos/modules/module-list.nix           |   1 +
 nixos/modules/services/misc/gomodel.nix | 187 ++++++++++++++++++++++++
 pkgs/by-name/go/gomodel/package.nix     |  86 +++++++++++
 4 files changed, 280 insertions(+)
 create mode 100644 nixos/modules/services/misc/gomodel.nix
 create mode 100644 pkgs/by-name/go/gomodel/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 7b7196a33188..da87f8fd1c6d 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -26670,6 +26670,12 @@
     githubId = 5791019;
     name = "Jiuyang Liu";
   };
+  ser = {
+    email = "nixos-github@random.re";
+    github = "ser";
+    githubId = 231537;
+    name = "ᎠᎡ. Ѕϵrgϵ Ѵictor";
+  };
   Sereja313 = {
     name = "Sergey Gulin";
     github = "Sereja313";
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 2b0ad3963f2a..3a1439861ed7 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -916,6 +916,7 @@
   ./services/misc/gitolite.nix
   ./services/misc/gitweb.nix
   ./services/misc/gollum.nix
+  ./services/misc/gomodel.nix
   ./services/misc/gophernicus.nix
   ./services/misc/gotenberg.nix
   ./services/misc/gpsd.nix
diff --git a/nixos/modules/services/misc/gomodel.nix b/nixos/modules/services/misc/gomodel.nix
new file mode 100644
index 000000000000..25c80352b374
--- /dev/null
+++ b/nixos/modules/services/misc/gomodel.nix
@@ -0,0 +1,187 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  inherit (lib) types;
+
+  cfg = config.services.gomodel;
+  settingsFormat = pkgs.formats.yaml { };
+in
+{
+  options.services.gomodel = {
+    enable = lib.mkEnableOption "GoModel AI gateway";
+
+    package = lib.mkPackageOption pkgs "gomodel" { };
+
+    stateDir = lib.mkOption {
+      type = types.path;
+      default = "/var/lib/gomodel";
+      description = "State directory for GoModel (sqlite database, pid file, media, cache).";
+    };
+
+    port = lib.mkOption {
+      type = types.port;
+      default = 8080;
+      description = "Port which the GoModel HTTP server listens on.";
+    };
+
+    settings = lib.mkOption {
+      type = types.submodule {
+        freeformType = settingsFormat.type;
+        options = {
+          port = lib.mkOption {
+            type = types.nullOr types.port;
+            default = null;
+            description = ''
+              Port which the GoModel HTTP server listens on.
+              If `null` (the default), the value of `services.gomodel.port` is used.
+            '';
+          };
+        };
+      };
+      default = { };
+      example = lib.literalExpression ''
+        {
+          providers = [
+            {
+              name = "openai";
+              type = "openai";
+              api_key = "<your-api-key>";
+            }
+          ];
+        }
+      '';
+      description = ''
+        GoModel configuration, written to `config.yaml`.
+        See <https://github.com/ENTERPILOT/GoModel> for the available keys.
+      '';
+    };
+
+    environmentFiles = lib.mkOption {
+      type = types.listOf types.path;
+      default = [ ];
+      example = lib.literalExpression ''
+        [
+          "/run/secrets/gomodel.env"
+          "/run/secrets/gomodel-providers.env"
+        ]
+      '';
+      description = ''
+        Environment files passed to the systemd unit via the
+        `EnvironmentFile=` directive. Multiple files are accepted and
+        applied in the order given, so later files override earlier ones
+        for any variable they both set. Useful for passing secrets to
+        the service without baking them into the Nix store.
+      '';
+    };
+
+    openFirewall = lib.mkOption {
+      type = types.bool;
+      default = false;
+      description = ''
+        Whether to open the firewall for GoModel.
+        This adds `services.gomodel.port` to `networking.firewall.allowedTCPPorts`.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    systemd.tmpfiles.rules = [ "d '${cfg.stateDir}' 0700 - - - -" ];
+
+    systemd.services.gomodel = {
+      description = "GoModel AI gateway";
+      wantedBy = [ "multi-user.target" ];
+      after = [ "network.target" ];
+
+      serviceConfig =
+        let
+          # `settings.port` is a top-level convenience that maps to
+          # `server.port` in the YAML schema. The PORT environment variable
+          # is the highest-precedence source for the listen port (it is set
+          # unconditionally from `services.gomodel.port` above), so we only
+          # write `server.port` when the user explicitly opted in via
+          # `settings.port`. Anything else in `cfg.settings` is preserved.
+          # The top-level `port` key has to be removed before serialization
+          # — otherwise the submodule's `port = null` default leaks into the
+          # YAML and GoModel's strict parser rejects it as an unknown field.
+          configFile =
+            let
+              settingsWithoutPort = removeAttrs cfg.settings [ "port" ];
+              serverPortOverlay = lib.optionalAttrs (cfg.settings.port != null) {
+                server.port = cfg.settings.port;
+              };
+            in
+            settingsFormat.generate "gomodel-config.yaml" (settingsWithoutPort // serverPortOverlay);
+        in
+        {
+          Type = "simple";
+          DynamicUser = true;
+          StateDirectory = "gomodel";
+          StateDirectoryMode = "0700";
+          WorkingDirectory = cfg.stateDir;
+          ExecStartPre = [
+            "-${cfg.package}/bin/gomodel -version"
+            # GoModel auto-discovers `config.yaml` in the working directory
+            # (see `configFilePaths` in the upstream `config` package). It
+            # accepts no `-config` flag, so we expose the rendered YAML at
+            # `${cfg.stateDir}/config.yaml`. The source is already in the
+            # Nix store as a world-readable 0444 file, so a symlink avoids
+            # the ownership problem of an `install` run that lands on the
+            # host filesystem with a different uid than the dynamic user.
+            "+${pkgs.coreutils}/bin/ln -sfT ${configFile} ${cfg.stateDir}/config.yaml"
+          ];
+          ExecStart = lib.getExe cfg.package;
+          # Per systemd.exec(5), `Environment=` overrides `EnvironmentFile=`
+          # for any variable both define, so the operator port always wins.
+          # Change it via `services.gomodel.port` (or
+          # `services.gomodel.settings.port` for the YAML schema); the user's
+          # `environmentFiles` are reserved for secrets such as API keys
+          # that don't have a Nix-level knob.
+          Environment = "PORT=${toString cfg.port}";
+          EnvironmentFile = cfg.environmentFiles;
+          Restart = "on-failure";
+          RestartSec = 5;
+
+          # Hardening
+          CapabilityBoundingSet = [ "" ];
+          NoNewPrivileges = true;
+          ProtectSystem = "strict";
+          ProtectHome = true;
+          PrivateTmp = true;
+          PrivateDevices = true;
+          PrivateUsers = true;
+          ProtectHostname = true;
+          ProtectClock = true;
+          ProtectKernelTunables = true;
+          ProtectKernelModules = true;
+          ProtectKernelLogs = true;
+          ProtectControlGroups = true;
+          ProtectProc = "invisible";
+          ProcSubset = "pid";
+          RestrictAddressFamilies = [
+            "AF_INET"
+            "AF_INET6"
+            "AF_UNIX"
+          ];
+          RestrictNamespaces = true;
+          RestrictRealtime = true;
+          RestrictSUIDSGID = true;
+          LockPersonality = true;
+          SystemCallArchitectures = "native";
+          SystemCallFilter = [
+            "@system-service"
+            "~@privileged"
+            "~@resources"
+          ];
+          UMask = "0077";
+        };
+    };
+
+    networking.firewall = lib.mkIf cfg.openFirewall { allowedTCPPorts = [ cfg.port ]; };
+  };
+
+  meta.maintainers = [ lib.maintainers.ser ];
+}
diff --git a/pkgs/by-name/go/gomodel/package.nix b/pkgs/by-name/go/gomodel/package.nix
new file mode 100644
index 000000000000..e6f93385bd26
--- /dev/null
+++ b/pkgs/by-name/go/gomodel/package.nix
@@ -0,0 +1,86 @@
+{
+  lib,
+  buildGo127Module,
+  fetchFromGitHub,
+  nodejs,
+  npmHooks,
+  fetchNpmDeps,
+  nix-update-script,
+}:
+
+buildGo127Module (finalAttrs: {
+  pname = "gomodel";
+  version = "0.1.102";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "ENTERPILOT";
+    repo = "GoModel";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-luTaqxrq3NLVoHwzNfNBmo9K5EBQbakYXDrFfRhe/dQ=";
+  };
+
+  vendorHash = "sha256-qt98m3vLV7CJszsK7VjLxmv6JlrcS5hk0Z7E9DhA7S4=";
+  npmDeps = fetchNpmDeps {
+    src = "${finalAttrs.src}/web/dashboard";
+    hash = "sha256-sASMrE9jlS68Kymc5rhWsYysSiL2Na5pX1joloKXIUo=";
+  };
+
+  # paraglide-js plugins are resolved via `./node_modules/...` paths in
+  # `project.inlang/settings.json`, so no patchPhase is needed.
+
+  npmRoot = "web/dashboard";
+  nativeBuildInputs = [
+    nodejs
+    npmHooks.npmConfigHook
+  ];
+
+  overrideModAttrs = oldAttrs: {
+    # Do not add `npmConfigHook` to `goModules`
+    nativeBuildInputs = lib.remove npmHooks.npmConfigHook oldAttrs.nativeBuildInputs;
+    # Do not run `preBuild` when building `goModules`
+    preBuild = null;
+  };
+
+  # Tests require network services (Redis, Postgres, etc.)
+  doCheck = false;
+
+  # nixpkgs has Go 1.27.1; go.mod requires 1.27.2 (a patch release with no
+  # new language features). Lower the directive to match the available
+  # toolchain. `go mod tidy` later will restore the real value.
+  prePatch = ''
+    sed -i 's/^go 1\.27\.2$/go 1.27.1/' go.mod
+  '';
+
+  preBuild = ''
+    npm --prefix="$npmRoot" run build
+  '';
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/enterpilot/gomodel/internal/version.Version=${finalAttrs.version}"
+    "-X github.com/enterpilot/gomodel/internal/version.Commit=v${finalAttrs.version}"
+    "-X github.com/enterpilot/gomodel/internal/version.Date=1970-01-01T00:00:00Z"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Fastest and most resource-efficient AI gateway with caching, cost tracking, budgets, rate limits, virtual models, failover, MCP gateway, plugins and workflows";
+    longDescription = ''
+      GoModel is an OpenAI- and Anthropic-compatible AI gateway written in Go.
+      It is positioned as a faster, leaner alternative to LiteLLM and Portkey,
+      with built-in support for many LLM providers, request caching, cost
+      tracking, budgets, rate limits, virtual models, automatic failover,
+      provider rotation, an MCP gateway, a plugin system, and a Svelte-based
+      web dashboard.
+    '';
+    homepage = "https://github.com/ENTERPILOT/GoModel";
+    changelog = "https://github.com/ENTERPILOT/GoModel/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.ser ];
+    mainProgram = "gomodel";
+  };
+})
