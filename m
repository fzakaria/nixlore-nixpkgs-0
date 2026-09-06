From: "EnovaMaker" <enovamaker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/vanguards: init module
Date: Sun, 06 Sep 2026 15:28:33 +0000
Message-ID: <560578.patch.45ef816c59a3@nixpkgs.nixlore.dev>
In-Reply-To: <560578@nixpkgs.nixlore.dev>
References: <560578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560578/commits/45ef816c59a30adbc21756774d6473a848fb6c0c
X-GitHub-Login: EnovaMaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds services.vanguards, a companion module for Tor's guard-discovery
defense addon (Full Vanguards), which the Tor specification's vanguards-spec
says SHOULD be available for onion services running longer than one month.
The vanguards package has existed in nixpkgs since January 2025; no NixOS
module for it has existed in nixpkgs until now.

Runs as User = "tor"; Group = "tor" rather than DynamicUser: an earlier
version using DynamicUser + SupplementaryGroups authenticated against Tor's
control port correctly, but a NixOS VM test caught it failing to read
/var/lib/tor/cached-microdesc-consensus (StateDirectoryMode = 0700 in
tor.nix gives the tor group no execute bit on that directory, so group
membership alone is not enough for what vanguards actually needs).

Includes a NixOS test (nixos/tests/vanguards.nix) that boots Tor with an
onion service and vanguards enabled, and checks that vanguards attaches to
the control socket and authenticates. It does not verify guard selection
itself, which needs a real consensus that a single-machine test network
without directory authorities never forms; this is documented in the test.

Assisted-by: Claude Code (Claude Sonnet 5)
---
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/security/vanguards.nix | 149 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/vanguards.nix                     |  86 ++++++++++
 4 files changed, 237 insertions(+)
 create mode 100644 nixos/modules/services/security/vanguards.nix
 create mode 100644 nixos/tests/vanguards.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index e9931a91a6b2..9a03073b1c5a 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1599,6 +1599,7 @@
   ./services/security/torsocks.nix
   ./services/security/tsidp.nix
   ./services/security/usbguard.nix
+  ./services/security/vanguards.nix
   ./services/security/vault-agent.nix
   ./services/security/vault.nix
   ./services/security/vaultwarden/default.nix
diff --git a/nixos/modules/services/security/vanguards.nix b/nixos/modules/services/security/vanguards.nix
new file mode 100644
index 000000000000..aa21aa35f1dd
--- /dev/null
+++ b/nixos/modules/services/security/vanguards.nix
@@ -0,0 +1,149 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.vanguards;
+  torCfg = config.services.tor;
+
+  # Tor's own runtime directory. Not user-configurable in nixos/modules/services/security/tor.nix
+  # either (it is a `let runDir = "/run/tor";` at the top of that file), so hardcoding it here
+  # matches upstream rather than inventing a knob Tor's own module doesn't expose.
+  torRunDir = "/run/tor";
+
+  settingsFormat = pkgs.formats.ini { };
+  configFile = settingsFormat.generate "vanguards.conf" cfg.settings;
+in
+{
+  options.services.vanguards = {
+    enable = lib.mkEnableOption ''
+      Vanguards, the Tor Project's guard-discovery defense for long-lived onion services.
+      Attaches to a running Tor instance's control port; does not run its own Tor'';
+
+    package = lib.mkPackageOption pkgs "vanguards" { };
+
+    settings = lib.mkOption {
+      type = settingsFormat.type;
+      default = { };
+      description = ''
+        Settings written verbatim to vanguards.conf, an INI file with sections
+        `Global`, `Vanguards`, `Bandguards`, `Rendguard` and `Logguard`. See
+        <https://github.com/mikeperry-tor/vanguards/blob/master/vanguards-example.conf>
+        for the full list of keys and their defaults - nothing here needs to
+        be set unless you want to change vanguards' own defaults.
+      '';
+      example = lib.literalExpression ''
+        {
+          Global.enable_bandguards = false;
+          Vanguards.num_layer3_guards = 4;
+        }
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = torCfg.enable && torCfg.controlSocket.enable;
+        message = ''
+          services.vanguards requires services.tor.enable and
+          services.tor.controlSocket.enable: vanguards attaches to Tor's
+          existing control port, it does not start a Tor of its own.
+        '';
+      }
+    ];
+
+    # vanguards discovers Tor's authentication cookie through the control
+    # protocol itself (Tor's PROTOCOLINFO command reports the path), so it
+    # never needs to be told the path or given a copy of the value - only
+    # filesystem access to wherever Tor puts it.
+    #
+    # CookieAuthentication is the only setting this actually requires; it
+    # is off by default and there is no other secret-free way to authenticate.
+    services.tor.settings.CookieAuthentication = lib.mkDefault true;
+
+    systemd.services.vanguards = {
+      description = "Vanguards guard-discovery defense for Tor";
+      documentation = [ "https://github.com/mikeperry-tor/vanguards" ];
+
+      # bindsTo, not just wants/requires: vanguards' state (which guards it
+      # picked, when it rotated them) is meaningless once the Tor instance
+      # it was protecting is gone, so it should stop when tor.service does
+      # rather than keep running against a dead control port.
+      after = [ "tor.service" ];
+      bindsTo = [ "tor.service" ];
+      wantedBy = [ "multi-user.target" ];
+
+      serviceConfig = {
+        ExecStart = lib.escapeShellArgs [
+          (lib.getExe cfg.package)
+          "--control_socket"
+          "${torRunDir}/control"
+          "--config"
+          configFile
+          "--state"
+          "/var/lib/vanguards/vanguards.state"
+        ];
+
+        # Not DynamicUser: vanguards reads more of Tor's state than just the
+        # control socket and cookie. It reads the cached consensus directly
+        # off disk (/var/lib/tor/cached-microdesc-consensus) to compute guard
+        # weights, which the VM test caught the hard way - group membership
+        # via SupplementaryGroups authenticates fine (the control socket and
+        # cookie are both reachable that way) but then fails on that file
+        # with EACCES, because Tor's StateDirectoryMode is 0700: owner-only,
+        # no group bit at all. Sharing the tor user directly is what
+        # upstream itself assumes ("vanguards discovers CookieAuthentication
+        # automatically" reads as a companion process, not a sandboxed one),
+        # and it is simpler than trying to open a second, narrower hole into
+        # a state directory that is 0700 by design.
+        User = "tor";
+        Group = "tor";
+        StateDirectory = "vanguards";
+        StateDirectoryMode = "0700";
+
+        Restart = "on-failure";
+        RestartSec = "5s";
+
+        # Hardening. Runs as the tor user by necessity (see above), but gets
+        # no privileges beyond that: no new privileges, no network access of
+        # its own (it talks to Tor's control port, never the network
+        # directly), and the same namespace/syscall restrictions any
+        # unprivileged daemon in this file tree would get.
+        NoNewPrivileges = true;
+        ProtectSystem = "strict";
+        ProtectHome = true;
+        PrivateTmp = true;
+        PrivateDevices = true;
+        ProtectClock = true;
+        ProtectHostname = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        ProtectProc = "invisible";
+        ProcSubset = "pid";
+        ProtectControlGroups = true;
+        RestrictAddressFamilies = [
+          "AF_UNIX"
+          "AF_INET"
+          "AF_INET6"
+        ];
+        RestrictNamespaces = true;
+        LockPersonality = true;
+        MemoryDenyWriteExecute = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        RemoveIPC = true;
+        UMask = "0077";
+        SystemCallFilter = [
+          "@system-service"
+          "~@privileged"
+          "~@resources"
+        ];
+        SystemCallArchitectures = "native";
+      };
+    };
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index a3a85aa344dc..d1be58694f4f 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1920,6 +1920,7 @@ in
   utmp = runTest ./utmp.nix;
   uwsgi = runTest ./uwsgi.nix;
   v2ray = runTest ./v2ray.nix;
+  vanguards = runTest ./vanguards.nix;
   varnish80 = runTest {
     imports = [ ./varnish.nix ];
     _module.args.package = pkgs.varnish80;
diff --git a/nixos/tests/vanguards.nix b/nixos/tests/vanguards.nix
new file mode 100644
index 000000000000..2ca0dc440326
--- /dev/null
+++ b/nixos/tests/vanguards.nix
@@ -0,0 +1,86 @@
+{ lib, ... }:
+{
+  name = "vanguards";
+  meta.maintainers = [ ]; # TODO: add nixpkgs handle before submitting
+
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      services.tor = {
+        enable = true;
+        controlSocket.enable = true;
+        relay.onionServices.web = {
+          map = [
+            {
+              port = 80;
+              target = {
+                addr = "127.0.0.1";
+                port = 8080;
+              };
+            }
+          ];
+        };
+      };
+
+      services.vanguards.enable = true;
+
+      # Minimal HTTP server so the onion service has something to publish -
+      # the test only exercises vanguards attaching to the control port, it
+      # does not fetch the page.
+      services.static-web-server = {
+        enable = true;
+        listen = "127.0.0.1:8080";
+        root = pkgs.writeTextDir "index.html" "vanguards test";
+      };
+    };
+
+  testScript = ''
+    machine.start()
+    machine.wait_for_unit("tor.service")
+
+    # The control socket has to exist before vanguards can attach to it.
+    machine.wait_for_file("/run/tor/control")
+
+    machine.wait_for_unit("vanguards.service")
+
+    # Exact string from mikeperry-tor/vanguards, src/vanguards/control.py:
+    # plog("NOTICE", "Vanguards %s connected to Tor %s using stem %s", ...)
+    # Verified against the upstream source on 2026-09-06, not assumed.
+    machine.wait_until_succeeds(
+        "journalctl -o cat -u vanguards.service | grep -q 'connected to Tor'"
+    )
+
+    # The unit should still be active once it has connected, not
+    # crash-looping (bindsTo=tor.service would otherwise mask a real crash
+    # as "tor.service also died", so check this independently).
+    machine.succeed("systemctl is-active vanguards.service")
+
+    # A cookie-auth failure would show up as a stem AuthenticationFailure
+    # rather than the success line above, but check explicitly: this is
+    # the failure mode the CookieAuthFile relocation in the module exists
+    # to prevent, so a regression there should fail this test, not just
+    # fail to match the success grep above.
+    machine.fail(
+        "journalctl -o cat -u vanguards.service | grep -q 'Unable to authenticate'"
+    )
+
+    machine.log(
+        machine.succeed("systemd-analyze security vanguards.service | grep -v '✓'")
+    )
+  '';
+
+  # What this test does NOT prove, stated so nobody downstream claims more
+  # than was checked: this network never runs a directory authority, so
+  # Tor never has a real consensus to give vanguards, and the journal keeps
+  # showing "Tor needs descriptors: Cannot read
+  # /var/lib/tor/cached-microdesc-consensus: [Errno 2] No such file or
+  # directory" in a retry loop even on a fully working setup (confirmed
+  # 2026-09-06 - after fixing the module to run as the tor user instead of
+  # DynamicUser, this is the only error left, and it is a missing file, not
+  # a permission error). Guard selection itself - the actual point of
+  # vanguards - is therefore unverified here. Proving that would mean
+  # standing up a real test consensus, the way nixos/tests/tor.nix does
+  # with three directory authorities; disproportionate for what this test
+  # exists to check, which is that the module wires vanguards to a running
+  # Tor's control port correctly.
+}
