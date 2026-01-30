From: "ibizaman" <ibizaman@tiserbox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/13] hardcoded-secret: define behavior test for contract for secrets
Date: Fri, 30 Jan 2026 20:04:51 +0000
Message-ID: <485453.patch.e39ea8f668d0@nixpkgs.nixlore.dev>
In-Reply-To: <485453@nixpkgs.nixlore.dev>
References: <485453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485453/commits/e39ea8f668d0386441d1b3fd7e18cee2c91a5989
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix                     |  1 +
 .../contracts/secrets/hardcoded-secret.nix    | 26 +++++++++++++++++++
 2 files changed, 27 insertions(+)
 create mode 100644 nixos/tests/contracts/secrets/hardcoded-secret.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 58cddfabe0b7..0386bc7e571b 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -404,6 +404,7 @@ in
   containers-restart_networking = runTest ./containers-restart_networking.nix;
   containers-tmpfs = runTest ./containers-tmpfs.nix;
   containers-unified-hierarchy = runTest ./containers-unified-hierarchy.nix;
+  contracts-secrets-hardcoded-secret = runTest ./contracts/secrets/hardcoded-secret.nix;
   convos = runTest ./convos.nix;
   corerad = runTest ./corerad.nix;
   corteza = runTest ./corteza.nix;
diff --git a/nixos/tests/contracts/secrets/hardcoded-secret.nix b/nixos/tests/contracts/secrets/hardcoded-secret.nix
new file mode 100644
index 000000000000..cb10c2b2b384
--- /dev/null
+++ b/nixos/tests/contracts/secrets/hardcoded-secret.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  config,
+  pkgs,
+  ...
+}:
+lib.contracts.secrets.behaviorTest {
+  name = "contracts-secrets-hardcoded-secret";
+  providerRoot = [
+    "testing"
+    "hardcoded-secret"
+    "mysecret"
+  ];
+  extraModules = [
+    ../../../modules/testing/hardcoded-secret.nix
+    (
+      { config, ... }:
+      {
+        testing.hardcoded-secret.mysecret.providerOptions.content = config.test.content;
+      }
+    )
+  ];
+}
+// {
+  meta.maintainers = [ lib.maintainers.ibizaman ];
+}
