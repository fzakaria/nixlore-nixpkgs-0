From: "Stefan Lendl" <git@stfl.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/tests/iwd: init
Date: Thu, 08 Oct 2026 23:23:55 +0000
Message-ID: <571920.patch.5b10c50875bd@nixpkgs.nixlore.dev>
In-Reply-To: <571920@nixpkgs.nixlore.dev>
References: <571920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571920/commits/5b10c50875bd066cf4cbfe937aca6042df767a74
X-GitHub-Login: stfl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 nixos/tests/all-tests.nix |  1 +
 nixos/tests/iwd.nix       | 82 +++++++++++++++++++++++++++++++++++++++
 2 files changed, 83 insertions(+)
 create mode 100644 nixos/tests/iwd.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 9c71a8590124..46ba02f85d0f 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -931,6 +931,7 @@ in
   iscsi-root = runTest ./iscsi-root.nix;
   isolate = runTest ./isolate.nix;
   isso = runTest ./isso.nix;
+  iwd = runTest ./iwd.nix;
   jackett = runTest ./jackett.nix;
   jellyfin = runTest ./jellyfin.nix;
   jenkins = runTest ./jenkins.nix;
diff --git a/nixos/tests/iwd.nix b/nixos/tests/iwd.nix
new file mode 100644
index 000000000000..9d9c94d0b2a8
--- /dev/null
+++ b/nixos/tests/iwd.nix
@@ -0,0 +1,82 @@
+{ lib, ... }:
+
+let
+  # Every character that needs care in a config file, as in the
+  # wpa_supplicant test.
+  naughtyPassphrase = ''!,./;'[]\-=<>?:"{}|_+@$%^&*()`~ # ceci n'est pas un commentaire'';
+
+  # Not only alphanumerics, so iwd stores the network under its hex-encoded SSID.
+  ssid = "nixos-tést";
+in
+{
+  name = "iwd";
+
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      # Two simulated radios: wlan0 serves the access point, wlan1 is iwd's.
+      boot.kernelModules = [ "mac80211_hwsim" ];
+
+      services.hostapd = {
+        enable = true;
+        radios.wlan0 = {
+          band = "2g";
+          channel = 6;
+          countryCode = "US";
+          networks.wlan0 = {
+            inherit ssid;
+            authentication = {
+              mode = "wpa2-sha256";
+              wpaPassword = naughtyPassphrase;
+            };
+          };
+        };
+      };
+
+      networking.wireless.iwd = {
+        enable = true;
+        # Use wlan1 as it is rather than recreating it.
+        settings.DriverQuirks.DefaultInterface = "*";
+        knownNetworks.${ssid}.Security.Passphrase._secret = "/var/lib/secrets/wifi";
+      };
+      # Leave the access point's radio to hostapd.
+      systemd.services.iwd.serviceConfig.ExecStart = [
+        ""
+        "${pkgs.iwd}/libexec/iwd --nophys phy0"
+      ];
+
+      # The secret lives outside the Nix store, as a real one would.
+      systemd.services.wifi-secret = {
+        wantedBy = [ "iwd.service" ];
+        before = [ "iwd.service" ];
+        serviceConfig.Type = "oneshot";
+        script = ''
+          install -Dm600 ${pkgs.writeText "wifi" naughtyPassphrase} /var/lib/secrets/wifi
+        '';
+      };
+
+      specialisation.forgotten.configuration = {
+        networking.wireless.iwd.knownNetworks = lib.mkForce { };
+      };
+    };
+
+  testScript = ''
+    network_file = "/var/lib/iwd/=" + "${ssid}".encode().hex() + ".psk"
+
+    machine.wait_for_unit("hostapd.service")
+    machine.wait_for_unit("iwd.service")
+
+    with subtest("The declared network is written with its secret filled in"):
+        machine.succeed(f"test -f '{network_file}'")
+        machine.fail(f"grep -q '@secret-' '{network_file}'")
+
+    with subtest("iwd joins the network with the passphrase from the secret file"):
+        machine.wait_until_succeeds("iwctl station wlan1 show | grep -E 'State +connected'")
+
+    with subtest("A network added at runtime stays when the declared one is removed"):
+        machine.succeed("printf '[Security]\\nPassphrase=12345678\\n' > /var/lib/iwd/runtime.psk")
+        machine.succeed("/run/current-system/specialisation/forgotten/bin/switch-to-configuration test")
+        machine.wait_until_succeeds(f"test ! -e '{network_file}'")
+        machine.succeed("test -f /var/lib/iwd/runtime.psk")
+  '';
+}
