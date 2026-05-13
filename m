From: "Mutasem-mk4" <140179052+Mutasem-mk4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixosTests.nix-secret-bridge: init
Date: Wed, 13 May 2026 03:03:14 +0000
Message-ID: <519627.patch.a58a1b62b002@nixpkgs.nixlore.dev>
In-Reply-To: <519627@nixpkgs.nixlore.dev>
References: <519627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519627/commits/a58a1b62b002b1cca12cbded9386292fb08ac260
X-GitHub-Login: Mutasem-mk4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix         |  1 +
 nixos/tests/nix-secret-bridge.nix | 24 ++++++++++++++++++++++++
 2 files changed, 25 insertions(+)
 create mode 100644 nixos/tests/nix-secret-bridge.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index e49f415dc2a1..bba977d70606 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1119,6 +1119,7 @@ in
   nix-ld = runTest ./nix-ld.nix;
   nix-misc = handleTest ./nix/misc.nix { };
   nix-required-mounts = runTest ./nix-required-mounts;
+  nix-secret-bridge = handleTest ./nix-secret-bridge.nix { };
   nix-serve = runTest ./nix-serve.nix;
   nix-serve-ssh = runTest ./nix-serve-ssh.nix;
   nix-store-veritysetup = runTest ./nix-store-veritysetup.nix;
diff --git a/nixos/tests/nix-secret-bridge.nix b/nixos/tests/nix-secret-bridge.nix
new file mode 100644
index 000000000000..6882f4a7d6ef
--- /dev/null
+++ b/nixos/tests/nix-secret-bridge.nix
@@ -0,0 +1,24 @@
+import ./make-test-python.nix (
+  { pkgs, ... }:
+
+  {
+    name = "nix-secret-bridge";
+
+    meta = {
+      maintainers = [ pkgs.lib.maintainers."mutasem-mk4" ];
+    };
+
+    nodes.machine =
+      { ... }:
+      {
+        environment.systemPackages = [
+          pkgs.nix-secret-bridge
+        ];
+      };
+
+    testScript = ''
+      machine.wait_for_unit("multi-user.target")
+      machine.succeed("nix-secret-bridge --help")
+    '';
+  }
+)
