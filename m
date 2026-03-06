From: "Hadi Chokr" <hadichokr@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libvirt: patch hardcoded paths in virt-secret-init-encryption.service
Date: Fri, 06 Mar 2026 08:39:06 +0000
Message-ID: <497135.patch.40196ef9303c@nixpkgs.nixlore.dev>
In-Reply-To: <497135@nixpkgs.nixlore.dev>
References: <497135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497135/commits/40196ef9303cd6c7d4fde034401d9a1472ed9d4d
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libvirt/package.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/li/libvirt/package.nix b/pkgs/by-name/li/libvirt/package.nix
index e8544e5204b6..5da2c1690b75 100644
--- a/pkgs/by-name/li/libvirt/package.nix
+++ b/pkgs/by-name/li/libvirt/package.nix
@@ -151,18 +151,16 @@ stdenv.mkDerivation rec {
         --replace "find_program('$binary'" "find_program('${lib.getBin util-linux}/bin/$binary'"
     done
 
+    sed -i 's,define PARTED "parted",define PARTED "${parted}/bin/parted",' \
+      src/storage/storage_backend_disk.c \
+      src/storage/storage_util.c
   ''
   + ''
     substituteInPlace meson.build \
       --replace "'dbus-daemon'," "'${lib.getBin dbus}/bin/dbus-daemon',"
   ''
-  + lib.optionalString isLinux ''
-    sed -i 's,define PARTED "parted",define PARTED "${parted}/bin/parted",' \
-      src/storage/storage_backend_disk.c \
-      src/storage/storage_util.c
-  ''
   + lib.optionalString isDarwin ''
-    # Darwin doesn’t support -fsemantic-interposition, but the problem doesn’t seem to affect Mach-O.
+    # Darwin doesn't support -fsemantic-interposition, but the problem doesn't seem to affect Mach-O.
     # See https://gitlab.com/libvirt/libvirt/-/merge_requests/235
     sed -i "s/not supported_cc_flags.contains('-fsemantic-interposition')/false/" meson.build
     sed -i '/qemufirmwaretest/d' tests/meson.build
@@ -384,6 +382,10 @@ stdenv.mkDerivation rec {
     for f in $out/lib/systemd/system/*.service ; do
       substituteInPlace $f --replace /bin/kill ${coreutils}/bin/kill
     done
+    substituteInPlace $out/lib/systemd/system/virt-secret-init-encryption.service \
+      --replace '/usr/bin/sh' '${bash}/bin/sh' \
+      --replace 'dd ' '${coreutils}/bin/dd ' \
+      --replace 'systemd-creds' '${systemd}/bin/systemd-creds'
     rm $out/lib/systemd/system/{virtlockd,virtlogd}.*
     wrapProgram $out/sbin/libvirtd \
       --prefix PATH : /run/libvirt/nix-emulators:${binPath}
