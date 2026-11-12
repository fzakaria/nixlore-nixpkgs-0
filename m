From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixosTests.google-chrome: init
Date: Thu, 12 Nov 2026 19:16:00 +0000
Message-ID: <587319.patch.5f099b9969f3@nixpkgs.nixlore.dev>
In-Reply-To: <587319@nixpkgs.nixlore.dev>
References: <587319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587319/commits/5f099b9969f3e98b808c84ea11edd9faa0cce24a
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mostly taken from nixosTests.chromium, but with some Chrome-specific changes.
---
 nixos/tests/all-tests.nix     |  1 +
 nixos/tests/google-chrome.nix | 85 +++++++++++++++++++++++++++++++++++
 2 files changed, 86 insertions(+)
 create mode 100644 nixos/tests/google-chrome.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 418d7e9e964a..f5007208006c 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -782,6 +782,7 @@ in
   gokapi = runTest ./gokapi.nix;
   gollum = runTest ./gollum.nix;
   gonic = runTest ./gonic.nix;
+  google-chrome = runTestOn [ "aarch64-linux" "x86_64-linux" ] ./google-chrome.nix;
   google-oslogin = runTest ./google-oslogin;
   gophernicus = runTest ./gophernicus.nix;
   gopro-tool = runTest ./gopro-tool.nix;
diff --git a/nixos/tests/google-chrome.nix b/nixos/tests/google-chrome.nix
new file mode 100644
index 000000000000..5b253734fe3a
--- /dev/null
+++ b/nixos/tests/google-chrome.nix
@@ -0,0 +1,85 @@
+{
+  pkgs,
+  ...
+}:
+
+{
+  name = "google-chrome";
+
+  meta = {
+    inherit (pkgs.google-chrome.meta) maintainers;
+    timeout = 600;
+  };
+
+  containers.machine =
+    { config, ... }:
+
+    {
+      imports = [
+        ./common/user-account.nix
+        ./common/x11.nix
+      ];
+
+      programs.google-chrome = {
+        enable = true;
+        policies = {
+          # Set policy for Memory Saver, so we don't race against a
+          # "Make Chrome faster" in-product help promo (pop-up):
+          HighEfficiencyModeEnabled = false;
+          # Don't prompt to sign in, set as default browser, or send telemetry.
+          BrowserSignin = 0;
+          DefaultBrowserSettingEnabled = false;
+          MetricsReportingEnabled = false;
+        };
+      };
+
+      # Chrome refuses to run as root user
+      test-support.displayManager.auto.user = "alice";
+      environment.variables."XAUTHORITY" = "${config.users.users.alice.home}/.Xauthority";
+
+      environment.systemPackages = [
+        pkgs.xclip
+      ];
+    };
+
+  testScript = ''
+    machine.wait_for_x()
+
+    with subtest("file:///"):
+        machine.execute("runuser alice google-chrome file:/// >&2 &")
+
+        # Accept the terms of service
+        machine.wait_for_window("Google Chrome and ChromeOS Additional Terms of Service")
+        machine.send_key("ret")
+
+        machine.wait_for_window("Index of /")
+        machine.screenshot("file")
+
+    with subtest("chrome://newtab"):
+        machine.send_key("ctrl-t")
+        machine.wait_for_window("New Tab")
+        machine.screenshot("newtab")
+
+    with subtest("chrome://version"):
+        machine.send_key("ctrl-l")
+        machine.send_chars("chrome://version\n")
+        machine.wait_for_window("About Version")
+        machine.screenshot("version")
+
+        machine.send_key("tab")
+        machine.send_key("spc")
+        clipboard = machine.succeed("xclip -out")
+        t.assertIn("${pkgs.google-chrome.version}", clipboard)
+
+    with subtest("chrome://sandbox"):
+        machine.send_key("ctrl-t")
+        machine.send_chars("chrome://sandbox\n")
+        machine.wait_for_window("Sandbox Status")
+        machine.screenshot("sandbox")
+
+        machine.send_key("ctrl-a")
+        machine.send_key("ctrl-c")
+        clipboard = machine.succeed("xclip -out")
+        t.assertIn("You are adequately sandboxed.", clipboard)
+  '';
+}
