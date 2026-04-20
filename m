From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lakefs: add NixOS integration test
Date: Mon, 20 Apr 2026 14:51:43 +0000
Message-ID: <511760.patch.ffe89292b8ba@nixpkgs.nixlore.dev>
In-Reply-To: <511760@nixpkgs.nixlore.dev>
References: <511760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511760/commits/ffe89292b8ba1977d1399bc486ac47257607a4ba
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Register a VM test that starts the service, checks its health endpoint and web UI, and verifies that both generated secret files are initialized.

Assisted-by: Codex (gpt-6-luna)
---
 nixos/tests/all-tests.nix |  1 +
 nixos/tests/lakefs.nix    | 30 ++++++++++++++++++++++++++++++
 2 files changed, 31 insertions(+)
 create mode 100644 nixos/tests/lakefs.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 782908e3a6b5..21b0c53ed457 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1009,6 +1009,7 @@ in
   labgrid = runTest ./labgrid.nix;
   lact = runTest ./lact.nix;
   ladybird = runTest ./ladybird.nix;
+  lakefs = runTest ./lakefs.nix;
   languagetool = runTest ./languagetool.nix;
   lanraragi = runTest ./lanraragi.nix;
   lasuite-docs = runTest ./web-apps/lasuite-docs.nix;
diff --git a/nixos/tests/lakefs.nix b/nixos/tests/lakefs.nix
new file mode 100644
index 000000000000..4cda2f57dad0
--- /dev/null
+++ b/nixos/tests/lakefs.nix
@@ -0,0 +1,30 @@
+{ lib, ... }:
+{
+  name = "lakefs";
+
+  meta.maintainers = with lib.maintainers; [ philocalyst ];
+
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      services.lakefs = {
+        enable = true;
+        settings.installation = {
+          user_name = "admin";
+          access_key_id = "laketest";
+          secret_access_key = "laketest-secret-access-key";
+        };
+      };
+
+      environment.systemPackages = [ pkgs.curl ];
+    };
+
+  testScript = ''
+    machine.wait_for_unit("lakefs.service")
+    machine.wait_for_open_port(8000)
+    machine.succeed("curl --fail http://127.0.0.1:8000/_health")
+    machine.succeed("curl --fail --location http://127.0.0.1:8000/ > /dev/null")
+    machine.succeed("test -s /var/lib/lakefs/auth_encrypt_secret_key")
+    machine.succeed("test -s /var/lib/lakefs/blockstore_signing_secret_key")
+  '';
+}
