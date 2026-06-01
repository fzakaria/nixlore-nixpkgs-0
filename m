From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixosTests.watcharr: init
Date: Mon, 01 Jun 2026 15:40:22 +0000
Message-ID: <526755.patch.fb4b633661ee@nixpkgs.nixlore.dev>
In-Reply-To: <526755@nixpkgs.nixlore.dev>
References: <526755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526755/commits/fb4b633661ee4f44cc29380352055f194ad27b32
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix |  1 +
 nixos/tests/watcharr.nix  | 21 +++++++++++++++++++++
 2 files changed, 22 insertions(+)
 create mode 100644 nixos/tests/watcharr.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index cd7d3b61325c..52754f5cc62c 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1749,6 +1749,7 @@ in
   warzone2100 = runTest ./warzone2100.nix;
   wasabibackend = runTest ./wasabibackend.nix;
   wastebin = runTest ./wastebin.nix;
+  watcharr = runTest ./watcharr.nix;
   watchdogd = runTest ./watchdogd.nix;
   webhook = runTest ./webhook.nix;
   weblate = runTest ./web-apps/weblate.nix;
diff --git a/nixos/tests/watcharr.nix b/nixos/tests/watcharr.nix
new file mode 100644
index 000000000000..1060db436e1b
--- /dev/null
+++ b/nixos/tests/watcharr.nix
@@ -0,0 +1,21 @@
+{ lib, ... }:
+{
+  name = "watcharr";
+  meta.maintainers = with lib.maintainers; [ miniharinn ];
+
+  nodes.machine = {
+    services.watcharr.enable = true;
+  };
+
+  testScript = ''
+    machine.wait_for_unit("watcharr.service")
+    machine.wait_for_open_port(3080)
+    machine.wait_for_open_port(3000)
+
+    machine.succeed("curl -s -o /dev/null -w '%{http_code}' http://127.0.0.1:3080/api/features | grep -q 401")
+    machine.succeed("curl --fail --silent --show-error http://127.0.0.1:3080/ | grep -q '<title>Watcharr</title>'")
+
+    machine.succeed("test -f /var/lib/watcharr/watcharr.db")
+    machine.succeed("test -f /var/lib/watcharr/watcharr.log")
+  '';
+}
