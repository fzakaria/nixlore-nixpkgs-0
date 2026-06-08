From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixosTests.scanservjs: init
Date: Mon, 08 Jun 2026 19:59:05 +0000
Message-ID: <529641.patch.7d27a9164b9f@nixpkgs.nixlore.dev>
In-Reply-To: <529641@nixpkgs.nixlore.dev>
References: <529641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529641/commits/7d27a9164b9fd8cbe3f09704489a6577c4538adf
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test that the service runs and uses our configured (TCP) port.

This should prevent https://github.com/NixOS/nixpkgs/issues/475043
("nixos/scanservjs: settings (host/port) ignored in v3.0.4") from
happening again.

(cherry picked from commit 32157e1c527cd71127d5344aaa411eea0f0233b8)
---
 nixos/tests/all-tests.nix  |  1 +
 nixos/tests/scanservjs.nix | 23 +++++++++++++++++++++++
 2 files changed, 24 insertions(+)
 create mode 100644 nixos/tests/scanservjs.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index d68e4d5eaaa5..a5d820bd50f0 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1487,6 +1487,7 @@ in
   sane = runTest ./sane.nix;
   sanoid = runTest ./sanoid.nix;
   saunafs = runTest ./saunafs.nix;
+  scanservjs = runTest ./scanservjs.nix;
   scaphandre = runTest ./scaphandre.nix;
   schleuder = runTest ./schleuder.nix;
   scion-freestanding-deployment = runTest ./scion/freestanding-deployment;
diff --git a/nixos/tests/scanservjs.nix b/nixos/tests/scanservjs.nix
new file mode 100644
index 000000000000..009b00a51d8e
--- /dev/null
+++ b/nixos/tests/scanservjs.nix
@@ -0,0 +1,23 @@
+let
+  port = 1234;
+in
+{
+  name = "scanservjs";
+
+  nodes.machine =
+    { ... }:
+    {
+      services.scanservjs = {
+        enable = true;
+        settings.host = "0.0.0.0";
+        settings.port = port;
+      };
+    };
+
+  testScript = ''
+    machine.wait_for_unit("scanservjs.service")
+    machine.wait_until_succeeds(
+        "curl --silent --fail --show-error --location http://localhost:${toString port}"
+    )
+  '';
+}
