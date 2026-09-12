From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ovn: add passthru system tests
Date: Sat, 12 Sep 2026 17:30:34 +0000
Message-ID: <562650.patch.67759c852146@nixpkgs.nixlore.dev>
In-Reply-To: <562650@nixpkgs.nixlore.dev>
References: <562650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562650/commits/67759c852146ea04623dc1013fcd2daa0c0da53e
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These validate that datapath (userspace and kernel) works as intended.

Assisted-by: Codex, gpt-5.6-sol high
---
 pkgs/by-name/ov/ovn/package.nix |  7 ++-
 pkgs/by-name/ov/ovn/tests.nix   | 80 +++++++++++++++++++++++++++++++++
 2 files changed, 86 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/ov/ovn/tests.nix

diff --git a/pkgs/by-name/ov/ovn/package.nix b/pkgs/by-name/ov/ovn/package.nix
index 515a4ce4e4d4..72daedd7ac81 100644
--- a/pkgs/by-name/ov/ovn/package.nix
+++ b/pkgs/by-name/ov/ovn/package.nix
@@ -1,4 +1,5 @@
 {
+  callPackage,
   lib,
   stdenv,
   fetchFromGitHub,
@@ -162,7 +163,11 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postCheck
   '';
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    tests = callPackage ./tests.nix { ovn = finalAttrs.finalPackage; };
+
+    updateScript = nix-update-script { };
+  };
 
   meta = {
     description = "Open Virtual Network";
diff --git a/pkgs/by-name/ov/ovn/tests.nix b/pkgs/by-name/ov/ovn/tests.nix
new file mode 100644
index 000000000000..8b2279726d93
--- /dev/null
+++ b/pkgs/by-name/ov/ovn/tests.nix
@@ -0,0 +1,80 @@
+{ ovn, testers }:
+
+let
+  systemTestData = ovn.overrideAttrs {
+    doCheck = false;
+    outputs = [ "out" ];
+    installPhase = "cp -a . $out";
+    postInstall = "";
+    dontFixup = true;
+  };
+
+  mkSystemTest =
+    {
+      mode,
+      makeTarget,
+      testSuite,
+    }:
+    testers.runNixOSTest {
+      name = "ovn-system-tests-${mode}";
+
+      nodes.machine = { pkgs, ... }: {
+        # These get in the way of some tests.
+        networking = {
+          firewall.enable = false;
+          useDHCP = false;
+        };
+
+        environment.systemPackages = with pkgs; [
+          bc
+          curl
+          ethtool
+          gnumake
+          iproute2
+          iputils
+          kmod
+          net-tools
+          nfdump
+          nftables
+          nmap
+          openssl
+          procps
+          tcpdump
+          util-linux
+          wget
+          which
+          (python3.withPackages (ps: [ ps.scapy ]))
+        ];
+      };
+
+      testScript = ''
+        machine.succeed(
+            "mkdir -p /build",
+            # Makefiles contain absolute references to the build directory.
+            "cp -a ${systemTestData} /build/source",
+            "chmod -R u+w /build/source",
+            r"""
+            if ! SKIP_UNSTABLE=yes make -C /build/source ${makeTarget}; then
+              echo "Some tests failed. Collecting logs for analysis..."
+              find /build/source/tests/${testSuite}.dir -type f \
+                -exec echo "==== Contents of {} ====" \; \
+                -exec cat {} \;
+              exit 1
+            fi
+            """,
+        )
+      '';
+    };
+in
+{
+  system-userspace = mkSystemTest {
+    mode = "userspace";
+    makeTarget = "check-system-userspace";
+    testSuite = "system-userspace-testsuite";
+  };
+  system-kernel = mkSystemTest {
+    mode = "kernel";
+    makeTarget = "check-kernel";
+    testSuite = "system-kmod-testsuite";
+  };
+}
