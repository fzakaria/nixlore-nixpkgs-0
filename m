From: "Cathal Mullan" <contact@cathal.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/tests/openssh: add jemalloc variant
Date: Thu, 19 Nov 2026 19:28:36 +0000
Message-ID: <590565.patch.4996a9dc69a6@nixpkgs.nixlore.dev>
In-Reply-To: <590565@nixpkgs.nixlore.dev>
References: <590565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590565/commits/4996a9dc69a636a833e02da0e5a5e4729ce05d60
X-GitHub-Login: CathalMullan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix                | 10 +++++++++-
 nixos/tests/openssh.nix                  |  8 ++++++--
 pkgs/tools/networking/openssh/common.nix |  1 +
 3 files changed, 16 insertions(+), 3 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 3909334e0f78..23518bb12b86 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1402,7 +1402,15 @@ in
   opensmtpd = handleTest ./opensmtpd.nix { };
   opensmtpd-rspamd = handleTest ./opensmtpd-rspamd.nix { };
   opensnitch = runTest ./opensnitch.nix;
-  openssh = runTest ./openssh.nix;
+  openssh = runTest {
+    imports = [ ./openssh.nix ];
+    _module.args.testName = "openssh";
+  };
+  openssh-jemalloc = runTest {
+    imports = [ ./openssh.nix ];
+    _module.args.testName = "openssh-jemalloc";
+    defaults.environment.memoryAllocator.provider = "jemalloc";
+  };
   openstack-image-metadata =
     (handleTestOn [ "x86_64-linux" ] ./openstack-image.nix { }).metadata or { };
   openstack-image-userdata =
diff --git a/nixos/tests/openssh.nix b/nixos/tests/openssh.nix
index 161191b6350c..703a37d538d1 100644
--- a/nixos/tests/openssh.nix
+++ b/nixos/tests/openssh.nix
@@ -1,4 +1,8 @@
-{ pkgs, ... }:
+{
+  testName,
+  pkgs,
+  ...
+}:
 
 let
   inherit (import ./ssh-keys.nix pkgs)
@@ -9,7 +13,7 @@ let
     ;
 in
 {
-  name = "openssh";
+  name = testName;
   meta = with pkgs.lib.maintainers; {
     maintainers = [ aszlig ];
   };
diff --git a/pkgs/tools/networking/openssh/common.nix b/pkgs/tools/networking/openssh/common.nix
index d439dba5f2b0..d3d4ee7f0392 100644
--- a/pkgs/tools/networking/openssh/common.nix
+++ b/pkgs/tools/networking/openssh/common.nix
@@ -277,6 +277,7 @@ stdenv.mkDerivation (finalAttrs: {
       {
         borgbackup-integration = withThisSsh nixosTests.borgbackup;
         nixosTest = withThisSsh nixosTests.openssh;
+        nixosTest-jemalloc = withThisSsh nixosTests.openssh-jemalloc;
         initrd-network-openssh = withThisSsh nixosTests.systemd-initrd-networkd-ssh;
         openssh = finalAttrs.finalPackage.overrideAttrs (previousAttrs: {
           pname = previousAttrs.pname + "-test";
