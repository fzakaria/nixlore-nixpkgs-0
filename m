From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] musl: move libc.a and friends to the dev output
Date: Fri, 23 Oct 2026 05:04:24 +0000
Message-ID: <577666.patch.44787edc9693@nixpkgs.nixlore.dev>
In-Reply-To: <577666@nixpkgs.nixlore.dev>
References: <577666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577666/commits/44787edc96930038081bbf31881589d995856678
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The archive files used for static linking are only needed at build
time, thus do not belong in the runtime closure.
---
 pkgs/by-name/mu/musl/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mu/musl/package.nix b/pkgs/by-name/mu/musl/package.nix
index d58e1892367c..e2f7de5495d6 100644
--- a/pkgs/by-name/mu/musl/package.nix
+++ b/pkgs/by-name/mu/musl/package.nix
@@ -143,7 +143,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     ${lib.optionalString (
       stdenv.targetPlatform.libc == "musl" && stdenv.targetPlatform.isx86_32
-    ) "install -D libssp_nonshared.a $out/lib/libssp_nonshared.a"}
+    ) "install -D libssp_nonshared.a $dev/lib/libssp_nonshared.a"}
 
     # Create 'ldd' symlink, builtin
     ln -s $out/lib/libc.so $bin/bin/ldd
@@ -155,6 +155,8 @@ stdenv.mkDerivation (finalAttrs: {
     moveToOutput lib/musl-gcc.specs $dev
     substituteInPlace $dev/bin/musl-gcc \
       --replace $out/lib/musl-gcc.specs $dev/lib/musl-gcc.specs
+    substituteInPlace $dev/lib/musl-gcc.specs \
+      --replace-fail "-L$out/lib" "-L$out/lib -L$dev/lib"
 
     # provide 'iconv' utility, using just-built headers, libc/ldso
     $CC ${iconv_c} -o $bin/bin/iconv \
@@ -163,6 +165,9 @@ stdenv.mkDerivation (finalAttrs: {
       -lc \
       -B $out/lib \
       -Wl,-dynamic-linker=$(ls $out/lib/ld-*)
+
+    # Static archives are only needed at build time
+    moveToOutput "lib/*.a" "$dev"
   ''
   + lib.optionalString (arch != null) ''
     # Create 'libc.musl-$arch' symlink
@@ -183,6 +188,9 @@ stdenv.mkDerivation (finalAttrs: {
     # pkgs/development/compilers/gcc/ng/common/libgcc/default.nix for further
     # details.
     threadModel = "posix";
+
+    # For the bintools wrapper
+    staticLibsInDev = true;
   };
 
   strictDeps = true;
