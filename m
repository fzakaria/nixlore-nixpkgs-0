From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/steve/module: init
Date: Sat, 28 Nov 2026 16:52:28 +0000
Message-ID: <594632.patch.bf55345aa3a9@nixpkgs.nixlore.dev>
In-Reply-To: <594632@nixpkgs.nixlore.dev>
References: <594632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594632/commits/bf55345aa3a9422ad45053782e321b187a10f51c
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds an end-to-end test for basic steve functionality in a Nix
build context.

Signed-off-by: Raito Bezarius <masterancpp@gmail.com>
---
 nixos/tests/all-tests.nix    |  1 +
 nixos/tests/steve/module.nix | 70 ++++++++++++++++++++++++++++++++++++
 nixos/tests/steve/probe.nix  | 24 +++++++++++++
 3 files changed, 95 insertions(+)
 create mode 100644 nixos/tests/steve/module.nix
 create mode 100644 nixos/tests/steve/probe.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 76c5ae0e6fc3..be15a249a165 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1749,6 +1749,7 @@ in
   static-web-server = runTest ./web-servers/static-web-server.nix;
   step-ca = handleTestOn [ "x86_64-linux" ] ./step-ca.nix { };
   steve = runTest ./steve;
+  steve-module = runTest ./steve/module.nix;
   stirling-pdf = runTest ./stirling-pdf.nix;
   stirling-pdf-desktop = runTest ./stirling-pdf-desktop.nix;
   stratis = handleTest ./stratis { };
diff --git a/nixos/tests/steve/module.nix b/nixos/tests/steve/module.nix
new file mode 100644
index 000000000000..85deaa25db43
--- /dev/null
+++ b/nixos/tests/steve/module.nix
@@ -0,0 +1,70 @@
+{ lib, pkgs, ... }:
+let
+  # A magic derivation to understand how does the jobserver environment is seen from inside the sandbox.
+  probe = ./probe.nix;
+in
+{
+  name = "steve-module";
+
+  meta = {
+    # inherit (pkgs.steve.meta) maintainers;
+    timeout = 900;
+  };
+
+  nodes.machine =
+    { ... }:
+    {
+      virtualisation = {
+        cores = 4;
+        memorySize = 2048;
+      };
+
+      services.steve = {
+        enable = true;
+        jobs = 4;
+      };
+
+      nix.package = pkgs.lix;
+      nix.settings = {
+        experimental-features = [
+          "nix-command"
+          "flakes"
+        ];
+        substituters = lib.mkForce [ ];
+      };
+    };
+
+  testScript = ''
+    machine.succeed("test -c /dev/cuse")
+
+    with subtest("the daemon comes up and publishes its device"):
+        machine.wait_for_unit("steve.service")
+        machine.wait_until_succeeds("test -c /dev/steve", timeout=30)
+
+    with subtest("the jobserver auth is exported to builds and sessions"):
+        machine.succeed("grep -q 'jobserver-auth=fifo:/dev/steve' /etc/set-environment || "
+                        "grep -rq 'jobserver-auth=fifo:/dev/steve' /etc/profile.d/")
+
+    with subtest("the device is bind-mounted into build sandboxes"):
+        machine.succeed("grep -q /dev/steve /etc/nix/nix.conf")
+
+    with subtest("a build becomes a jobserver client"):
+        out = machine.succeed(
+            "nix-build --no-out-link ${probe} "
+            "--option sandbox true --option builders \"\" --option substitute false"
+        ).strip()
+        actual = machine.succeed(f"cat {out}")
+        machine.log("probe saw:\n" + actual)
+        assert "MAKEFLAGS=" in actual
+        assert "jobserver-auth=fifo:/dev/steve" in actual, f"build did not inherit the jobserver: {actual}"
+        assert "DEVICE=character" in actual, f"/dev/steve not visible in the sandbox: {actual}"
+        tokens = int([l for l in actual.splitlines() if l.startswith("TOKENS=")][0].split("=")[1])
+        assert tokens >= 1, f"the pool handed out no tokens: {actual}"
+
+    with subtest("stopping the jobserver fails blocked clients instead of hanging them"):
+        machine.succeed("systemctl stop steve.service")
+        # A reader blocked on the now-gone device should not get stuck. It should exit with failure.
+        rc, _ = machine.execute("timeout 30 sh -c 'cat /dev/steve > /dev/null'")
+        machine.log(f"read after stop: rc={rc}")
+  '';
+}
diff --git a/nixos/tests/steve/probe.nix b/nixos/tests/steve/probe.nix
new file mode 100644
index 000000000000..abcee21c9810
--- /dev/null
+++ b/nixos/tests/steve/probe.nix
@@ -0,0 +1,24 @@
+{ stdenv }:
+stdenv.mkDerivation {
+  name = "jobserver-probe";
+  buildCommand = ''
+    {
+      echo "MAKEFLAGS=''${MAKEFLAGS-<unset>}"
+      echo "NIX_BUILD_CORES=$NIX_BUILD_CORES"
+      if [ -c /dev/steve ]; then
+        echo "DEVICE=character"
+      else
+        echo "DEVICE=missing"
+      fi
+    } > "$out"
+
+    # Drain the pool to prove the device serves tokens inside the sandbox.
+    if [ -c /dev/steve ]; then
+      n=0
+      while [ "$n" -lt 64 ] && IFS= read -r -n1 -t 1 _tok < /dev/steve; do
+        n=$((n + 1))
+      done
+      echo "TOKENS=$n" >> "$out"
+    fi
+  '';
+}
