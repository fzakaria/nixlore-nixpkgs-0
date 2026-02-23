From: "cyclopentane" <cyclopentane@aidoskyneen.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/initrd: extend initrd secrets test
Date: Mon, 23 Feb 2026 21:11:40 +0000
Message-ID: <493445.patch.db9453c9d8e7@nixpkgs.nixlore.dev>
In-Reply-To: <493445@nixpkgs.nixlore.dev>
References: <493445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493445/commits/db9453c9d8e7ac77e5568758034fe6498d105294
X-GitHub-Login: cyclic-pentane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/initrd-secrets.nix | 24 +++++++++++++++++++-----
 1 file changed, 19 insertions(+), 5 deletions(-)

diff --git a/nixos/tests/initrd-secrets.nix b/nixos/tests/initrd-secrets.nix
index ccd036786ab3..3e9fb98b12d2 100644
--- a/nixos/tests/initrd-secrets.nix
+++ b/nixos/tests/initrd-secrets.nix
@@ -22,13 +22,25 @@ let
         {
           virtualisation.useBootLoader = true;
           boot.initrd.secretPaths = {
-            "/test".source = secretInStore;
+            "/test" = {
+              source = secretInStore;
+              intermediateSecretsDir = false;
+            };
 
             # This should *not* need to be copied in postMountCommands
-            "/run/keys/test".source = secretInStore;
+            "/run/keys/test1".source = secretInStore;
+
+            "/run/keys/test2".generateSecretCommand = pkgs.writeShellScript "copy-secret" ''
+              cp ${secretInStore} "$out"
+            '';
           };
+          boot.initrd.extraSecretsHook = ''
+            mkdir -p etc/secrets
+            cp ${secretInStore} etc/secrets/test2
+          '';
           boot.initrd.postMountCommands = ''
-            cp /test /mnt-root/secret-from-initramfs
+            cp /test /mnt-root/secret-from-initramfs-1
+            cp /etc/secrets/test2 /mnt-root/secret-from-initramfs-2
           '';
           boot.initrd.compressor = compressor;
           # zstd compression is only supported from 5.9 onwards. Remove when 5.10 becomes default.
@@ -39,8 +51,10 @@ let
         start_all()
         machine.wait_for_unit("multi-user.target")
         machine.succeed(
-            "cmp ${secretInStore} /secret-from-initramfs",
-            "cmp ${secretInStore} /run/keys/test",
+            "cmp ${secretInStore} /secret-from-initramfs-1",
+            "cmp ${secretInStore} /secret-from-initramfs-2",
+            "cmp ${secretInStore} /run/keys/test1",
+            "cmp ${secretInStore} /run/keys/test2",
         )
       '';
     };
