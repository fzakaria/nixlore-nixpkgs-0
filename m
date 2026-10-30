From: "Marcin Rogacki" <rogacki.m@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/tests/yaml-schema-lint: init tests
Date: Fri, 30 Oct 2026 14:34:46 +0000
Message-ID: <580998.patch.9e449181f222@nixpkgs.nixlore.dev>
In-Reply-To: <580998@nixpkgs.nixlore.dev>
References: <580998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580998/commits/9e449181f222c0920476e144ed1fbd73884f913e
X-GitHub-Login: marcinrogacki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix        |  1 +
 nixos/tests/yaml-schema-lint.nix | 63 ++++++++++++++++++++++++++++++++
 2 files changed, 64 insertions(+)
 create mode 100644 nixos/tests/yaml-schema-lint.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 3909334e0f78..39aabfc1b85b 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -2072,6 +2072,7 @@ in
   xss-lock = runTest ./xss-lock.nix;
   xterm = runTest ./xterm.nix;
   xxh = runTest ./xxh.nix;
+  yaml-schema-lint = runTest ./yaml-schema-lint.nix;
   yarr = runTest ./yarr.nix;
   yb = pkgs.callPackage ./yb.nix { inherit (pkgs.yb.passthru) ybPivHarnessTests; };
   ydotool = import ./ydotool.nix {
diff --git a/nixos/tests/yaml-schema-lint.nix b/nixos/tests/yaml-schema-lint.nix
new file mode 100644
index 000000000000..8c068491a167
--- /dev/null
+++ b/nixos/tests/yaml-schema-lint.nix
@@ -0,0 +1,63 @@
+{ pkgs, ... }:
+
+{
+  name = "yaml-schema-lint";
+  meta = {
+    inherit (pkgs.yaml-schema-lint.meta) maintainers;
+  };
+
+  # Containers can easily be run in virtualised environments, e.g., CI systems
+  # and VM features are not required to test a CLI tool
+  containers.machine =
+    { pkgs, ... }:
+    {
+      users.users.alice = {
+        isNormalUser = true;
+        packages = [ pkgs.yaml-schema-lint ];
+      };
+    };
+
+  testScript =
+    { containers }:
+    let
+      schema = pkgs.writeText "schema.yaml" ''
+        type: object
+        properties:
+          name:
+            type: string
+        required:
+          - name
+      '';
+      validYaml = pkgs.writeText "valid.yaml" ''
+        # yaml-language-server: $schema=./schema.yaml
+        name: "test"
+      '';
+      invalidYaml = pkgs.writeText "invalid.yaml" ''
+        # yaml-language-server: $schema=./schema.yaml
+        name: 1
+      '';
+      user = containers.machine.users.users.alice;
+      schemaPath = "${user.home}/schema.yaml";
+      validYamlPath = "${user.home}/valid.yaml";
+      invalidYamlPath = "${user.home}/invalid.yaml";
+    in
+    ''
+      machine.start()
+
+      machine.succeed("su -- alice -c 'which yaml-schema-lint'")
+
+      machine.copy_from_host("${schema}", "${schemaPath}")
+      machine.copy_from_host("${validYaml}", "${validYamlPath}")
+      machine.copy_from_host("${invalidYaml}", "${invalidYamlPath}")
+
+      with subtest("valid schema"):
+          machine.succeed(
+              "su -- alice -c 'yaml-schema-lint --no-schema-store ${validYamlPath}'"
+          )
+
+      with subtest("invalid schema"):
+          machine.fail(
+              "su -- alice -c 'yaml-schema-lint --no-schema-store ${invalidYamlPath}'"
+          )
+    '';
+}
