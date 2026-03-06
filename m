From: "TheWolfStreet" <wolfthestreet@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libvirt: fix virt-secret-init-encryption shell path
Date: Fri, 06 Mar 2026 15:18:36 +0000
Message-ID: <497248.patch.98dfee3408f1@nixpkgs.nixlore.dev>
In-Reply-To: <497248@nixpkgs.nixlore.dev>
References: <497248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497248/commits/98dfee3408f184a91195adda87d271b11aa30db1
X-GitHub-Login: TheWolfStreet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libvirt/package.nix | 35 ++++++++++++++++-------------
 1 file changed, 19 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/li/libvirt/package.nix b/pkgs/by-name/li/libvirt/package.nix
index e096428d5d19..2c475c5f0fb1 100644
--- a/pkgs/by-name/li/libvirt/package.nix
+++ b/pkgs/by-name/li/libvirt/package.nix
@@ -82,6 +82,19 @@
 
 let
   inherit (stdenv.hostPlatform) isDarwin isLinux isx86_64;
+  virtSecretInitEncryptionSh =
+    if isLinux then
+      writeShellApplication {
+        name = "virt-secret-init-encryption-sh";
+        runtimeInputs = [
+          coreutils
+          systemd
+        ];
+        text = ''exec ${runtimeShell} "$@"'';
+      }
+    else
+      null;
+
   binPath = lib.makeBinPath (
     [
       dnsmasq
@@ -183,22 +196,10 @@ stdenv.mkDerivation rec {
     substituteInPlace src/libxl/libxl_capabilities.h \
      --replace-fail /usr/lib/xen ${xen}/libexec/xen
   ''
-  + lib.optionalString isLinux (
-    let
-      script = writeShellApplication {
-        name = "virt-secret-init-encryption-sh";
-        runtimeInputs = [
-          coreutils
-          systemd
-        ];
-        text = ''exec ${runtimeShell} "$@"'';
-      };
-    in
-    ''
-      substituteInPlace src/secret/virt-secret-init-encryption.service.in \
-        --replace-fail /usr/bin/sh ${lib.getExe script}
-    ''
-  );
+  + lib.optionalString isLinux ''
+    substituteInPlace src/secret/virt-secret-init-encryption.service.in \
+      --replace-fail /usr/bin/sh ${lib.getExe virtSecretInitEncryptionSh}
+  '';
 
   strictDeps = true;
 
@@ -403,6 +404,8 @@ stdenv.mkDerivation rec {
     for f in $out/lib/systemd/system/*.service ; do
       substituteInPlace $f --replace /bin/kill ${coreutils}/bin/kill
     done
+    substituteInPlace $out/lib/systemd/system/virt-secret-init-encryption.service \
+      --replace-fail /usr/bin/sh ${lib.getExe virtSecretInitEncryptionSh}
     rm $out/lib/systemd/system/{virtlockd,virtlogd}.*
     wrapProgram $out/sbin/libvirtd \
       --prefix PATH : /run/libvirt/nix-emulators:${binPath}
