From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minimal-bootstrap: don't keep build compiler by unnecessary RPATH for static-only case
Date: Sun, 20 Sep 2026 14:22:20 +0000
Message-ID: <565248.patch.5bdfec15edd7@nixpkgs.nixlore.dev>
In-Reply-To: <565248@nixpkgs.nixlore.dev>
References: <565248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565248/commits/5bdfec15edd71ba837cf1fa0b0abe86d3b7b415b
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/minimal-bootstrap/gcc/wrappercxx.sh            | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gcc/wrappercxx.sh b/pkgs/os-specific/linux/minimal-bootstrap/gcc/wrappercxx.sh
index 9007d4aa1604..43a1d6ab3574 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/gcc/wrappercxx.sh
+++ b/pkgs/os-specific/linux/minimal-bootstrap/gcc/wrappercxx.sh
@@ -36,6 +36,12 @@ for param in "$@"; do
   prev="$param"
 done
 
+# Don't keep build compiler by unnecessary RPATH for static-only case.
+libstdcxxRpath=""
+if [ -e @libstdcxx@/libstdc++.so ]; then
+  libstdcxxRpath="-Wl,-rpath,@libstdcxx@"
+fi
+
 # Order of -B is very particular. musl detection in gnulib requires that
 # libc/.. comes before libgcc, otherwise libc is assumed to be glibc.
 # Also, libstdcxxinc uses #include_next directives that depend on
@@ -43,7 +49,8 @@ done
 exec -a "@origname@" @gcc@ -Wl,-dynamic-linker=@dynlinker@ \
   @extraflags@ \
   $extraRpath \
-  -Wl,-rpath,@libc@,-rpath,@libstdcxx@ \
+  -Wl,-rpath,@libc@ \
+  $libstdcxxRpath \
   -I @libstdcxxarchinc@ \
   -I @libstdcxxinc@ \
   -B@libc@/.. \
