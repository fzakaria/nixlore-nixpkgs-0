From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixosTests.scanservjs: init
Date: Sun, 07 Jun 2026 18:47:03 +0000
Message-ID: <529221.patch.920f3ca259d5@nixpkgs.nixlore.dev>
In-Reply-To: <529221@nixpkgs.nixlore.dev>
References: <529221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529221/commits/920f3ca259d5f323d6872a494f0dd806171d1364
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test that the service starts and that it uses our configured (TCP) port.

It currently fails due to a regression that happened after NixOS 25.11,
see https://github.com/NixOS/nixpkgs/issues/475043
("nixos/scanservjs: settings (host/port) ignored in v3.0.4").
---
 nixos/tests/all-tests.nix  |  1 +
 nixos/tests/scanservjs.nix | 22 ++++++++++++++++++++++
 2 files changed, 23 insertions(+)
 create mode 100644 nixos/tests/scanservjs.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 9d01b75516f7..2d85c5f06001 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1489,6 +1489,7 @@ in
   sane = runTest ./sane.nix;
   sanoid = runTest ./sanoid.nix;
   saunafs = runTest ./saunafs.nix;
+  scanservjs = runTest ./scanservjs.nix;
   scaphandre = runTest ./scaphandre.nix;
   schleuder = runTest ./schleuder.nix;
   scion-freestanding-deployment = runTest ./scion/freestanding-deployment;
diff --git a/nixos/tests/scanservjs.nix b/nixos/tests/scanservjs.nix
new file mode 100644
index 000000000000..b003654a64d8
--- /dev/null
+++ b/nixos/tests/scanservjs.nix
@@ -0,0 +1,22 @@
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
