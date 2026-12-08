From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixos/tests/policyserv: init
Date: Tue, 08 Dec 2026 02:03:20 +0000
Message-ID: <599048.patch.d4957a58984f@nixpkgs.nixlore.dev>
In-Reply-To: <599048@nixpkgs.nixlore.dev>
References: <599048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599048/commits/d4957a58984fedc803ad96771280315740daa413
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix              |  1 +
 nixos/tests/matrix/policyserv.nix      | 32 ++++++++++++++++++++++++++
 pkgs/by-name/po/policyserv/package.nix |  6 ++++-
 3 files changed, 38 insertions(+), 1 deletion(-)
 create mode 100644 nixos/tests/matrix/policyserv.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index af6ef0de25b8..e4a285debfab 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1527,6 +1527,7 @@ in
     "x86_64-linux"
   ] ./podman/tls-ghostunnel.nix { };
   polaris = runTest ./polaris.nix;
+  policyserv = runTest ./matrix/policyserv.nix;
   pomerium = handleTestOn [ "x86_64-linux" ] ./pomerium.nix { };
   portmaster = runTest ./portmaster.nix;
   portunus = runTest ./portunus.nix;
diff --git a/nixos/tests/matrix/policyserv.nix b/nixos/tests/matrix/policyserv.nix
new file mode 100644
index 000000000000..2c4f2ef3ef93
--- /dev/null
+++ b/nixos/tests/matrix/policyserv.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  ...
+}:
+{
+  name = "policyserv";
+
+  meta.maintainers = with lib.maintainers; [ hexa ];
+
+  containers.machine = {
+    services.policyserv = {
+      enable = true;
+      settings = {
+        PS_HOMESERVER_NAME = "policyserv.local";
+      };
+    };
+  };
+
+  testScript =
+    { containers, ... }:
+    # python
+    ''
+      machine.wait_for_unit("policyserv.service")
+      machine.wait_for_open_port(8080)
+
+      machine.succeed("curl --fail http://${containers.machine.services.policyserv.settings.PS_HTTP_BIND}/.well-known/matrix/policy_server")
+
+      with subtest("Hardening"):
+        machine.log(machine.execute("systemd-analyze security policyserv.service | grep -v ✓")[1])
+    '';
+
+}
diff --git a/pkgs/by-name/po/policyserv/package.nix b/pkgs/by-name/po/policyserv/package.nix
index 97dc122b3644..3da7cd660421 100644
--- a/pkgs/by-name/po/policyserv/package.nix
+++ b/pkgs/by-name/po/policyserv/package.nix
@@ -3,6 +3,7 @@
   buildGoModule,
   fetchFromGitHub,
   nix-update-script,
+  nixosTests,
 }:
 
 buildGoModule (finalAttrs: {
@@ -32,7 +33,10 @@ buildGoModule (finalAttrs: {
     mv $out/bin/{app,policyserv}
   '';
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    updateScript = nix-update-script { };
+    tests = { inherit (nixosTests) policyserv; };
+  };
 
   __structuredAttrs = true;
 
