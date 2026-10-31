From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos.falco: init
Date: Sat, 31 Oct 2026 23:34:57 +0000
Message-ID: <581587.patch.a2b14e641277@nixpkgs.nixlore.dev>
In-Reply-To: <581587@nixpkgs.nixlore.dev>
References: <581587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581587/commits/a2b14e64127711409038cdd1506fad3e06c610bf
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/redirects.json               |  21 ++
 .../manual/release-notes/rl-2611.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/security/falco.md      | 211 ++++++++++++++++++
 nixos/modules/services/security/falco.nix     | 191 ++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/falco.nix                         |  97 ++++++++
 pkgs/by-name/fa/falco/package.nix             |  10 +-
 8 files changed, 531 insertions(+), 3 deletions(-)
 create mode 100644 nixos/modules/services/security/falco.md
 create mode 100644 nixos/modules/services/security/falco.nix
 create mode 100644 nixos/tests/falco.nix

diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index e18af1ce9c2f..65de2d968e26 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -2990,5 +2990,26 @@
   ],
   "module-garm-setup": [
     "index.html#module-garm-setup"
+  ],
+  "module-services-falco": [
+    "index.html#module-services-falco"
+  ],
+  "module-services-falco-basic-usage": [
+    "index.html#module-services-falco-basic-usage"
+  ],
+  "module-services-falco-configuration": [
+    "index.html#module-services-falco-configuration"
+  ],
+  "module-services-falco-rules": [
+    "index.html#module-services-falco-rules"
+  ],
+  "module-services-falco-outputs": [
+    "index.html#module-services-falco-outputs"
+  ],
+  "module-services-falco-webserver": [
+    "index.html#module-services-falco-webserver"
+  ],
+  "module-services-falco-best-practices": [
+    "index.html#module-services-falco-best-practices"
   ]
 }
diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 27f023a143ee..a4160507a89c 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -109,6 +109,8 @@
 
 - [Pumpkin](https://pumpkinmc.org/), a Minecraft server implementation written entirely in Rust, focused on performance and configurability. Available as [services.pumpkin](#opt-services.pumpkin.enable).
 
+- [Falco](https://falco.org), a cloud native runtime security tool that detects unexpected behavior from kernel events through a modern eBPF probe. Available as [services.falco](#opt-services.falco.enable).
+
 - [feishin](https://github.com/jeffvli/feishin), a modern self-hosted music player. Available as [services.feishin](#opt-services.feishin.enable).
 
 - [Aurral](https://aurral.org), a Lidarr companion for self-hosted music discovery. Available as [services.aurral](#opt-services.aurral.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 4b666b37bbe0..3ad98c0ea946 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1579,6 +1579,7 @@
   ./services/security/endlessh.nix
   ./services/security/esdm.nix
   ./services/security/fail2ban.nix
+  ./services/security/falco.nix
   ./services/security/fprintd.nix
   ./services/security/haveged.nix
   ./services/security/hockeypuck.nix
diff --git a/nixos/modules/services/security/falco.md b/nixos/modules/services/security/falco.md
new file mode 100644
index 000000000000..303be5ef79e8
--- /dev/null
+++ b/nixos/modules/services/security/falco.md
@@ -0,0 +1,211 @@
+# Falco {#module-services-falco}
+
+[Falco](https://falco.org) is a runtime security tool. It watches the system
+calls made on the host and in its containers through an eBPF probe, evaluates
+them against a set of rules, and emits an alert when one matches: a shell
+opened in a container, a sensitive file read by an unexpected program, a binary
+written below `/etc`.
+
+This module runs Falco with the modern eBPF probe, which is built into the
+package and needs no kernel module. It requires a kernel of at least 5.8 with
+BTF, which every NixOS kernel provides. The kernel module and the legacy eBPF
+probe are not supported.
+
+## Basic usage {#module-services-falco-basic-usage}
+
+```nix
+{ services.falco.enable = true; }
+```
+
+This starts `falco.service` with the stock rules from
+[falcosecurity/rules](https://github.com/falcosecurity/rules), which are
+pinned by the package, and with the `container` plugin, which adds the
+container and image to every event. Alerts are written to the journal:
+
+```ShellSession
+$ journalctl -u falco -f
+```
+
+The `falco` command is installed as well, to list what is being checked:
+
+```ShellSession
+$ falco -c /etc/falco/falco.yaml --list
+```
+
+## Configuration {#module-services-falco-configuration}
+
+[](#opt-services.falco.settings) is the content of `falco.yaml`, written as Nix.
+Every key of the [reference](https://falco.org/docs/reference/daemon/config-options/)
+is available. The module sets the keys it needs to load the stock rules and the
+container plugin; lists you add to those are appended to them.
+
+```nix
+{
+  services.falco = {
+    enable = true;
+    settings = {
+      # Drop everything below this priority.
+      priority = "warning";
+      json_output = true;
+    };
+  };
+}
+```
+
+## Writing rules {#module-services-falco-rules}
+
+[](#opt-services.falco.rules) holds rule files, each the YAML list that Falco
+reads, written as Nix. The attribute name is the file name. Rules, macros and
+lists can be mixed in a file:
+
+```nix
+{
+  services.falco.rules."50-local" = [
+    {
+      list = "admin_tools";
+      items = [
+        "kubectl"
+        "helm"
+      ];
+    }
+    {
+      macro = "admin_tool";
+      condition = "proc.name in (admin_tools)";
+    }
+    {
+      rule = "Admin tool in container";
+      desc = "An admin tool ran inside a container";
+      condition = "spawned_process and container and admin_tool";
+      output = "Admin tool in container (proc=%proc.cmdline image=%container.image.repository)";
+      priority = "NOTICE";
+      tags = [
+        "container"
+        "local"
+      ];
+    }
+  ];
+}
+```
+
+Files are loaded after the stock rules, in the lexical order of their names, so
+they can use the stock macros and lists and can override them. Prefer an
+override to a copy of the stock rule, which would stop receiving fixes:
+
+```nix
+{
+  services.falco.rules."60-tuning" = [
+    # A known program that is allowed to read sensitive files.
+    {
+      macro = "user_known_read_sensitive_files_activities";
+      condition = "(proc.name = backup-agent)";
+      override.condition = "replace";
+    }
+    # Extend a stock rule instead of redefining it.
+    {
+      rule = "Terminal shell in container";
+      condition = "and not container.image.repository = registry.example.com/debug-tools";
+      override.condition = "append";
+    }
+  ];
+}
+```
+
+See the [rules reference](https://falco.org/docs/concepts/rules/) for the
+format, and the stock rules for the macros meant to be overridden (the
+`user_known_*` ones).
+
+::: {.note}
+The configuration and every rule file that is a store path are validated with
+`falco --validate` while the system is built. A rule that does not compile, or
+an override with nothing to override, fails `nixos-rebuild` instead of the
+service. Rule files that are runtime paths in `rules_files`, such as a
+directory under `/var/lib`, cannot be checked and are left to Falco.
+:::
+
+## Outputs {#module-services-falco-outputs}
+
+Alerts go to the journal through standard output. Falco can write them to more
+places at once; use JSON when something else reads them:
+
+```nix
+{
+  services.falco.settings = {
+    json_output = true;
+
+    # A file, for a log shipper such as vector or promtail. The unit's
+    # LogsDirectory makes /var/log/falco writable.
+    file_output = {
+      enabled = true;
+      keep_alive = true;
+      filename = "/var/log/falco/events.json";
+    };
+
+    # A webhook, such as a Falcosidekick instance.
+    http_output = {
+      enabled = true;
+      url = "http://127.0.0.1:2801/";
+    };
+  };
+}
+```
+
+Falco does not rotate the file it writes. After rotating it, have Falco reopen
+it with `systemctl kill --signal=SIGUSR1 falco`.
+
+## Health and metrics {#module-services-falco-webserver}
+
+The embedded web server is disabled, and listens on the loopback address when
+enabled. It serves a health endpoint, and Prometheus metrics when asked:
+
+```nix
+{
+  services.falco.settings = {
+    webserver = {
+      enabled = true;
+      prometheus_metrics_enabled = true;
+    };
+    metrics.enabled = true;
+  };
+}
+```
+
+```ShellSession
+$ curl http://127.0.0.1:8765/healthz
+$ curl http://127.0.0.1:8765/metrics
+```
+
+## Best practices {#module-services-falco-best-practices}
+
+- **Let it fail at build time.** Keep rules in [](#opt-services.falco.rules) so
+  that they are validated by the build. A typo in a macro name then never
+  reaches the machine.
+
+- **Override, do not copy.** Tune the stock rules with an `override`, ideally
+  through their `user_known_*` macros. Rules and macros are updated with the
+  package, and an override keeps working across the update; a copy does not.
+
+- **Start from the alerts you get.** The stock rules are broad, and the first
+  days are noisy. Add exceptions for the programs you know until what is left
+  is worth reading, then raise `priority` to hide the rest.
+
+- **Send alerts where someone will see them.** An alert in the journal is only
+  found by looking. Forward them with `file_output` or `http_output` to the
+  system that pages you.
+
+- **Keep the web server on the loopback address.** It has no authentication.
+  If Prometheus scrapes it from another host, restrict the port in the firewall
+  instead of listening on `0.0.0.0`.
+
+- **Update the rules with the package.** The stock rules are those of the
+  package version, so updating `nixpkgs` updates them. Rules are not fetched
+  at runtime, so what is deployed is what was built and validated.
+
+- **Watch for dropped events.** On a host with a heavy syscall load, Falco can
+  fall behind and drops events; it logs this and, with `metrics` enabled,
+  counts it. Raise `engine.modern_ebpf.buf_size_preset` first. Falco is only
+  as good as the events it sees.
+
+- **Do not widen the unit.** The service runs with only the four capabilities
+  the modern eBPF probe needs (`CAP_BPF`, `CAP_PERFMON`, `CAP_SYS_PTRACE` and
+  `CAP_SYS_RESOURCE`), a read-only file system and no new privileges. Those
+  are enough, and the probe is the sensitive part, not the process around it.
diff --git a/nixos/modules/services/security/falco.nix b/nixos/modules/services/security/falco.nix
new file mode 100644
index 000000000000..8fdf071762a6
--- /dev/null
+++ b/nixos/modules/services/security/falco.nix
@@ -0,0 +1,191 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.falco;
+  settingsFormat = pkgs.formats.yaml { };
+
+  stockRules = "${cfg.package}/etc/falco/falco_rules.yaml";
+
+  customRules = lib.mapAttrsToList (
+    name: rules: settingsFormat.generate "${name}.yaml" rules
+  ) cfg.rules;
+
+  # Only store paths can be checked at build time; a runtime directory in
+  # `rules_files` is left to Falco.
+  checkedRules = lib.filter (lib.hasPrefix builtins.storeDir) cfg.settings.rules_files;
+
+  # A rule that does not compile fails the build instead of the service.
+  configFile =
+    pkgs.runCommand "falco.yaml"
+      {
+        nativeBuildInputs = [ cfg.package ];
+        config = settingsFormat.generate "falco.yaml" cfg.settings;
+      }
+      ''
+        falco -c $config ${lib.concatMapStringsSep " " (rules: "-V ${rules}") checkedRules}
+        cp $config $out
+      '';
+in
+{
+  options.services.falco = {
+    enable = lib.mkEnableOption "Falco, a runtime security tool that detects unexpected behavior from kernel events";
+
+    package = lib.mkPackageOption pkgs "falco" { };
+
+    settings = lib.mkOption {
+      type = settingsFormat.type;
+      default = { };
+      example = lib.literalExpression ''
+        {
+          json_output = true;
+          priority = "warning";
+          file_output = {
+            enabled = true;
+            filename = "/var/log/falco/events.json";
+          };
+        }
+      '';
+      description = ''
+        Contents of `falco.yaml`. See the
+        [configuration reference](https://falco.org/docs/reference/daemon/config-options/)
+        for all keys.
+
+        Only what is set here is written, not the example file shipped with
+        Falco, so a key you leave out takes Falco's built-in default. The module
+        sets `rules_files`, `load_plugins` and `plugins` so that the stock rules
+        and the `container` plugin are loaded. Lists you add to these are
+        appended to them; use `lib.mkForce` to replace them.
+
+        Output goes to the journal by default. `syslog_output` and the
+        `webserver` are disabled, since the former would log every alert twice
+        and the latter listens on all interfaces upstream.
+      '';
+    };
+
+    rules = lib.mkOption {
+      type = lib.types.attrsOf settingsFormat.type;
+      default = { };
+      example = lib.literalExpression ''
+        {
+          "50-local" = [
+            {
+              rule = "Write below /etc by a build";
+              desc = "A build modified /etc";
+              condition = "evt.type in (open, openat, openat2) and evt.is_open_write=true and fd.name startswith /etc/ and proc.name = nix-daemon";
+              output = "Build wrote to /etc (file=%fd.name proc=%proc.name)";
+              priority = "WARNING";
+            }
+          ];
+        }
+      '';
+      description = ''
+        Rule files, each given as the YAML list of rules, macros and lists that
+        Falco reads. The attribute name becomes the file name.
+
+        Files are loaded after the stock rules, in the lexical order of their
+        names. Overrides of a stock rule or macro (`override` or `append`) must
+        therefore come from here, not from the stock file itself. Prefix the
+        names with a number to control the order.
+
+        See the [rules reference](https://falco.org/docs/concepts/rules/) for
+        the format.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    assertions = [
+      {
+        assertion =
+          !(lib.elem cfg.settings.engine.kind [
+            "kmod"
+            "ebpf"
+          ]);
+        message = ''
+          services.falco only supports the modern eBPF probe, which is built
+          into the package: `settings.engine.kind` cannot be "${cfg.settings.engine.kind}".
+        '';
+      }
+    ];
+
+    services.falco.settings = {
+      rules_files = [ stockRules ] ++ customRules;
+      load_plugins = [ "container" ];
+      plugins = [
+        {
+          name = "container";
+          library_path = "${cfg.package}/share/falco/plugins/libcontainer.so";
+          init_config = {
+            label_max_len = 100;
+            with_size = false;
+          };
+        }
+      ];
+
+      engine.kind = lib.mkDefault "modern_ebpf";
+
+      # Reloading is the unit's job, on a changed configuration.
+      watch_config_files = lib.mkDefault false;
+
+      # Alerts and logs go to the journal, so syslog would only repeat them.
+      stdout_output.enabled = lib.mkDefault true;
+      log_stderr = lib.mkDefault true;
+      syslog_output.enabled = lib.mkDefault false;
+      log_syslog = lib.mkDefault false;
+
+      webserver = {
+        enabled = lib.mkDefault false;
+        listen_address = lib.mkDefault "127.0.0.1";
+      };
+
+      # Falco refuses to start with metrics enabled and no interval.
+      metrics.interval = lib.mkDefault "1h";
+    };
+
+    environment.etc."falco/falco.yaml".source = configFile;
+    environment.systemPackages = [ cfg.package ];
+
+    systemd.services.falco = {
+      description = "Falco runtime security";
+      documentation = [ "https://falco.org/docs/" ];
+      wantedBy = [ "multi-user.target" ];
+      reloadTriggers = [ configFile ];
+
+      serviceConfig = {
+        ExecStart = "${lib.getExe cfg.package} -c /etc/falco/falco.yaml";
+        # Falco re-reads its configuration and rules on SIGHUP.
+        ExecReload = "${lib.getExe' pkgs.coreutils "kill"} -HUP $MAINPID";
+        Restart = "on-failure";
+        LogsDirectory = "falco";
+
+        # The least privileged set for the modern eBPF probe, see
+        # https://falco.org/docs/setup/container/#docker-least-privileged
+        CapabilityBoundingSet = [
+          "CAP_BPF"
+          "CAP_PERFMON"
+          "CAP_SYS_PTRACE"
+          "CAP_SYS_RESOURCE"
+        ];
+        NoNewPrivileges = true;
+        ProtectSystem = "strict";
+        ProtectHome = true;
+        PrivateTmp = true;
+        ProtectKernelModules = true;
+        ProtectClock = true;
+        ProtectControlGroups = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        LockPersonality = true;
+      };
+    };
+  };
+
+  meta = {
+    doc = ./falco.md;
+    maintainers = with lib.maintainers; [ happysalada ];
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 2c604f9f3bc2..06098226e06c 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -634,6 +634,7 @@ in
   facter = runTest ./facter;
   fail2ban = runTest ./fail2ban.nix;
   fakeroute = runTest ./fakeroute.nix;
+  falco = runTest ./falco.nix;
   fancontrol = runTest ./fancontrol.nix;
   fanout = runTest ./fanout.nix;
   fastnetmon-advanced = runTest ./fastnetmon-advanced.nix;
diff --git a/nixos/tests/falco.nix b/nixos/tests/falco.nix
new file mode 100644
index 000000000000..98f0945ea6d6
--- /dev/null
+++ b/nixos/tests/falco.nix
@@ -0,0 +1,97 @@
+{ lib, ... }:
+let
+  rule = name: file: {
+    rule = name;
+    desc = "Test rule for ${name}";
+    condition = "evt.type in (open, openat, openat2) and fd.name = ${file}";
+    output = "${name} (proc=%proc.name file=%fd.name container=%container.id)";
+    priority = "WARNING";
+    tags = [ "test" ];
+  };
+in
+{
+  name = "falco";
+  meta.maintainers = with lib.maintainers; [ happysalada ];
+
+  nodes.machine = {
+    services.falco = {
+      enable = true;
+
+      settings = {
+        priority = "warning";
+        json_output = true;
+        file_output = {
+          enabled = true;
+          keep_alive = true;
+          filename = "/var/log/falco/events.json";
+        };
+        webserver = {
+          enabled = true;
+          prometheus_metrics_enabled = true;
+        };
+        metrics.enabled = true;
+      };
+
+      rules = {
+        "50-test" = [ (rule "First file touched" "/tmp/first") ];
+
+        # The overrides shown in the manual; they only compile after the stock rules.
+        "60-tuning" = [
+          {
+            macro = "user_known_read_sensitive_files_activities";
+            condition = "(proc.name = backup-agent)";
+            override.condition = "replace";
+          }
+          {
+            rule = "Terminal shell in container";
+            condition = "and not container.image.repository = registry.example.com/debug-tools";
+            override.condition = "append";
+          }
+        ];
+      };
+    };
+
+    specialisation.second-rule.configuration.services.falco.rules."50-test" = [
+      (rule "Second file touched" "/tmp/second")
+    ];
+  };
+
+  testScript = ''
+    import json
+
+    # The probe attaches some time after the unit has started, so events are
+    # triggered until one is seen.
+    def fires(rule, trigger):
+        machine.wait_until_succeeds(f"{trigger}; grep -q '{rule}' /var/log/falco/events.json")
+        return json.loads(machine.succeed(f"grep '{rule}' /var/log/falco/events.json | tail -n 1"))
+
+    machine.wait_for_unit("falco.service")
+    machine.wait_for_open_port(8765)
+
+    with subtest("serves health and metrics"):
+        machine.succeed("curl -sf http://127.0.0.1:8765/healthz | grep -q ok")
+        machine.wait_until_succeeds("curl -sf http://127.0.0.1:8765/metrics | grep -q falcosecurity")
+
+    with subtest("fires a rule, enriched by the container plugin"):
+        event = fires("First file touched", "touch /tmp/first")
+        assert event["priority"] == "Warning", event
+        assert event["output_fields"]["proc.name"] == "touch", event
+        assert event["output_fields"]["container.id"] == "host", event
+
+    with subtest("loads the stock rules and logs to the journal"):
+        machine.wait_until_succeeds(
+            "cat /etc/shadow > /dev/null; journalctl -u falco -o cat | grep -q 'Read sensitive file untrusted'"
+        )
+
+    with subtest("reopens its output file on SIGUSR1"):
+        machine.succeed("mv /var/log/falco/events.json /var/log/falco/events.old")
+        machine.succeed("systemctl kill --signal=SIGUSR1 falco.service")
+        fires("First file touched", "touch /tmp/first")
+
+    with subtest("reloads changed rules without restarting"):
+        pid = machine.succeed("systemctl show -p MainPID --value falco.service")
+        machine.succeed("/run/booted-system/specialisation/second-rule/bin/switch-to-configuration test")
+        assert pid == machine.succeed("systemctl show -p MainPID --value falco.service"), "falco was restarted"
+        fires("Second file touched", "touch /tmp/second")
+  '';
+}
diff --git a/pkgs/by-name/fa/falco/package.nix b/pkgs/by-name/fa/falco/package.nix
index 39d6d11d3535..9b28054933ba 100644
--- a/pkgs/by-name/fa/falco/package.nix
+++ b/pkgs/by-name/fa/falco/package.nix
@@ -7,7 +7,7 @@
   pkg-config,
   perl,
   falco-plugin-container,
-  clang,
+  llvmPackages_19,
   bpftools,
   libbpf,
   elfutils,
@@ -83,8 +83,12 @@ stdenv.mkDerivation (finalAttrs: {
     cmake
     pkg-config
     perl
-    # modern eBPF probe: compiled with clang, skeleton generated by bpftool
-    clang
+    # modern eBPF probe: compiled with clang, skeleton generated by bpftool.
+    # Not newer than 19: from clang 20 the probe has programs the verifier
+    # rejects at its 1M instruction limit (dump_task, t2_sched_p_exec on 6.18
+    # and 7.x, sendmmsg_x from clang 21), so falco starts slowly or not at all.
+    # https://github.com/falcosecurity/libs/issues/3081
+    llvmPackages_19.clang
     bpftools
   ];
 
