From: "Allen Liao" <wcliaw610@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixosTests.maintainerr: init
Date: Sun, 06 Dec 2026 21:13:29 +0000
Message-ID: <598460.patch.ad1ce35e2c3b@nixpkgs.nixlore.dev>
In-Reply-To: <598460@nixpkgs.nixlore.dev>
References: <598460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598460/commits/ad1ce35e2c3b0a0140f6e209647ad68c2b94be2b
X-GitHub-Login: allen-liaoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix   |  1 +
 nixos/tests/maintainerr.nix | 53 +++++++++++++++++++++++++++++++++++++
 2 files changed, 54 insertions(+)
 create mode 100644 nixos/tests/maintainerr.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index bc3348b0be30..02f1076403c0 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1105,6 +1105,7 @@ in
   mailhog = runTest ./mailhog.nix;
   mailman = runTest ./mailman.nix;
   mailpit = runTest ./mailpit.nix;
+  maintainerr = runTest ./maintainerr.nix;
   man = runTest ./man.nix;
   mariadb-galera = handleTest ./mysql/mariadb-galera.nix { };
   marytts = runTest ./marytts.nix;
diff --git a/nixos/tests/maintainerr.nix b/nixos/tests/maintainerr.nix
new file mode 100644
index 000000000000..7af8861c531a
--- /dev/null
+++ b/nixos/tests/maintainerr.nix
@@ -0,0 +1,53 @@
+{ lib, ... }:
+let
+  port = 8080;
+  basePath = "/maintainerr";
+  dataDir = "/srv/maintainerr";
+in
+{
+  name = "maintainerr";
+  meta.maintainers = with lib.maintainers; [ allen-liaoo ];
+
+  nodes = {
+    machine.services.maintainerr.enable = true;
+
+    custom.services.maintainerr = {
+      enable = true;
+      inherit dataDir;
+      openFirewall = true;
+      settings = {
+        UI_PORT = port;
+        BASE_PATH = basePath;
+      };
+    };
+  };
+
+  testScript = ''
+    def wait_for_maintainerr(node, url):
+      node.wait_for_unit("maintainerr.service")
+      node.wait_until_succeeds(f"curl --fail {url}/api/health/ready")
+
+    start_all()
+
+    with subtest("Maintainerr starts with default settings"):
+      wait_for_maintainerr(machine, "http://localhost:6246")
+      machine.succeed("curl --fail http://localhost:6246/ | grep -q '<div id=\"root\">'")
+
+    with subtest("state is kept in the data directory and owned by the service user"):
+      for path in ["", "maintainerr.sqlite", "logs", "ui"]:
+        machine.succeed(f"test \"$(stat -c %U:%G /var/lib/maintainerr/{path})\" = maintainerr:maintainerr")
+
+    with subtest("Maintainerr restarts over the UI staged by the previous start"):
+      machine.succeed("systemctl restart maintainerr.service")
+      wait_for_maintainerr(machine, "http://localhost:6246")
+
+    with subtest("custom port, base path and data directory are applied"):
+      wait_for_maintainerr(custom, "http://localhost:${toString port}${basePath}")
+      custom.succeed("test -f ${dataDir}/maintainerr.sqlite")
+      custom.fail("test -e /var/lib/maintainerr")
+
+    with subtest("openFirewall exposes the web interface"):
+      machine.succeed("curl --fail http://custom:${toString port}${basePath}/api/health/ready")
+      custom.fail("curl --fail --connect-timeout 5 http://machine:6246/api/health/ready")
+  '';
+}
