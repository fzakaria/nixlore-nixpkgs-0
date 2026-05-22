From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/17] minimal-bootstrap: make xz-static actually static
Date: Fri, 22 May 2026 02:57:03 +0000
Message-ID: <522894.patch.9f3e988fbf68@nixpkgs.nixlore.dev>
In-Reply-To: <522894@nixpkgs.nixlore.dev>
References: <522894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522894/commits/9f3e988fbf681238c067972db498dd5f2581f075
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Force the xz build through a static libtool link, disallow the musl runtime reference, and remove unused installed libraries, headers, docs, and auxiliary decoder tools.

Size impact against upstream/staging:

- xz-static closure: 26.517 MiB -> 0.277 MiB (-26.239 MiB)

Assisted-by: codex with gpt-5.5-high
---
 .../linux/minimal-bootstrap/xz/static.nix         | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/xz/static.nix b/pkgs/os-specific/linux/minimal-bootstrap/xz/static.nix
index d7eec96dff2a..c663c4cf04f8 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/xz/static.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/xz/static.nix
@@ -39,10 +39,12 @@ bash.runCommand "${pname}-${version}"
       gzip
     ];
 
+    disallowedReferences = [ musl ];
+
     passthru.tests.get-version =
       result:
       bash.runCommand "${pname}-get-version-${version}" { } ''
-        ${lib.getExe result} --version
+        ${result}/bin/xz --version
         mkdir $out
       '';
 
@@ -65,8 +67,8 @@ bash.runCommand "${pname}-${version}"
 
     # Configure
     export CC=musl-gcc
-    export CFLAGS=-static
-    export CXXFLAGS=-static
+    export CFLAGS="-g0 -O2 -DNDEBUG"
+    export CXXFLAGS="$CFLAGS"
     export LDFLAGS=-static
     bash ./configure \
       --prefix=$out \
@@ -78,11 +80,16 @@ bash.runCommand "${pname}-${version}"
       --disable-nls \
       --disable-shared \
       --disable-scripts \
+      --disable-doc \
+      --disable-xzdec \
+      --disable-lzmadec \
+      --disable-lzmainfo \
       --disable-assembler
 
     # Build
-    make -j $NIX_BUILD_CORES
+    make -j $NIX_BUILD_CORES LDFLAGS=-all-static
 
     # Install
     make -j $NIX_BUILD_CORES install-strip
+    rm -rf $out/include $out/lib $out/share
   ''
