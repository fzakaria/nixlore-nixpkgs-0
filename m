From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/tests/lastlog: init
Date: Mon, 28 Jul 2025 22:00:21 +0000
Message-ID: <429203.patch.0efdf36544bf@nixpkgs.nixlore.dev>
In-Reply-To: <429203@nixpkgs.nixlore.dev>
References: <429203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429203/commits/0efdf36544bf6a2863a3fe6b8b383a3d01cb8db0
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix              |  1 +
 nixos/tests/pam/pam-lastlog.nix        | 21 +++++++++++++++++++++
 pkgs/by-name/li/linux-pam/package.nix  |  1 +
 pkgs/by-name/ut/util-linux/package.nix |  5 +++++
 4 files changed, 28 insertions(+)
 create mode 100644 nixos/tests/pam/pam-lastlog.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index b24bc4d7d7af..2032e5ae051e 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1115,6 +1115,7 @@ in
   packagekit = runTest ./packagekit.nix;
   paisa = runTest ./paisa.nix;
   pam-file-contents = runTest ./pam/pam-file-contents.nix;
+  pam-lastlog = runTest ./pam/pam-lastlog.nix;
   pam-oath-login = runTest ./pam/pam-oath-login.nix;
   pam-u2f = runTest ./pam/pam-u2f.nix;
   pam-ussh = runTest ./pam/pam-ussh.nix;
diff --git a/nixos/tests/pam/pam-lastlog.nix b/nixos/tests/pam/pam-lastlog.nix
new file mode 100644
index 000000000000..837c84e1e601
--- /dev/null
+++ b/nixos/tests/pam/pam-lastlog.nix
@@ -0,0 +1,21 @@
+{ ... }:
+
+{
+  name = "pam-lastlog";
+
+  nodes.machine =
+    { ... }:
+    {
+      # we abuse run0 for a quick login as root as to not require setting up accounts and passwords
+      security.pam.services.systemd-run0 = {
+        updateWtmp = true; # enable lastlog
+      };
+    };
+
+  testScript = ''
+    machine.wait_for_unit("multi-user.target")
+    machine.succeed("run0 --pty true") # perform full login
+    print(machine.succeed("lastlog2 --active --user root"))
+    machine.succeed("stat /var/lib/lastlog/lastlog2.db")
+  '';
+}
diff --git a/pkgs/by-name/li/linux-pam/package.nix b/pkgs/by-name/li/linux-pam/package.nix
index 1078aaebbba2..97b67d2131bf 100644
--- a/pkgs/by-name/li/linux-pam/package.nix
+++ b/pkgs/by-name/li/linux-pam/package.nix
@@ -84,6 +84,7 @@ stdenv.mkDerivation rec {
     inherit (nixosTests)
       pam-oath-login
       pam-u2f
+      pam-lastlog
       shadow
       sssd-ldap
       ;
diff --git a/pkgs/by-name/ut/util-linux/package.nix b/pkgs/by-name/ut/util-linux/package.nix
index 03a2a82098cd..6451e9f4834b 100644
--- a/pkgs/by-name/ut/util-linux/package.nix
+++ b/pkgs/by-name/ut/util-linux/package.nix
@@ -31,6 +31,7 @@
   # Doesn't build on Darwin, also doesn't really make sense on Darwin
   withLastlog ? !stdenv.hostPlatform.isDarwin,
   gitUpdater,
+  nixosTests,
 }:
 
 let
@@ -227,6 +228,10 @@ stdenv.mkDerivation (finalPackage: rec {
     # encode upstream assumption to be used in man-db
     # https://github.com/util-linux/util-linux/commit/8886d84e25a457702b45194d69a47313f76dc6bc
     hasCol = stdenv.hostPlatform.libc == "glibc";
+
+    tests = {
+      inherit (nixosTests) pam-lastlog;
+    };
   };
 
   meta = {
