From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/krill: init
Date: Thu, 13 Aug 2026 11:39:05 +0000
Message-ID: <552258.patch.b6e03e62a22f@nixpkgs.nixlore.dev>
In-Reply-To: <552258@nixpkgs.nixlore.dev>
References: <552258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552258/commits/b6e03e62a22f1d31ca0e1d066fda46e2c8704979
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix         |  1 +
 nixos/tests/krill.nix             | 41 +++++++++++++++++++++++++++++++
 pkgs/by-name/kr/krill/package.nix |  3 +++
 3 files changed, 45 insertions(+)
 create mode 100644 nixos/tests/krill.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index d1264176df3e..863c44a9fbcd 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -912,6 +912,7 @@ in
   komga = runTest ./komga.nix;
   komodo-periphery = runTest ./komodo-periphery.nix;
   krb5 = discoverTests (import ./krb5);
+  krill = runTest ./krill.nix;
   ksm = runTest ./ksm.nix;
   kthxbye = runTest ./kthxbye.nix;
   kubernetes = handleTestOn [ "x86_64-linux" ] ./kubernetes { };
diff --git a/nixos/tests/krill.nix b/nixos/tests/krill.nix
new file mode 100644
index 000000000000..e1caae8cad4d
--- /dev/null
+++ b/nixos/tests/krill.nix
@@ -0,0 +1,41 @@
+{ pkgs, lib, ... }:
+
+{
+  name = "krill";
+
+  meta = {
+    maintainers = [ lib.maintainers.stepbrobd ];
+    teams = [ lib.teams.ngi ];
+  };
+
+  nodes.machine = {
+    services.krill = {
+      enable = true;
+      settings = {
+        admin_token = "krill-nixos-test";
+        # VM have no internet
+        bgp_riswhois_enabled = false;
+        # embedded trust anchor
+        testbed = {
+          ta_aia = "rsync://krill.test/ta/ta.cer";
+          ta_uri = "https://krill.test/ta/ta.cer";
+          rrdp_base_uri = "https://krill.test/rrdp/";
+          rsync_jail = "rsync://krill.test/repo/";
+        };
+      };
+    };
+  };
+
+  testScript = ''
+    start_all()
+
+    machine.wait_for_unit("krill.service")
+    machine.wait_for_open_port(3000)
+
+    machine.wait_until_succeeds("krillc health")
+
+    assert "${pkgs.krill.version}" in machine.succeed("krillc info")
+
+    machine.wait_until_succeeds("krillc show --ca testbed")
+  '';
+}
diff --git a/pkgs/by-name/kr/krill/package.nix b/pkgs/by-name/kr/krill/package.nix
index b031ea4158f2..d2d8601abc07 100644
--- a/pkgs/by-name/kr/krill/package.nix
+++ b/pkgs/by-name/kr/krill/package.nix
@@ -2,6 +2,7 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  nixosTests,
   openssl,
   pkg-config,
   stdenv,
@@ -36,6 +37,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   nativeInstallCheckInputs = [ versionCheckHook ];
   versionCheckProgramArg = "--version";
 
+  passthru.tests = { inherit (nixosTests) krill; };
+
   meta = {
     mainProgram = "krillc";
     description = "RPKI Certificate Authority and Publication Server written in Rust";
