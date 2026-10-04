From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] spidermonkey: fix riscv64-linux build
Date: Sun, 04 Oct 2026 22:51:41 +0000
Message-ID: <570309.patch.c3128b9565bc@nixpkgs.nixlore.dev>
In-Reply-To: <570309@nixpkgs.nixlore.dev>
References: <570309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570309/commits/c3128b9565bc5d2b9c06ec0eb58b487e07c1e9cc
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/spidermonkey/common.nix      | 36 +++++++++++--------
 1 file changed, 22 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/interpreters/spidermonkey/common.nix b/pkgs/development/interpreters/spidermonkey/common.nix
index ce40596eb668..97b72974fa37 100644
--- a/pkgs/development/interpreters/spidermonkey/common.nix
+++ b/pkgs/development/interpreters/spidermonkey/common.nix
@@ -139,20 +139,28 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
-  preConfigure = ''
-    export MOZBUILD_STATE_PATH=$TMPDIR/mozbuild
-    export LIBXUL_DIST=$out
-    export PYTHON="${buildPackages.python3.interpreter}"
-    export M4=m4
-    export AWK=awk
-    export AS=$CC
-    export AC_MACRODIR=$PWD/build/autoconf/
-    patchShebangs build/cargo-linker
-    # We can't build in js/src/, so create a build dir
-    mkdir obj
-    cd obj/
-    configureScript=../js/src/configure
-  '';
+  preConfigure =
+    lib.optionalString stdenv.hostPlatform.isRiscV64 ''
+      # match the vendor too, so rustc picks riscv64gc over riscv64-oe-linux-gnu
+      substituteInPlace build/moz.configure/rust.configure \
+        --replace-fail \
+          'and c.target.raw_cpu == host_or_target.raw_cpu' \
+          'and c.target.raw_cpu == host_or_target.raw_cpu and c.target.vendor == host_or_target.vendor'
+    ''
+    + ''
+      export MOZBUILD_STATE_PATH=$TMPDIR/mozbuild
+      export LIBXUL_DIST=$out
+      export PYTHON="${buildPackages.python3.interpreter}"
+      export M4=m4
+      export AWK=awk
+      export AS=$CC
+      export AC_MACRODIR=$PWD/build/autoconf/
+      patchShebangs build/cargo-linker
+      # We can't build in js/src/, so create a build dir
+      mkdir obj
+      cd obj/
+      configureScript=../js/src/configure
+    '';
 
   env = lib.optionalAttrs (lib.versionAtLeast version "140") {
     # '-Wformat-security' ignored without '-Wformat'
