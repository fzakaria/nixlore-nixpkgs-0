From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/30] nixos/tests: add simple-container
Date: Sat, 23 May 2026 11:53:08 +0000
Message-ID: <523327.patch.cdc68a268ce9@nixpkgs.nixlore.dev>
In-Reply-To: <523327@nixpkgs.nixlore.dev>
References: <523327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523327/commits/cdc68a268ce96acf39abf37c360ab1a58d6cdb17
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixosTests.simple-vm but using an nspawn container
---
 nixos/tests/all-tests.nix        |  1 +
 nixos/tests/simple-container.nix | 11 +++++++++++
 2 files changed, 12 insertions(+)
 create mode 100644 nixos/tests/simple-container.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 644dfc90e7e7..f4308311858c 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1508,6 +1508,7 @@ in
   shoko = import ./shoko.nix { inherit runTest; };
   signal-desktop = runTest ./signal-desktop.nix;
   silverbullet = runTest ./silverbullet.nix;
+  simple-container = runTest ./simple-container.nix;
   simple-vm = runTest ./simple-vm.nix;
   sing-box = runTest ./sing-box.nix;
   sks = runTest ./sks.nix;
diff --git a/nixos/tests/simple-container.nix b/nixos/tests/simple-container.nix
new file mode 100644
index 000000000000..269853423651
--- /dev/null
+++ b/nixos/tests/simple-container.nix
@@ -0,0 +1,11 @@
+{
+  name = "simple-container";
+
+  containers.machine = { };
+
+  testScript = ''
+    start_all()
+    machine.wait_for_unit("multi-user.target")
+    machine.shutdown()
+  '';
+}
