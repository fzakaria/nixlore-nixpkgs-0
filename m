From: "Andrea Ciceri" <andrea@ciceri.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixos/tests/amuled: init
Date: Wed, 30 Sep 2026 17:12:31 +0000
Message-ID: <568736.patch.7eed8d2b903c@nixpkgs.nixlore.dev>
In-Reply-To: <568736@nixpkgs.nixlore.dev>
References: <568736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568736/commits/7eed8d2b903c9717a97b8661da13f5aeba3b3027
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: omp (claude-opus-5-5)
---
 nixos/tests/all-tests.nix         |   1 +
 nixos/tests/amuled.nix            | 141 ++++++++++++++++++++++++++++++
 pkgs/by-name/am/amule/package.nix |   6 +-
 3 files changed, 147 insertions(+), 1 deletion(-)
 create mode 100644 nixos/tests/amuled.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index dd6c90ee9648..04215ce78641 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -278,6 +278,7 @@ in
   amazon-init-shell = runTest ./amazon-init-shell.nix;
   amazon-ssm-agent = runTest ./amazon-ssm-agent.nix;
   amd-sev = runTest ./amd-sev.nix;
+  amuled = runTest ./amuled.nix;
   android-translation-layer = runTest ./android-translation-layer.nix;
   angie-api = runTest ./angie-api.nix;
   angrr = runTest ./angrr.nix;
diff --git a/nixos/tests/amuled.nix b/nixos/tests/amuled.nix
new file mode 100644
index 000000000000..358f94f5f0da
--- /dev/null
+++ b/nixos/tests/amuled.nix
@@ -0,0 +1,141 @@
+{ lib, pkgs, ... }:
+
+let
+  adminPassword = "admin-secret";
+
+  # No eD2k server nor Kad network is reachable from the test: the two peers
+  # bootstrap a Kad network between themselves (aMule only asks sources for
+  # downloads while connected to a network) and the leecher finds the seeder
+  # through the `sources` field of the ed2k link.
+  # Both require accepting peers on private addresses.
+  node = {
+    environment.systemPackages = [
+      pkgs.curl
+      pkgs.jq
+    ];
+    services.amule = {
+      enable = true;
+      openPeerPorts = true;
+      ExternalConnectPasswordFile = pkgs.writeText "amule-ec-password" "ec-secret";
+      AmuleApiAdminPasswordFile = pkgs.writeText "amule-api-password" adminPassword;
+      settings = {
+        eMule.FilterLanIPs = 0;
+        AmuleApi.Enabled = 1;
+      };
+    };
+  };
+in
+{
+  name = "amuled";
+
+  meta.maintainers = with lib.maintainers; [ aciceri ];
+
+  nodes = {
+    seeder = {
+      imports = [ node ];
+      services.amule = {
+        AmuleApiAdminPasswordFile = lib.mkForce "/run/amule admin password";
+        settings.ExternalConnect.ECPort = 14712;
+      };
+      # Observe individual startup failures rather than automatic retries.
+      systemd.services.amuled.serviceConfig.Restart = lib.mkForce "no";
+    };
+    leecher = node;
+  };
+
+  testScript =
+    { nodes, ... }:
+    ''
+      import datetime as dt
+      import json
+      import shlex
+
+      api = "http://127.0.0.1:4713/api/v1"
+      incoming = "/var/lib/amuled/Incoming"
+
+
+      def login(machine):
+          machine.wait_until_succeeds(f"curl -sf {api}/health | jq -e '.ec_connected'")
+          body = json.dumps({"password": "${adminPassword}"})
+          return machine.succeed(
+              f"curl -sf -X POST '{api}/auth/login?include_token=true' "
+              f"-H 'Content-Type: application/json' -d {shlex.quote(body)} | jq -r .token"
+          ).strip()
+
+
+      def call(machine, token, method, path, body=None):
+          cmd = f"curl -sf -X {method} -H 'Authorization: Bearer {token}' {api}{path}"
+          if body is not None:
+              cmd += f" -H 'Content-Type: application/json' -d {shlex.quote(json.dumps(body))}"
+          return machine.succeed(cmd)
+
+
+      start_all()
+      with subtest("missing or unreadable admin secrets prevent startup"):
+          secret = shlex.quote("${nodes.seeder.services.amule.AmuleApiAdminPasswordFile}")
+          seeder.wait_until_succeeds("systemctl is-failed amuled.service")
+          seeder.fail("test -e /var/lib/amuled/amuleapi-passwords")
+          seeder.succeed(
+              f"install -m 600 ${pkgs.writeText "amule-admin-secret" adminPassword} {secret}",
+              "systemctl reset-failed amuled.service",
+          )
+          seeder.fail("systemctl start amuled.service")
+          seeder.fail("test -e /var/lib/amuled/amuleapi-passwords")
+          seeder.succeed(
+              f"chown amule:amule {secret}",
+              "systemctl reset-failed amuled.service",
+              "systemctl start amuled.service",
+          )
+
+      for machine in (seeder, leecher):
+          machine.wait_for_unit("amuled.service")
+          machine.wait_for_open_port(4662)
+          machine.wait_for_open_port(4713)
+
+      with subtest("amuleapi serves the Web UI and enforces the admin password"):
+          seeder.succeed("curl -sf http://127.0.0.1:4713/ | grep -i '<html'")
+          seeder.fail(
+              f"curl -sf -X POST '{api}/auth/login' -H 'Content-Type: application/json' "
+              """-d '{"password":"wrong"}'"""
+          )
+          seeder_token = login(seeder)
+          leecher_token = login(leecher)
+
+      with subtest("seeder shares a file"):
+          seeder.succeed(
+              f"head -c 3M /dev/urandom > {incoming}/payload.bin",
+              f"chown amule:amule {incoming}/payload.bin",
+          )
+          call(seeder, seeder_token, "POST", "/shared_reload")
+          seeder.wait_until_succeeds(
+              f"curl -sf -H 'Authorization: Bearer {seeder_token}' {api}/shared "
+              "| jq -e '.shared[] | select(.name == \"payload.bin\")'",
+              timeout=dt.timedelta(minutes=2),
+          )
+          shared = json.loads(call(seeder, seeder_token, "GET", "/shared"))
+          link = next(f["ed2k_link"] for f in shared["shared"] if f["name"] == "payload.bin")
+
+      with subtest("peers form a LAN Kad network"):
+          for machine, token, peer in (
+              (seeder, seeder_token, "${nodes.leecher.networking.primaryIPAddress}"),
+              (leecher, leecher_token, "${nodes.seeder.networking.primaryIPAddress}"),
+          ):
+              call(machine, token, "POST", "/kad/bootstrap", {"ip": peer, "port": 4672})
+          for machine, token in ((seeder, seeder_token), (leecher, leecher_token)):
+              machine.wait_until_succeeds(
+                  f"curl -sf -H 'Authorization: Bearer {token}' {api}/status "
+                  "| jq -e '.kad.state == \"connected\"'",
+                  timeout=dt.timedelta(minutes=2),
+              )
+
+      with subtest("leecher downloads it from the seeder"):
+          link += "|sources,${nodes.seeder.networking.primaryIPAddress}:4662|/"
+          call(leecher, leecher_token, "POST", "/downloads", {"links": [link]})
+          leecher.wait_for_file(f"{incoming}/payload.bin", timeout=dt.timedelta(minutes=10))
+          expected = seeder.succeed(f"sha256sum < {incoming}/payload.bin")
+          leecher.wait_until_succeeds(
+              f"[ \"$(sha256sum < {incoming}/payload.bin)\" = {shlex.quote(expected.strip())} ]",
+              timeout=dt.timedelta(minutes=1),
+          )
+    '';
+}
diff --git a/pkgs/by-name/am/amule/package.nix b/pkgs/by-name/am/amule/package.nix
index d6712730374c..b8cc4a3c2a40 100644
--- a/pkgs/by-name/am/amule/package.nix
+++ b/pkgs/by-name/am/amule/package.nix
@@ -28,6 +28,7 @@
   python3,
   readline,
   nix-update-script,
+  nixosTests,
   writeShellScript,
   xcbuild,
   libx11,
@@ -156,7 +157,10 @@ stdenv.mkDerivation (finalAttrs: {
     done
   '';
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    updateScript = nix-update-script { };
+    tests = { inherit (nixosTests) amuled; };
+  };
 
   meta = {
     description = "Peer-to-peer client for the eD2K and Kademlia networks";
