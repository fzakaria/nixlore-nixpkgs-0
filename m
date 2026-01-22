From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildMozillaMach: enable PGO on darwin
Date: Thu, 22 Jan 2026 00:19:40 +0000
Message-ID: <482484.patch.964a545ed48d@nixpkgs.nixlore.dev>
In-Reply-To: <482484@nixpkgs.nixlore.dev>
References: <482484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482484/commits/964a545ed48db7e8c0bf63202f070716325d3f6c
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../build-mozilla-mach/default.nix            | 49 ++++++++++++-------
 1 file changed, 30 insertions(+), 19 deletions(-)

diff --git a/pkgs/build-support/build-mozilla-mach/default.nix b/pkgs/build-support/build-mozilla-mach/default.nix
index 5117b979f686..55a353521ae1 100644
--- a/pkgs/build-support/build-mozilla-mach/default.nix
+++ b/pkgs/build-support/build-mozilla-mach/default.nix
@@ -136,7 +136,10 @@ in
   ),
   overrideCC,
   buildPackages,
-  pgoSupport ? (stdenv.hostPlatform.isLinux && stdenv.hostPlatform == stdenv.buildPlatform),
+  pgoSupport ? (
+    (stdenv.hostPlatform.isLinux || stdenv.hostPlatform.isDarwin)
+    && stdenv.hostPlatform == stdenv.buildPlatform
+  ),
   xvfb-run,
   elfhackSupport ?
     isElfhackPlatform stdenv && !(stdenv.hostPlatform.isMusl && stdenv.hostPlatform.isAarch64),
@@ -385,7 +388,7 @@ buildStdenv.mkDerivation {
     dump_syms
     patchelf
   ]
-  ++ lib.optionals pgoSupport [ xvfb-run ]
+  ++ lib.optionals (pgoSupport && stdenv.hostPlatform.isLinux) [ xvfb-run ]
   ++ extraNativeBuildInputs;
 
   setOutputFlags = false; # `./mach configure` doesn't understand `--*dir=` flags.
@@ -597,29 +600,37 @@ buildStdenv.mkDerivation {
   ++ lib.optional jemallocSupport jemalloc
   ++ extraBuildInputs;
 
-  profilingPhase = lib.optionalString pgoSupport ''
-    # Avoid compressing the instrumented build with high levels of compression
-    export MOZ_PKG_FORMAT=tar
-
-    # Package up Firefox for profiling
-    ./mach package
+  profilingPhase =
+    lib.optionalString pgoSupport ''
+      # Avoid compressing the instrumented build with high levels of compression
+      export MOZ_PKG_FORMAT=tar
 
-    # Run profiling
-    (
-      export HOME=$TMPDIR
-      export LLVM_PROFDATA=llvm-profdata
-      export JARLOG_FILE="$TMPDIR/jarlog"
+      # Package up Firefox for profiling
+      ./mach package
 
+      # Run profiling
+      (
+        export HOME=$TMPDIR
+        export LLVM_PROFDATA=llvm-profdata
+        export JARLOG_FILE="$TMPDIR/jarlog"
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      export MOZ_HEADLESS=1
+      ./mach python ./build/pgo/profileserver.py
+    ''
+    + lib.optionalString (stdenv.hostPlatform.isLinux) ''
       xvfb-run -w 10 -s "-screen 0 1920x1080x24" \
         ./mach python ./build/pgo/profileserver.py
-    )
+    ''
+    + ''
+      )
 
-    # Copy profiling data to a place we can easily reference
-    cp ./merged.profdata $TMPDIR/merged.profdata
+      # Copy profiling data to a place we can easily reference
+      cp ./merged.profdata $TMPDIR/merged.profdata
 
-    # Clean build dir
-    ./mach clobber
-  '';
+      # Clean build dir
+      ./mach clobber
+    '';
 
   preBuild = ''
     cd objdir
