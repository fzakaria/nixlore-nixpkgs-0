From: "nikstur" <nikstur@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/49] nixos/tests/test-driver/junit: init
Date: Mon, 07 Sep 2026 21:09:27 +0000
Message-ID: <561035.patch.ab5f84574b3e@nixpkgs.nixlore.dev>
In-Reply-To: <561035@nixpkgs.nixlore.dev>
References: <561035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561035/commits/ab5f84574b3e64303a923945be45c1a11e4232b7
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix               | 10 ++++++++++
 nixos/tests/nixos-test-driver/junit.nix | 25 +++++++++++++++++++++++++
 2 files changed, 35 insertions(+)
 create mode 100644 nixos/tests/nixos-test-driver/junit.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 47c566171e56..012341ca77ce 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -175,6 +175,16 @@ in
           touch $out
         '';
     efivars = runTestOn [ "x86_64-linux" ] ./nixos-test-driver/efivars.nix;
+    junit =
+      pkgs.runCommand "junit-xml-has-correct-testcases"
+        {
+          test = runTest ./nixos-test-driver/junit.nix;
+          nativeBuildInputs = [ pkgs.yq-go ];
+        }
+        ''
+          [[ 2 = $(yq '.testsuites.testsuite.+@tests' $test/junit.xml) ]]
+          touch $out
+        '';
   };
 
   # NixOS vm tests and non-vm unit tests
diff --git a/nixos/tests/nixos-test-driver/junit.nix b/nixos/tests/nixos-test-driver/junit.nix
new file mode 100644
index 000000000000..26638d9c582d
--- /dev/null
+++ b/nixos/tests/nixos-test-driver/junit.nix
@@ -0,0 +1,25 @@
+# This tests the generation of junit files via the test driver.
+{
+  name = "junit";
+
+  extraDriverArgs = [ "--junit=junit.xml" ];
+
+  nodes.machine = {
+    # Speeds up the boot significantly
+    networking.useNetworkd = true;
+
+    environment.etc."something".text = "nothing";
+  };
+
+  testScript = ''
+    machine.start()
+    machine.wait_for_unit("multi-user.target")
+
+    with subtest("systemd-networkd is started"):
+      machine.succeed("systemctl status systemd-networkd.service")
+
+    with subtest("/etc is populated correctly"):
+      output = machine.succeed("cat /etc/something")
+      t.assertEqual(output, "nothing")
+  '';
+}
