From: "Rui Jiang" <me@ruijiang.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] syncthing: added option to specify device addresses
Date: Thu, 22 Oct 2026 03:51:11 +0000
Message-ID: <577178.patch.ada48f12f5e1@nixpkgs.nixlore.dev>
In-Reply-To: <577178@nixpkgs.nixlore.dev>
References: <577178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577178/commits/ada48f12f5e1f33bf4db83ea6e8c1f3201124aa9
X-GitHub-Login: ruiiiijiiiiang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/networking/syncthing.nix  | 18 ++++++++++++++++++
 nixos/tests/syncthing/init.nix                 |  6 ++++++
 2 files changed, 24 insertions(+)

diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
index 97893d2fccb5..c852b01f0477 100644
--- a/nixos/modules/services/networking/syncthing.nix
+++ b/nixos/modules/services/networking/syncthing.nix
@@ -519,6 +519,24 @@ in
                         '';
                       };
 
+                      addresses = lib.mkOption {
+                        type = lib.types.listOf lib.types.str;
+                        default = [ "dynamic" ];
+                        example = [
+                          "tcp://192.0.2.42:12345"
+                          "tcp://[2001:db8::23:42]:12345"
+                        ];
+                        description = ''
+                          Addresses to use when connecting to this device, such as
+                          `tcp://host:port`. Multiple addresses may be specified.
+                          The special value `dynamic` enables local and global
+                          discovery and may be combined with explicit addresses.
+                          To use only explicit addresses, omit `dynamic`.
+
+                          See <https://docs.syncthing.net/users/config.html#config-option-device.address>.
+                        '';
+                      };
+
                       autoAcceptFolders = lib.mkOption {
                         type = lib.types.bool;
                         default = false;
diff --git a/nixos/tests/syncthing/init.nix b/nixos/tests/syncthing/init.nix
index 81fb1fe8e5c7..ce854daf4e97 100644
--- a/nixos/tests/syncthing/init.nix
+++ b/nixos/tests/syncthing/init.nix
@@ -16,6 +16,10 @@ in
       enable = true;
       settings.devices.testDevice = {
         id = testId;
+        addresses = [
+          "tcp://192.0.2.42:12345"
+          "tcp://[2001:db8::23:42]:12345"
+        ];
       };
       settings.folders.testFolder = {
         path = "/tmp/test";
@@ -32,5 +36,7 @@ in
     assert "testFolder" in config
     assert "${testId}" in config
     assert "guiUser" in config
+    assert "tcp://192.0.2.42:12345" in config
+    assert "tcp://[2001:db8::23:42]:12345" in config
   '';
 }
