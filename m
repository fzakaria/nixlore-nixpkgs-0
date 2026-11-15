From: "yvt" <i@yvt.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixosTests.shufflecake: init
Date: Sun, 15 Nov 2026 10:03:00 +0000
Message-ID: <588530.patch.2c496e180668@nixpkgs.nixlore.dev>
In-Reply-To: <588530@nixpkgs.nixlore.dev>
References: <588530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588530/commits/2c496e18066825d145636ec7d7f1134ecf99f699
X-GitHub-Login: yvt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test the operation of the executable and kernel module provided by
`linuxPackages.shufflecake`.
---
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/shufflecake.nix                   | 27 +++++++++++++++++++
 .../os-specific/linux/shufflecake/default.nix |  3 +++
 3 files changed, 31 insertions(+)
 create mode 100644 nixos/tests/shufflecake.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index c6769b8b9cec..207cb50ed267 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1692,6 +1692,7 @@ in
   shelfmark = runTest ./shelfmark.nix;
   shiori = runTest ./shiori.nix;
   shoko = import ./shoko.nix { inherit runTest; };
+  shufflecake = runTest ./shufflecake.nix;
   signal-desktop = runTest ./signal-desktop.nix;
   silverbullet = runTest ./silverbullet.nix;
   simple-container = runTest ./simple-container.nix;
diff --git a/nixos/tests/shufflecake.nix b/nixos/tests/shufflecake.nix
new file mode 100644
index 000000000000..2af6e076a999
--- /dev/null
+++ b/nixos/tests/shufflecake.nix
@@ -0,0 +1,27 @@
+{
+  name = "shufflecake";
+
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      environment.systemPackages = [
+        pkgs.linuxPackages.shufflecake
+        pkgs.openssl
+      ];
+
+      boot.extraModulePackages = [ pkgs.linuxPackages.shufflecake.out ];
+    };
+
+  testScript = ''
+    # Create an empty disk image
+    machine.succeed("fallocate -l10m /tmp/foo; losetup /dev/loop0 /tmp/foo")
+
+    # Initialize a shufflecake device on it
+    machine.succeed("openssl rand -base64 32 > /tmp/password.txt")
+    machine.succeed("sflc init --num-volumes=1 /dev/loop0 < /tmp/password.txt")
+
+    # Open the shufflecake device
+    machine.succeed("sflc open /dev/loop0 < /tmp/password.txt")
+    machine.succeed("stat /dev/mapper/sflc_0_0")
+  '';
+}
diff --git a/pkgs/os-specific/linux/shufflecake/default.nix b/pkgs/os-specific/linux/shufflecake/default.nix
index 27388d3e33a4..34700505e54b 100644
--- a/pkgs/os-specific/linux/shufflecake/default.nix
+++ b/pkgs/os-specific/linux/shufflecake/default.nix
@@ -6,6 +6,7 @@
   fetchFromCodeberg,
   libgcrypt,
   lvm2,
+  nixosTests,
 }:
 stdenv.mkDerivation (finalAttrs: {
   name = "${finalAttrs.pname}-${finalAttrs.version}-${kernel.version}";
@@ -53,6 +54,8 @@ stdenv.mkDerivation (finalAttrs: {
     ln -s sflc $bin/bin/shufflecake
   '';
 
+  passthru.tests = { inherit (nixosTests) shufflecake; };
+
   meta = {
     description = "Plausible deniability (hidden storage) layer for Linux";
     homepage = "https://shufflecake.net";
