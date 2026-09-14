From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/salt: init
Date: Mon, 14 Sep 2026 06:28:05 +0000
Message-ID: <563103.patch.2cc23d5c4856@nixpkgs.nixlore.dev>
In-Reply-To: <563103@nixpkgs.nixlore.dev>
References: <563103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563103/commits/2cc23d5c48562ce1b7affa831b27bdc3f41f6acd
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix        |  1 +
 nixos/tests/salt.nix             | 53 ++++++++++++++++++++++++++++++++
 pkgs/by-name/sa/salt/package.nix |  3 ++
 3 files changed, 57 insertions(+)
 create mode 100644 nixos/tests/salt.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index a02c12f93e92..e193c1745c4c 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1660,6 +1660,7 @@ in
   rxe = runTest ./rxe.nix;
   sabnzbd = runTest ./sabnzbd.nix;
   sabnzbd-module = runTest ./sabnzbd-module.nix;
+  salt = runTest ./salt.nix;
   samba = runTest ./samba.nix;
   samba-wsdd = runTest ./samba-wsdd.nix;
   sane = runTest ./sane.nix;
diff --git a/nixos/tests/salt.nix b/nixos/tests/salt.nix
new file mode 100644
index 000000000000..f774f50f0606
--- /dev/null
+++ b/nixos/tests/salt.nix
@@ -0,0 +1,53 @@
+{ lib, ... }:
+{
+  name = "salt";
+  meta.maintainers = [ lib.maintainers.h7x4 ];
+
+  containers = {
+    master = {
+      services.salt.master = {
+        enable = true;
+        configuration.file_roots.base = [ "/etc/salt/srv" ];
+      };
+
+      environment.etc = {
+        "salt/srv/top.sls".text = ''
+          base:
+            '*':
+              - testfile
+        '';
+        "salt/srv/testfile.sls".text = ''
+          /root/testfile.txt:
+            file.managed:
+              - contents: Hello from the Salt master!
+        '';
+      };
+
+      networking.firewall.allowedTCPPorts = [
+        4505
+        4506
+      ];
+    };
+
+    minion = {
+      services.salt.minion = {
+        enable = true;
+        configuration.master = "master";
+      };
+    };
+  };
+
+  testScript = ''
+    start_all()
+
+    master.wait_for_unit("salt-master.service")
+    minion.wait_for_unit("salt-minion.service")
+
+    master.wait_until_succeeds("salt-key --list=pre | grep -qx minion")
+    master.succeed("salt-key --accept=minion --yes")
+    master.wait_until_succeeds("salt minion test.ping")
+
+    minion.succeed("salt-call state.highstate")
+    minion.succeed("grep -qx 'Hello from the Salt master!' /root/testfile.txt")
+  '';
+}
diff --git a/pkgs/by-name/sa/salt/package.nix b/pkgs/by-name/sa/salt/package.nix
index df10c1a43282..27937aae2ba0 100644
--- a/pkgs/by-name/sa/salt/package.nix
+++ b/pkgs/by-name/sa/salt/package.nix
@@ -7,6 +7,7 @@
   # Many Salt modules require various Python modules to be installed,
   # passing them in this array enables Salt to find them.
   extraInputs ? [ ],
+  nixosTests,
 }:
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
@@ -66,6 +67,8 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   # as is it rather long.
   doCheck = false;
 
+  passthru.tests.nixos = nixosTests.salt;
+
   meta = {
     homepage = "https://saltproject.io/";
     changelog = "https://docs.saltproject.io/en/latest/topics/releases/${finalAttrs.version}.html";
