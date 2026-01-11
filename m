From: "Majiir Paktu" <majiir@nabaal.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/tests: init umask test
Date: Sun, 11 Jan 2026 20:47:29 +0000
Message-ID: <479143.patch.4a931b41639c@nixpkgs.nixlore.dev>
In-Reply-To: <479143@nixpkgs.nixlore.dev>
References: <479143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479143/commits/4a931b41639ce74f54387da95b4668b2ddcd19c3
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix |  1 +
 nixos/tests/umask.nix     | 26 ++++++++++++++++++++++++++
 2 files changed, 27 insertions(+)
 create mode 100644 nixos/tests/umask.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 2b538a450c2f..c06815b6b54d 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1653,6 +1653,7 @@ in
   udp-over-tcp = runTest ./udp-over-tcp.nix;
   ulogd = runTest ./ulogd/ulogd.nix;
   umami = runTest ./web-apps/umami.nix;
+  umask = runTest ./umask.nix;
   umurmur = runTest ./umurmur.nix;
   unbound = runTest ./unbound.nix;
   unifi = runTest ./unifi.nix;
diff --git a/nixos/tests/umask.nix b/nixos/tests/umask.nix
new file mode 100644
index 000000000000..f4935c72fe52
--- /dev/null
+++ b/nixos/tests/umask.nix
@@ -0,0 +1,26 @@
+{ pkgs, ... }:
+{
+  name = "umask";
+  meta.maintainers = with pkgs.lib.maintainers; [ majiir ];
+
+  nodes.machine = {
+    users.users.test = {
+      isNormalUser = true;
+    };
+  };
+
+  testScript = ''
+    machine.wait_for_unit("multi-user.target")
+
+    home_mode = machine.succeed("stat -c '%a' /home/test").strip()
+    assert home_mode == "700", f"Home directory has incorrect permissions: {home_mode}"
+
+    machine.succeed("su test -l -c 'mkdir /home/test/foo'")
+    dir_mode = machine.succeed("stat -c '%a' /home/test/foo").strip()
+    assert dir_mode == "755", f"New directory has incorrect permissions: {dir_mode}"
+
+    machine.succeed("su test -l -c 'touch /home/test/foo/bar'")
+    file_mode = machine.succeed("stat -c '%a' /home/test/foo/bar").strip()
+    assert file_mode == "644", f"New file has incorrect permissions: {file_mode}"
+  '';
+}
