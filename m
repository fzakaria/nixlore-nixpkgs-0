From: "Shogo Takata" <peshogo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bcache-tools: 1.0.8 -> 1.1
Date: Wed, 10 Sep 2025 18:01:52 +0000
Message-ID: <441847.patch.f0244a0dd363@nixpkgs.nixlore.dev>
In-Reply-To: <441847@nixpkgs.nixlore.dev>
References: <441847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441847/commits/f0244a0dd363002340431f8169d4fda6cd910075
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates bcache-tools.
Changes:
- Use source from kernel.org. It is the source mentioned in the kernel
docs and used by the AUR.
- Remove "fix-static.patch". The issue does not exist on the newer
codebase.
- Remove "bcache-udev-modern.patch". There were only 2 lines that needed
to be modified which could be achieved with sed in prePatch.
- Added myself as a maintainer
---
 .../bc/bcache-tools/bcache-udev-modern.patch  | 42 ---------------
 pkgs/by-name/bc/bcache-tools/fix-static.patch | 22 --------
 pkgs/by-name/bc/bcache-tools/package.nix      | 52 +++++++++----------
 3 files changed, 26 insertions(+), 90 deletions(-)
 delete mode 100644 pkgs/by-name/bc/bcache-tools/bcache-udev-modern.patch
 delete mode 100644 pkgs/by-name/bc/bcache-tools/fix-static.patch

diff --git a/pkgs/by-name/bc/bcache-tools/bcache-udev-modern.patch b/pkgs/by-name/bc/bcache-tools/bcache-udev-modern.patch
deleted file mode 100644
index 1791f8a22bd1..000000000000
--- a/pkgs/by-name/bc/bcache-tools/bcache-udev-modern.patch
+++ /dev/null
@@ -1,42 +0,0 @@
-This patch does two things:
-1) Drops probe-bcache, so now util-linux detecting functionality is used.
-2) Drops bcache-register, moving registering device functionality into rule
-   using 'sh'.
-This reduces things that need to be present in initrd, replacing them with
-already existing functionality and reducing overall initrd size.
-
-diff --git a/69-bcache.rules b/69-bcache.rules
-index 9cc7f0d..6a52893 100644
---- a/69-bcache.rules
-+++ b/69-bcache.rules
-@@ -10,16 +10,11 @@ KERNEL=="fd*|sr*", GOTO="bcache_end"
- # It recognised bcache (util-linux 2.24+)
- ENV{ID_FS_TYPE}=="bcache", GOTO="bcache_backing_found"
- # It recognised something else; bail
--ENV{ID_FS_TYPE}=="?*", GOTO="bcache_backing_end"
--
--# Backing devices: scan, symlink, register
--IMPORT{program}="probe-bcache -o udev $tempnode"
--ENV{ID_FS_TYPE}!="bcache", GOTO="bcache_backing_end"
--ENV{ID_FS_UUID_ENC}=="?*", SYMLINK+="disk/by-uuid/$env{ID_FS_UUID_ENC}"
-+GOTO="bcache_backing_end"
- 
- LABEL="bcache_backing_found"
- RUN{builtin}+="kmod load bcache"
--RUN+="bcache-register $tempnode"
-+RUN+="@shell@ -c 'echo $tempnode > /sys/fs/bcache/register_quiet'"
- LABEL="bcache_backing_end"
- 
- # Cached devices: symlink
-diff --git a/Makefile b/Makefile
-index c824ae3..c5f7309 100644
---- a/Makefile
-+++ b/Makefile
-@@ -9,7 +9,6 @@ all: make-bcache probe-bcache bcache-super-show bcache-register
- 
- install: make-bcache probe-bcache bcache-super-show
- 	$(INSTALL) -m0755 make-bcache bcache-super-show	$(DESTDIR)${PREFIX}/sbin/
--	$(INSTALL) -m0755 probe-bcache bcache-register		$(DESTDIR)$(UDEVLIBDIR)/
- 	$(INSTALL) -m0644 69-bcache.rules	$(DESTDIR)$(UDEVLIBDIR)/rules.d/
- 	$(INSTALL) -m0644 -- *.8 $(DESTDIR)${PREFIX}/share/man/man8/
- 	$(INSTALL) -D -m0755 initramfs/hook	$(DESTDIR)/usr/share/initramfs-tools/hooks/bcache
diff --git a/pkgs/by-name/bc/bcache-tools/fix-static.patch b/pkgs/by-name/bc/bcache-tools/fix-static.patch
deleted file mode 100644
index e5dd2df5299d..000000000000
--- a/pkgs/by-name/bc/bcache-tools/fix-static.patch
+++ /dev/null
@@ -1,22 +0,0 @@
-diff --git a/bcache.c b/bcache.c
-index 8f37445..79806d8 100644
---- a/bcache.c
-+++ b/bcache.c
-@@ -26,7 +26,7 @@
-  * x^7 + x^4 + x + 1
- */
- 
--static const uint64_t crc_table[256] = {
-+const uint64_t crc_table[256] = {
- 	0x0000000000000000ULL, 0x42F0E1EBA9EA3693ULL, 0x85E1C3D753D46D26ULL,
- 	0xC711223CFA3E5BB5ULL, 0x493366450E42ECDFULL, 0x0BC387AEA7A8DA4CULL,
- 	0xCCD2A5925D9681F9ULL, 0x8E224479F47CB76AULL, 0x9266CC8A1C85D9BEULL,
-@@ -115,7 +115,7 @@ static const uint64_t crc_table[256] = {
- 	0x9AFCE626CE85B507ULL
- };
- 
--inline uint64_t crc64(const void *_data, size_t len)
-+uint64_t crc64(const void *_data, size_t len)
- {
- 	uint64_t crc = 0xFFFFFFFFFFFFFFFFULL;
- 	const unsigned char *data = _data;
diff --git a/pkgs/by-name/bc/bcache-tools/package.nix b/pkgs/by-name/bc/bcache-tools/package.nix
index 5006b80e97c3..0e2e857f60ce 100644
--- a/pkgs/by-name/bc/bcache-tools/package.nix
+++ b/pkgs/by-name/bc/bcache-tools/package.nix
@@ -1,23 +1,21 @@
 {
   lib,
   stdenv,
-  fetchFromGitHub,
+  fetchgit,
   pkg-config,
   util-linux,
   bash,
-  replaceVars,
   udevCheckHook,
 }:
 
 stdenv.mkDerivation rec {
   pname = "bcache-tools";
-  version = "1.0.8";
+  version = "1.1";
 
-  src = fetchFromGitHub {
-    owner = "g2p";
-    repo = "bcache-tools";
-    rev = "v${version}";
-    hash = "sha256-6gy0ymecMgEHXbwp/nXHlrUEeDFnmFXWZZPlzP292g4=";
+  src = fetchgit {
+    url = "https://git.kernel.org/pub/scm/linux/kernel/git/colyli/bcache-tools.git";
+    rev = "bcache-tools-${version}";
+    hash = "sha256-8BiHC8qxk4otFPyKnvGNk57JSZytEOy51AGertWo2O0=";
   };
 
   nativeBuildInputs = [
@@ -28,34 +26,32 @@ stdenv.mkDerivation rec {
 
   doInstallCheck = true;
 
-  # * Remove broken install rules (they ignore $PREFIX) for stuff we don't need
-  #   anyway (it's distro specific stuff).
-  # * Fixup absolute path to modprobe.
   prePatch = ''
+    # * Remove distro specific install rules which are not used in NixOS.
+    # * Remove binaries for udev which are not needed on modern systems.
     sed -e "/INSTALL.*initramfs\/hook/d" \
         -e "/INSTALL.*initcpio\/install/d" \
         -e "/INSTALL.*dracut\/module-setup.sh/d" \
-        -e "s/pkg-config/$PKG_CONFIG/" \
+        -e "/INSTALL.*probe-bcache/d" \
         -i Makefile
+    # * Remove probe-bcache which is handled by util-linux
+    sed -e "/probe-bcache/d" \
+        -i 69-bcache.rules
+    # * Replace bcache-register binary with a write to sysfs
+    substituteInPlace 69-bcache.rules \
+      --replace-fail "bcache-register \$tempnode" "${bash}/bin/sh -c 'echo \$tempnode > /sys/fs/bcache/register'"
   '';
 
-  patches = [
-    (replaceVars ./bcache-udev-modern.patch {
-      shell = "${bash}/bin/sh";
-    })
-    ./fix-static.patch
-  ];
-
   makeFlags = [
-    "PREFIX=${placeholder "out"}"
-    "UDEVLIBDIR=${placeholder "out"}/lib/udev/"
+    "PREFIX="
+    "DESTDIR=$(out)"
   ];
 
   preInstall = ''
     mkdir -p "$out/sbin" "$out/lib/udev/rules.d" "$out/share/man/man8"
   '';
 
-  meta = with lib; {
+  meta = {
     description = "User-space tools required for bcache (Linux block layer cache)";
     longDescription = ''
       Bcache is a Linux kernel block layer cache. It allows one or more fast
@@ -67,9 +63,13 @@ stdenv.mkDerivation rec {
       User documentation is in Documentation/bcache.txt in the Linux kernel
       tree.
     '';
-    homepage = "https://bcache.evilpiepirate.org/";
-    license = licenses.gpl2Only;
-    platforms = platforms.linux;
-    maintainers = [ maintainers.bjornfor ];
+    homepage = "https://www.kernel.org/doc/html/latest/admin-guide/bcache.html";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [
+      bjornfor
+      pineapplehunter
+    ];
+    mainProgram = "bcache-tools";
+    platforms = lib.platforms.linux;
   };
 }
