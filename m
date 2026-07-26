From: "nemoola" <144327005+nemoola@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/tailscale-serve: wait for tailscale-online.target
Date: Sun, 26 Jul 2026 16:48:38 +0000
Message-ID: <546003.patch.f2cade7d5281@nixpkgs.nixlore.dev>
In-Reply-To: <546003@nixpkgs.nixlore.dev>
References: <546003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546003/commits/f2cade7d5281f2fae7124dc8db6c0f9e4f9969ac
X-GitHub-Login: nemoola
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode (GPT-6.2 Sol)
---
 .../services/networking/tailscale-serve.nix   |  7 +-
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/tailscale-serve.nix               | 76 +++++++++++++++++++
 3 files changed, 82 insertions(+), 2 deletions(-)
 create mode 100644 nixos/tests/tailscale-serve.nix

diff --git a/nixos/modules/services/networking/tailscale-serve.nix b/nixos/modules/services/networking/tailscale-serve.nix
index 87ee4026c1c4..71bd635f714d 100644
--- a/nixos/modules/services/networking/tailscale-serve.nix
+++ b/nixos/modules/services/networking/tailscale-serve.nix
@@ -122,15 +122,18 @@ in
       }
     ];
 
+    # The upstream oneshot has no timeout and can otherwise block boot indefinitely.
+    systemd.services.tailscale-wait-online.serviceConfig.TimeoutStartSec = lib.mkDefault "90s";
+
     systemd.services.tailscale-serve = {
       description = "Tailscale Serve Configuration";
 
       after = [
-        "tailscaled.service"
+        "tailscale-online.target"
         "tailscaled-autoconnect.service"
         "tailscaled-set.service"
       ];
-      wants = [ "tailscaled.service" ];
+      requires = [ "tailscale-online.target" ];
       wantedBy = [ "multi-user.target" ];
 
       restartTriggers = [ configFile ];
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index cce0adc919e6..39784c99a699 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1885,6 +1885,7 @@ in
   systemd-varlink = runTest ./systemd-varlink.nix;
   systemtap = handleTest ./systemtap.nix { };
   szurubooru = handleTest ./szurubooru.nix { };
+  tailscale-serve = runTest ./tailscale-serve.nix;
   taler = handleTest ./taler { };
   tandoor-recipes = runTest ./tandoor-recipes.nix;
   tandoor-recipes-media = runTest ./tandoor-recipes-media.nix;
diff --git a/nixos/tests/tailscale-serve.nix b/nixos/tests/tailscale-serve.nix
new file mode 100644
index 000000000000..ebf5b2bbf2de
--- /dev/null
+++ b/nixos/tests/tailscale-serve.nix
@@ -0,0 +1,76 @@
+{ lib, pkgs, ... }:
+
+let
+  # Keep the real daemon and upstream units; control readiness via the CLI.
+  tailscaleCli = pkgs.writeShellScriptBin "tailscale" ''
+    case "$1 ''${2:-}" in
+      "wait ")
+        ${lib.getExe' pkgs.coreutils "touch"} /run/tailscale-wait-started
+        while [[ ! -e /run/tailscale-ready ]]; do
+          ${lib.getExe' pkgs.coreutils "sleep"} 0.1
+        done
+        ;;
+      "serve set-config")
+        ${lib.getExe' pkgs.coreutils "touch"} /run/tailscale-serve-called
+        test -e /run/tailscale-ready
+        ;;
+      *)
+        exit 1
+        ;;
+    esac
+  '';
+  waitUnit = "lib/systemd/system/tailscale-wait-online.service";
+  tailscaleTestPackage = pkgs.symlinkJoin {
+    name = "tailscale-serve-test-package";
+    paths = [ pkgs.tailscale ];
+    postBuild = ''
+      rm "$out/bin/tailscale" "$out/${waitUnit}"
+      ln -s "${lib.getExe tailscaleCli}" "$out/bin/tailscale"
+      substitute "${pkgs.tailscale}/${waitUnit}" "$out/${waitUnit}" \
+        --replace-fail "${lib.getExe pkgs.tailscale}" "${lib.getExe tailscaleCli}"
+    '';
+    meta.mainProgram = "tailscale";
+  };
+in
+{
+  name = "tailscale-serve";
+
+  nodes.machine = {
+    services.tailscale = {
+      enable = true;
+      package = tailscaleTestPackage;
+      disableUpstreamLogging = true;
+      serve.enable = true;
+      serve.services.test.endpoints."tcp:80" = "http://127.0.0.1:8080";
+    };
+
+    systemd.services.tailscale-wait-online.serviceConfig.TimeoutStartSec = "20s";
+  };
+
+  testScript = ''
+    from datetime import timedelta
+
+    timeout = timedelta(minutes=1)
+
+    with subtest("Serve waits for readiness at boot"):
+        machine.wait_until_succeeds(
+            "test -e /run/tailscale-wait-started || test -e /run/tailscale-serve-called",
+            timeout=timeout,
+        )
+        machine.succeed("test ! -e /run/tailscale-serve-called")
+        machine.succeed("touch /run/tailscale-ready")
+        machine.wait_for_unit("tailscale-serve.service", timeout=timeout)
+        machine.succeed("test -e /run/tailscale-serve-called")
+
+    with subtest("After a daemon restart, Serve does not run if readiness times out"):
+        machine.succeed("rm /run/tailscale-{ready,wait-started,serve-called}")
+        machine.succeed("systemctl restart --no-block tailscaled.service")
+        machine.wait_until_succeeds("test -e /run/tailscale-wait-started", timeout=timeout)
+        machine.wait_until_succeeds(
+            "test \"$(systemctl show -P Result tailscale-wait-online.service)\" = timeout",
+            timeout=timeout,
+        )
+        machine.fail("systemctl is-active --quiet tailscale-serve.service")
+        machine.succeed("test ! -e /run/tailscale-serve-called")
+  '';
+}
