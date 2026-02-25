From: "Aleksi Hannula" <ahannula4+nixgit@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/18] minimal-bootstrap.musl{,-static}: Add libssp_nonshared.a
Date: Wed, 25 Feb 2026 18:18:57 +0000
Message-ID: <494106.patch.594f5583a6df@nixpkgs.nixlore.dev>
In-Reply-To: <494106@nixpkgs.nixlore.dev>
References: <494106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494106/commits/594f5583a6df0261ec4044a74425ae082e0869e4
X-GitHub-Login: Gskartwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit in part unblocks support for the i686-unknown-linux-musl
target. On that architecture, GCC assumes the libc provides the
__stack_chk_fail_local symbol. musl 1.2.6 doesn't, so we patch it
similarly to how Alpine Linux does.
---
 .../linux/minimal-bootstrap/musl/default.nix           | 10 ++++++++++
 .../linux/minimal-bootstrap/musl/static.nix            |  9 +++++++++
 2 files changed, 19 insertions(+)

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/musl/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/musl/default.nix
index 1a715a0158fa..97a9ea7e1889 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/musl/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/musl/default.nix
@@ -78,6 +78,12 @@ bash.runCommand "${pname}-${version}"
     sed -i 's|execl("/bin/sh", "sh", "-c",|execlp("sh", "-c",|'\
       src/misc/wordexp.c
 
+    # See: https://gitlab.alpinelinux.org/alpine/aports/-/blob/cd7cc21cfae56585beb41ed96844d44b60020c13/main/musl/APKBUILD
+    cat <<EOF > __stack_chk_fail_local.c
+      extern void __stack_chk_fail(void);
+      void __attribute__((visibility ("hidden"))) __stack_chk_fail_local(void) { __stack_chk_fail(); }
+    EOF
+
     # Configure
     bash ./configure \
       --prefix=$out \
@@ -88,6 +94,8 @@ bash.runCommand "${pname}-${version}"
 
     # Build
     make -j $NIX_BUILD_CORES
+    gcc -c __stack_chk_fail_local.c -o __stack_chk_fail_local.o
+    ar r libssp_nonshared.a __stack_chk_fail_local.o
 
     # Install
     make -j $NIX_BUILD_CORES install
@@ -97,4 +105,6 @@ bash.runCommand "${pname}-${version}"
     mkdir -p $bin
     mv $out/bin $bin/bin
     ln -s $out/lib/libc.so $bin/bin/ldd
+
+    cp libssp_nonshared.a $out/lib/
   ''
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/musl/static.nix b/pkgs/os-specific/linux/minimal-bootstrap/musl/static.nix
index 27bfc63aa75f..fa6c9b9fc463 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/musl/static.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/musl/static.nix
@@ -81,6 +81,12 @@ bash.runCommand "${pname}-${version}"
     sed -i 's|execl("/bin/sh", "sh", "-c",|execlp("sh", "-c",|'\
       src/misc/wordexp.c
 
+    # See: https://gitlab.alpinelinux.org/alpine/aports/-/blob/cd7cc21cfae56585beb41ed96844d44b60020c13/main/musl/APKBUILD
+    cat <<EOF > __stack_chk_fail_local.c
+      extern void __stack_chk_fail(void);
+      void __attribute__((visibility ("hidden"))) __stack_chk_fail_local(void) { __stack_chk_fail(); }
+    EOF
+
     # Configure
     export CC="${binutilsTargetPrefix}gcc -B${libgcc}/lib/gcc/${hostPlatform.config}/${libgcc.version} -Wl,-rpath,${libgcc}/lib/gcc/${hostPlatform.config}/${libgcc.version}"
     bash ./configure \
@@ -91,12 +97,15 @@ bash.runCommand "${pname}-${version}"
 
     # Build
     make -j $NIX_BUILD_CORES
+    $CC -c __stack_chk_fail_local.c -o __stack_chk_fail_local.o
+    ${binutilsTargetPrefix}ar r libssp_nonshared.a __stack_chk_fail_local.o
 
     # Install
     make -j $NIX_BUILD_CORES install
     mkdir -p $out/bin
     ln -s ../lib/libc.so $out/bin/ldd
     ln -s $(ls -d ${linux-headers}/include/* | grep -v scsi\$) $out/include/
+    cp libssp_nonshared.a $out/lib/
 
     # Strip
     # Ignore failures, because strip may fail on non-elf files.
