From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/23] nixos/tests/initrd-luks-empty-passphrase: Explicitly set 'boot.initrd.systemd.enable'
Date: Fri, 22 Aug 2025 05:45:24 +0000
Message-ID: <435781.patch.1718e9f74500@nixpkgs.nixlore.dev>
In-Reply-To: <435781@nixpkgs.nixlore.dev>
References: <435781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435781/commits/1718e9f745006f167c9566bc29e13ece087b02ae
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix                    | 5 ++++-
 nixos/tests/initrd-luks-empty-passphrase.nix | 8 +++-----
 2 files changed, 7 insertions(+), 6 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 1eed27e00a54..894ed9020894 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -769,7 +769,10 @@ in
   };
   influxdb = runTest ./influxdb.nix;
   influxdb2 = runTest ./influxdb2.nix;
-  initrd-luks-empty-passphrase = runTest ./initrd-luks-empty-passphrase.nix;
+  initrd-luks-empty-passphrase = runTest {
+    imports = [ ./initrd-luks-empty-passphrase.nix ];
+    _module.args.systemdStage1 = false;
+  };
   initrd-network-openvpn = handleTestOn [ "x86_64-linux" "i686-linux" ] ./initrd-network-openvpn { };
   initrd-network-ssh = handleTest ./initrd-network-ssh { };
   initrd-secrets = handleTest ./initrd-secrets.nix { };
diff --git a/nixos/tests/initrd-luks-empty-passphrase.nix b/nixos/tests/initrd-luks-empty-passphrase.nix
index 3a906685f0ca..56a92a827ff4 100644
--- a/nixos/tests/initrd-luks-empty-passphrase.nix
+++ b/nixos/tests/initrd-luks-empty-passphrase.nix
@@ -14,8 +14,6 @@ in
 {
   name = "initrd-luks-empty-passphrase";
 
-  _module.args.systemdStage1 = lib.mkDefault false;
-
   nodes.machine =
     { pkgs, ... }:
     {
@@ -31,9 +29,9 @@ in
       };
 
       boot.loader.systemd-boot.enable = true;
-      boot.initrd.systemd = lib.mkIf systemdStage1 {
-        enable = true;
-        emergencyAccess = true;
+      boot.initrd.systemd = {
+        enable = systemdStage1;
+        emergencyAccess = lib.mkIf systemdStage1 true;
       };
       environment.systemPackages = with pkgs; [ cryptsetup ];
 
