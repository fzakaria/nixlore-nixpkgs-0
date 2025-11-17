From: "Silvan Mosberger" <silvan.mosberger@moduscreate.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/acl: init
Date: Mon, 17 Nov 2025 15:03:10 +0000
Message-ID: <462597.patch.1bb71bca9f43@nixpkgs.nixlore.dev>
In-Reply-To: <462597@nixpkgs.nixlore.dev>
References: <462597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462597/commits/1bb71bca9f43ec0ba793ccbb799083e584aa93ec
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds a NixOS test for the package check phase, because they depend on
ACLs and users, which are not available in the sandbox.
---
 nixos/tests/acl.nix       | 33 +++++++++++++++++++++++++++++++++
 nixos/tests/all-tests.nix |  1 +
 2 files changed, 34 insertions(+)
 create mode 100644 nixos/tests/acl.nix

diff --git a/nixos/tests/acl.nix b/nixos/tests/acl.nix
new file mode 100644
index 000000000000..189abc08f420
--- /dev/null
+++ b/nixos/tests/acl.nix
@@ -0,0 +1,33 @@
+{
+  vmTools,
+  perl,
+  coreutils,
+  acl,
+}:
+# Can't run this within a VM because tests require root access
+# Can't easily use a standard VM test because we need to have access to intermediate build results
+vmTools.runInLinuxVM (
+  acl.overrideAttrs (old: {
+    postPatch = old.postPatch or "" + ''
+      # The runwrapper uses LD_PRELOAD to override available user/groups
+      substituteInPlace Makefile.in --replace-fail \
+        'TEST_LOG_COMPILER = $(srcdir)/test/runwrapper' \
+        'TEST_LOG_COMPILER = $(srcdir)/test/run'
+    '';
+    nativeCheckInputs = old.nativeCheckInputs or [ ] ++ [
+      perl
+      # By default `ls` would come from bootstrap tools,
+      # which doesn't support showing ACLs, which the tests rely on
+      coreutils
+    ];
+    preCheck = ''
+      cp test/test.passwd /etc/passwd
+      cp test/test.group /etc/group
+    '';
+    doCheck = true;
+    outputs = [ "out" ];
+    installPhase = ''
+      touch $out
+    '';
+  })
+)
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index ac16eaf315a7..bd0bbbaff891 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -188,6 +188,7 @@ in
   # keep-sorted start case=no numeric=no block=yes
   _3proxy = runTest ./3proxy.nix;
   aaaaxy = runTest ./aaaaxy.nix;
+  acl = pkgs.callPackage ./acl.nix { };
   acme = import ./acme/default.nix {
     inherit runTest;
     inherit (pkgs) lib;
