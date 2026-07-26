From: "nemoola" <144327005+nemoola@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/tests/tailscale-serve: exercise the real Tailscale CLI
Date: Sun, 26 Jul 2026 16:48:40 +0000
Message-ID: <546003.patch.353a10a2d5cf@nixpkgs.nixlore.dev>
In-Reply-To: <546003@nixpkgs.nixlore.dev>
References: <546003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546003/commits/353a10a2d5cf58a1fcc76738203c915862ff1621
X-GitHub-Login: nemoola
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode (GPT-6.2 Sol)
---
 nixos/tests/tailscale-serve.nix | 111 ++++++++++++++++----------------
 1 file changed, 54 insertions(+), 57 deletions(-)

diff --git a/nixos/tests/tailscale-serve.nix b/nixos/tests/tailscale-serve.nix
index ebf5b2bbf2de..ed5622afa135 100644
--- a/nixos/tests/tailscale-serve.nix
+++ b/nixos/tests/tailscale-serve.nix
@@ -1,76 +1,73 @@
 { lib, pkgs, ... }:
 
 let
-  # Keep the real daemon and upstream units; control readiness via the CLI.
-  tailscaleCli = pkgs.writeShellScriptBin "tailscale" ''
-    case "$1 ''${2:-}" in
-      "wait ")
-        ${lib.getExe' pkgs.coreutils "touch"} /run/tailscale-wait-started
-        while [[ ! -e /run/tailscale-ready ]]; do
-          ${lib.getExe' pkgs.coreutils "sleep"} 0.1
-        done
-        ;;
-      "serve set-config")
-        ${lib.getExe' pkgs.coreutils "touch"} /run/tailscale-serve-called
-        test -e /run/tailscale-ready
-        ;;
-      *)
-        exit 1
-        ;;
-    esac
-  '';
-  waitUnit = "lib/systemd/system/tailscale-wait-online.service";
-  tailscaleTestPackage = pkgs.symlinkJoin {
-    name = "tailscale-serve-test-package";
-    paths = [ pkgs.tailscale ];
-    postBuild = ''
-      rm "$out/bin/tailscale" "$out/${waitUnit}"
-      ln -s "${lib.getExe tailscaleCli}" "$out/bin/tailscale"
-      substitute "${pkgs.tailscale}/${waitUnit}" "$out/${waitUnit}" \
-        --replace-fail "${lib.getExe pkgs.tailscale}" "${lib.getExe tailscaleCli}"
-    '';
-    meta.mainProgram = "tailscale";
-  };
+  # Reuse the isolated control server and its client TLS configuration.
+  headscaleNodes = (import ./headscale.nix { inherit lib pkgs; }).nodes;
 in
 {
   name = "tailscale-serve";
 
-  nodes.machine = {
-    services.tailscale = {
-      enable = true;
-      package = tailscaleTestPackage;
-      disableUpstreamLogging = true;
-      serve.enable = true;
-      serve.services.test.endpoints."tcp:80" = "http://127.0.0.1:8080";
+  nodes = {
+    inherit (headscaleNodes) headscale;
+    client = {
+      imports = [ headscaleNodes.peer1 ];
+      services.tailscale = {
+        disableUpstreamLogging = true;
+        serve = {
+          enable = true;
+          services.example = {
+            # Verify the local Serve configuration without advertising it to the control server.
+            advertised = false;
+            endpoints."tcp:80" = "http://127.0.0.1:8080";
+          };
+        };
+      };
     };
-
-    systemd.services.tailscale-wait-online.serviceConfig.TimeoutStartSec = "20s";
   };
 
   testScript = ''
+    import json
+    import shlex
     from datetime import timedelta
 
-    timeout = timedelta(minutes=1)
+    serve_unit = "tailscale-serve.service"
+
+    def assert_serve_waiting_for_tailscale():
+        jobs = client.succeed(f"systemctl list-jobs --before --full --no-legend {serve_unit}")
+        t.assertIn("tailscale-online.target/start", jobs)
+
 
-    with subtest("Serve waits for readiness at boot"):
-        machine.wait_until_succeeds(
-            "test -e /run/tailscale-wait-started || test -e /run/tailscale-serve-called",
-            timeout=timeout,
+    headscale.wait_for_unit("headscale.service")
+    headscale.wait_for_open_port(443)
+    headscale.succeed("headscale users create test")
+    auth_key = headscale.succeed("headscale preauthkeys -u 1 create").strip()
+
+    with subtest("Serve waits for Tailscale before login"):
+        client.wait_for_unit("tailscaled.service")
+        assert_serve_waiting_for_tailscale()
+
+    with subtest("Serve applies its configuration once Tailscale is ready"):
+        client.succeed(
+            f"tailscale up --login-server=https://headscale --auth-key={shlex.quote(auth_key)}"
+        )
+        client.wait_for_unit(serve_unit, timeout=timedelta(minutes=1))
+        serve_config = json.loads(client.succeed("tailscale serve get-config --all"))
+        t.assertEqual(
+            serve_config["services"]["svc:example"]["endpoints"],
+            {"tcp:80": "http://127.0.0.1:8080"},
         )
-        machine.succeed("test ! -e /run/tailscale-serve-called")
-        machine.succeed("touch /run/tailscale-ready")
-        machine.wait_for_unit("tailscale-serve.service", timeout=timeout)
-        machine.succeed("test -e /run/tailscale-serve-called")
 
-    with subtest("After a daemon restart, Serve does not run if readiness times out"):
-        machine.succeed("rm /run/tailscale-{ready,wait-started,serve-called}")
-        machine.succeed("systemctl restart --no-block tailscaled.service")
-        machine.wait_until_succeeds("test -e /run/tailscale-wait-started", timeout=timeout)
-        machine.wait_until_succeeds(
-            "test \"$(systemctl show -P Result tailscale-wait-online.service)\" = timeout",
-            timeout=timeout,
+    with subtest("A readiness timeout prevents Serve from starting after a daemon restart"):
+        client.succeed("tailscale down")
+        client.succeed("systemctl restart tailscaled.service")
+        assert_serve_waiting_for_tailscale()
+        client.wait_until_succeeds(
+            f'jobs=$(systemctl list-jobs --no-legend {serve_unit}) && test -z "$jobs"',
+            timeout=timedelta(minutes=2),
+        )
+        t.assertEqual(
+            client.get_unit_property("tailscale-wait-online.service", "Result"), "timeout"
         )
-        machine.fail("systemctl is-active --quiet tailscale-serve.service")
-        machine.succeed("test ! -e /run/tailscale-serve-called")
+        client.require_unit_state(serve_unit, "inactive")
   '';
 }
