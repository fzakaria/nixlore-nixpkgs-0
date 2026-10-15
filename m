From: =?utf-8?q?L=C3=A9ana?= <leana.jiang+git@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixosTests.command-not-found: init
Date: Thu, 15 Oct 2026 17:46:04 +0000
Message-ID: <574536.patch.4b976f969cd6@nixpkgs.nixlore.dev>
In-Reply-To: <574536@nixpkgs.nixlore.dev>
References: <574536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574536/commits/4b976f969cd61eebd758ab5a33643e5b31e075b5
X-GitHub-Login: leana8959
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checks the priority of command-not-found configuration.

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 nixos/tests/all-tests.nix         |  1 +
 nixos/tests/command-not-found.nix | 50 +++++++++++++++++++++++++++++++
 2 files changed, 51 insertions(+)
 create mode 100644 nixos/tests/command-not-found.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index c004c98fe64e..27f280fc0ab9 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -460,6 +460,7 @@ in
   coder = runTest ./coder.nix;
   collectd = runTest ./collectd.nix;
   commafeed = runTest ./commafeed.nix;
+  command-not-found = runTest ./command-not-found.nix;
   connman = runTest ./connman.nix;
   console = runTest ./console.nix;
   console-xkb-and-i18n = runTest ./console-xkb-and-i18n.nix;
diff --git a/nixos/tests/command-not-found.nix b/nixos/tests/command-not-found.nix
new file mode 100644
index 000000000000..2b509b3a0195
--- /dev/null
+++ b/nixos/tests/command-not-found.nix
@@ -0,0 +1,50 @@
+{
+  name = "command-not-found";
+
+  containers.machine =
+    { lib, config, ... }:
+    {
+      assertions = [
+        {
+          assertion = config.programs.command-not-found.enable;
+          message = "command-not-found should be enabled when the database file is present.";
+        }
+      ];
+      programs.command-not-found.dbPath = lib.toFile "fake-db" "";
+    };
+
+  containers.machineWithoutCommandNotFound = { config, ... }: {
+    assertions = [
+      {
+        assertion = !config.programs.command-not-found.enable;
+        message = "command-not-found should be disabled when the database file is not present.";
+      }
+    ];
+    # Explicitely set a path that doesn't exist to test, in case hydra writes the programs database which will fail this test.
+    programs.command-not-found.dbPath = "/path/that/surely/doesnt/exist";
+  };
+
+  containers.machineMinimalProfile =
+    {
+      lib,
+      modulesPath,
+      config,
+      ...
+    }:
+    {
+      assertions = [
+        {
+          assertion = !config.programs.command-not-found.enable;
+          message = "command-not-found should not conflict with minimal profile's definition.";
+        }
+      ];
+      imports = [ (modulesPath + "/profiles/minimal.nix") ];
+      programs.command-not-found.dbPath = lib.toFile "fake-db" "";
+    };
+
+  testScript = _: /* python */ ''
+    machine.start()
+    stdout = machine.fail("command-not-found 2>&1 this-command-doesnt-exist")
+    assert "this-command-doesnt-exist: command not found" in stdout
+  '';
+}
