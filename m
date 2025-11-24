From: "Gary Guo" <gary@garyguo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nixos/clamav: move the definition to a new file
Date: Mon, 24 Nov 2025 15:52:05 +0000
Message-ID: <464614.patch.a9bcf892f4a0@nixpkgs.nixlore.dev>
In-Reply-To: <464614@nixpkgs.nixlore.dev>
References: <464614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464614/commits/a9bcf892f4a0ba5f8ae27f7305d0665a43fa7b6f
X-GitHub-Login: nbdd0121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/clamav/clamonacc.nix  | 16 ++--------------
 nixos/tests/clamav/definition.nix | 21 +++++++++++++++++++++
 2 files changed, 23 insertions(+), 14 deletions(-)
 create mode 100644 nixos/tests/clamav/definition.nix

diff --git a/nixos/tests/clamav/clamonacc.nix b/nixos/tests/clamav/clamonacc.nix
index b84a195747e7..4e4ae25cc4ad 100644
--- a/nixos/tests/clamav/clamonacc.nix
+++ b/nixos/tests/clamav/clamonacc.nix
@@ -5,6 +5,8 @@
   name = "clamav";
   nodes = {
     machine = {
+      imports = [ ./definition.nix ];
+
       services.clamav = {
         daemon.enable = true;
         clamonacc.enable = true;
@@ -14,20 +16,6 @@
           OnAccessIncludePath = "/opt";
         };
       };
-
-      # Add the definition for our test file.
-      # We cannot download definitions from Internet using freshclam in sandboxed test.
-      systemd.tmpfiles.settings."10-eicar"."/var/lib/clamav/test.hdb".L.argument = "${pkgs.runCommand
-        "test.hdb"
-        { }
-        ''
-          echo CLAMAVTEST > testfile
-          ${lib.getExe' pkgs.clamav "sigtool"} --sha256 testfile > $out
-        ''
-      }";
-
-      # Test using /opt as the ClamAV on-access scanner-protected directory.
-      systemd.tmpfiles.settings."10-testdir"."/opt".d = { };
     };
   };
 
diff --git a/nixos/tests/clamav/definition.nix b/nixos/tests/clamav/definition.nix
new file mode 100644
index 000000000000..0bb0c8233ee4
--- /dev/null
+++ b/nixos/tests/clamav/definition.nix
@@ -0,0 +1,21 @@
+# Common definition used by ClamAV tests.
+#
+# ClamAV requires at least one definition to start.
+# We add a custom definition as we cannot download them from Internet using freshclam in sandboxed test.
+
+{ lib, pkgs, ... }:
+{
+  # Add the definition for our test file.
+  # We cannot download definitions from Internet using freshclam in sandboxed test.
+  systemd.tmpfiles.settings."10-test"."/var/lib/clamav/test.hdb".L.argument = "${pkgs.runCommand
+    "test.hdb"
+    { }
+    ''
+      echo CLAMAVTEST > testfile
+      ${lib.getExe' pkgs.clamav "sigtool"} --sha256 testfile > $out
+    ''
+  }";
+
+  # Test using /opt as the ClamAV on-access scanner-protected directory.
+  systemd.tmpfiles.settings."10-testdir"."/opt".d = { };
+}
