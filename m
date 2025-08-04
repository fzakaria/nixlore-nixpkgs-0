From: "ibizaman" <ibizaman@tiserbox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/mitmdump: init
Date: Mon, 04 Aug 2025 12:46:45 +0000
Message-ID: <430912.patch.5f12db59c9fa@nixpkgs.nixlore.dev>
In-Reply-To: <430912@nixpkgs.nixlore.dev>
References: <430912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430912/commits/5f12db59c9fa94785708009913b19ed9cb36089b
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 .../modules/services/networking/mitmdump.nix  | 175 ++++++++++++++++++
 .../services/networking/mitmdump/wrapper.py   |  63 +++++++
 4 files changed, 241 insertions(+)
 create mode 100644 nixos/modules/services/networking/mitmdump.nix
 create mode 100644 nixos/modules/services/networking/mitmdump/wrapper.py

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index fbe2ccd028a3..3fcb8647b22a 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -205,6 +205,8 @@
 
 - [stash-clipboard](https://github.com/NotAShelf/stash), a Wayland clipboard "manager" with fast persistent history and multi-media support. Available as [services.stash-clipboard](#opt-services.stash-clipboard.enable).
 
+- [Mitmdump](https://docs.mitmproxy.org/stable/), a set of tools that provide an interactive, SSL/TLS-capable intercepting proxy for HTTP/1, HTTP/2, and WebSockets. Available as [services.mitmdump.instances](#opt-services.mitmdump.instances) which is used to create one or more instances of mitmdump as reverse proxy to debug network communication.
+
 - [OO7](https://github.com/linux-credentials/oo7) is a desktop-agnostic Secret Service provider. Available as [services.oo7](#opt-services.oo7.enable)
 
 - [rosec](https://github.com/jmylchreest/rosec), a secrets daemon implementing the freedesktop.org Secret Service API with modular backend providers. It can automatically unlock the user's vault on login via PAM. Available as [services.rosec](#opt-services.rosec.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 59dd740dd54c..4384a18124d5 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1348,6 +1348,7 @@
   ./services/networking/minidlna.nix
   ./services/networking/miniupnpd.nix
   ./services/networking/miredo.nix
+  ./services/networking/mitmdump.nix
   ./services/networking/mjpg-streamer.nix
   ./services/networking/mmsd.nix
   ./services/networking/modemmanager.nix
diff --git a/nixos/modules/services/networking/mitmdump.nix b/nixos/modules/services/networking/mitmdump.nix
new file mode 100644
index 000000000000..87bbb9432d4d
--- /dev/null
+++ b/nixos/modules/services/networking/mitmdump.nix
@@ -0,0 +1,175 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  inherit (lib)
+    mapAttrs'
+    mkOption
+    nameValuePair
+    types
+    ;
+  inherit (types)
+    attrsOf
+    listOf
+    path
+    port
+    submodule
+    str
+    ;
+
+  cfg = config.services.mitmdump;
+
+  mitmdumpScript = pkgs.writers.writePython3Bin "mitmdump" {
+    libraries =
+      let
+        p = pkgs.python3Packages;
+      in
+      [
+        p.systemd-python
+      ];
+    flakeIgnore = [ "E501" ];
+  } ./mitmdump/wrapper.py;
+in
+{
+  options.services.mitmdump = {
+    addons = mkOption {
+      type = attrsOf path;
+      default = [ ];
+      description = ''
+        Addons available to the be added to the mitmdump instance.
+
+        To enabled one, add it to the `enabledAddons` option.
+      '';
+    };
+
+    instances = mkOption {
+      default = { };
+      description = "Mitmdump instance.";
+      type = attrsOf (
+        submodule (
+          { name, ... }:
+          {
+            options = {
+              package = lib.mkPackageOption pkgs "mitmproxy" { };
+
+              serviceName = mkOption {
+                type = str;
+                description = ''
+                  Name of the mitmdump system service.
+                '';
+                default = "mitmdump-${name}.service";
+                readOnly = true;
+              };
+
+              listenHost = mkOption {
+                type = str;
+                default = "127.0.0.1";
+                description = ''
+                  Host the mitmdump instance will connect on.
+                '';
+              };
+
+              listenPort = mkOption {
+                type = port;
+                description = ''
+                  Port the mitmdump instance will listen on.
+
+                  The upstream port from the client's perspective.
+                '';
+              };
+
+              upstreamHost = mkOption {
+                type = str;
+                default = "http://127.0.0.1";
+                description = ''
+                  Host the mitmdump instance will connect to.
+
+                  If only an IP or domain is provided,
+                  mitmdump will default to connect using HTTPS.
+                  If this is not wanted, prefix the IP or domain with the 'http://' protocol.
+                '';
+              };
+
+              upstreamPort = mkOption {
+                type = port;
+                description = ''
+                  Port the mitmdump instance will connect to.
+
+                  The port the server is listening on.
+                '';
+              };
+
+              after = mkOption {
+                type = listOf str;
+                default = [ ];
+                description = ''
+                  Systemd services that must be started before this mitmdump proxy instance.
+
+                  You are guaranteed the mitmdump is listening on the `listenPort`
+                  when its systemd service has started.
+                '';
+              };
+
+              enabledAddons = mkOption {
+                type = listOf path;
+                default = [ ];
+                description = ''
+                  Addons to enable on this mitmdump instance.
+                '';
+                example = lib.literalExpression "[ config.services.mitmdump.addons.logger ]";
+              };
+
+              extraArgs = mkOption {
+                type = listOf str;
+                default = [ ];
+                description = ''
+                  Extra arguments to pass to the mitmdump instance.
+
+                  See upstream [manual](https://docs.mitmproxy.org/stable/concepts/options/#flow_detail) for all possible options.
+                '';
+                example = lib.literalExpression ''[ "--set" "verbose_pattern=/api" ]'';
+              };
+            };
+          }
+        )
+      );
+    };
+  };
+
+  config = {
+    systemd.services = mapAttrs' (
+      name: cfg':
+      nameValuePair "mitmdump-${name}" {
+        environment = {
+          "HOME" = "/var/lib/private/mitmdump-${name}";
+          "MITMDUMP_BIN" = "${cfg'.package}/bin/mitmdump";
+        };
+        serviceConfig = {
+          Type = "notify";
+          Restart = "on-failure";
+          StandardOutput = "journal";
+          StandardError = "journal";
+
+          DynamicUser = true;
+          WorkingDirectory = "/var/lib/mitmdump-${name}";
+          StateDirectory = "mitmdump-${name}";
+
+          ExecStart =
+            let
+              addons = lib.concatMapStringsSep " " (addon: "-s ${addon}") cfg'.enabledAddons;
+              extraArgs = lib.concatStringsSep " " cfg'.extraArgs;
+            in
+            "${lib.getExe mitmdumpScript} --listen_host ${cfg'.listenHost} --listen_port ${toString cfg'.listenPort} --upstream_host ${cfg'.upstreamHost} --upstream_port ${toString cfg'.upstreamPort} ${addons} ${extraArgs}";
+        };
+        requires = cfg'.after;
+        after = cfg'.after;
+        wantedBy = [ "multi-user.target" ];
+      }
+    ) cfg.instances;
+  };
+
+  meta.maintainers = lib.maintainers.ibizaman;
+}
diff --git a/nixos/modules/services/networking/mitmdump/wrapper.py b/nixos/modules/services/networking/mitmdump/wrapper.py
new file mode 100644
index 000000000000..cf346329fc45
--- /dev/null
+++ b/nixos/modules/services/networking/mitmdump/wrapper.py
@@ -0,0 +1,63 @@
+from systemd.daemon import notify
+import argparse
+import logging
+import os
+import subprocess
+import socket
+import sys
+import time
+
+
+logging.basicConfig(level=logging.INFO, format='%(message)s')
+
+
+def wait_for_port(host, port, timeout=10):
+    deadline = time.time() + timeout
+    while time.time() < deadline:
+        try:
+            with socket.create_connection((host, port), timeout=0.5):
+                return True
+        except Exception:
+            time.sleep(0.1)
+    return False
+
+
+def flatten(xss):
+    return [x for xs in xss for x in xs]
+
+
+parser = argparse.ArgumentParser()
+parser.add_argument("--listen_host", default="127.0.0.1", help="Host mitmdump will listen on")
+parser.add_argument("--listen_port", required=True, help="Port mitmdump will listen on")
+parser.add_argument("--upstream_host", default="http://127.0.0.1", help="Host mitmdump will connect to for upstream. Example: http://127.0.0.1 or https://otherhost")
+parser.add_argument("--upstream_port", required=True, help="Port mitmdump will connect to for upstream")
+args, rest = parser.parse_known_args()
+
+MITMDUMP_BIN = os.environ.get("MITMDUMP_BIN")
+if MITMDUMP_BIN is None:
+    raise Exception("MITMDUMP_BIN env var must be set to the path of the mitmdump binary")
+
+logging.info(f"Waiting for upstream address '{args.upstream_host}:{args.upstream_port}' to be up.")
+wait_for_port(args.upstream_host, args.upstream_port, timeout=10)
+logging.info(f"Upstream address '{args.upstream_host}:{args.upstream_port}' is up.")
+
+proc = subprocess.Popen(
+    [
+        MITMDUMP_BIN,
+        "--listen-host", args.listen_host,
+        "-p", args.listen_port,
+        "--mode", f"reverse:{args.upstream_host}:{args.upstream_port}",
+    ] + rest,
+    stdout=sys.stdout,
+    stderr=sys.stderr,
+)
+
+logging.info(f"Waiting for mitmdump instance to start on port {args.listen_port}.")
+if wait_for_port("127.0.0.1", args.listen_port, timeout=10):
+    logging.info(f"Mitmdump is started on port {args.listen_port}.")
+    notify("READY=1")
+else:
+    proc.terminate()
+    exit(1)
+
+proc.wait()
