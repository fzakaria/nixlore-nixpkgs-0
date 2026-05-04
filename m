From: "Ryan Brewster" <rpb@anthropic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perf: add withPython option
Date: Mon, 04 May 2026 14:54:04 +0000
Message-ID: <516536.patch.a7ac06d6c61c@nixpkgs.nixlore.dev>
In-Reply-To: <516536@nixpkgs.nixlore.dev>
References: <516536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516536/commits/a7ac06d6c61cf093e700a8931243b7e2bb46cc27
X-GitHub-Login: rpb-ant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allows building perf without the embedded Python scripting engine,
matching the existing withGtk/withZstd/withLibcap toggles. python3
remains in nativeBuildInputs unconditionally since pmu-events/jevents.py
needs it at build time. With withPython = false, NO_LIBPYTHON=1 is
passed, python3/setuptools drop from buildInputs, and the wrapper PATH
omits python3 (binutils-unwrapped stays for `perf annotate`).

Useful for minimal containers that only need record/script/data: closure
shrinks from ~280 MB to ~159 MB.
---
 pkgs/by-name/pe/perf/package.nix | 22 ++++++++++++++--------
 1 file changed, 14 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/pe/perf/package.nix b/pkgs/by-name/pe/perf/package.nix
index 9f7e7bfeef2e..2bd4953a7231 100644
--- a/pkgs/by-name/pe/perf/package.nix
+++ b/pkgs/by-name/pe/perf/package.nix
@@ -34,6 +34,7 @@
   zstd,
   withLibcap ? true,
   libcap,
+  withPython ? true,
   buildPackages,
 }:
 let
@@ -88,7 +89,8 @@ stdenv.mkDerivation {
   ]
   ++ lib.optional (!withGtk) "NO_GTK2=1"
   ++ lib.optional (!withZstd) "NO_LIBZSTD=1"
-  ++ lib.optional (!withLibcap) "NO_LIBCAP=1";
+  ++ lib.optional (!withLibcap) "NO_LIBCAP=1"
+  ++ lib.optional (!withPython) "NO_LIBPYTHON=1";
 
   hardeningDisable = [ "format" ];
 
@@ -117,16 +119,18 @@ stdenv.mkDerivation {
     zlib
     openssl
     numactl
-    python3
     babeltrace
     libopcodes
     libpfm
-    python3.pkgs.setuptools
   ]
   ++ lib.optional (lib.meta.availableOn stdenv.hostPlatform systemtap-unwrapped) systemtap-unwrapped
   ++ lib.optional withGtk gtk2
   ++ lib.optional withZstd zstd
-  ++ lib.optional withLibcap libcap;
+  ++ lib.optional withLibcap libcap
+  ++ lib.optionals withPython [
+    python3
+    python3.pkgs.setuptools
+  ];
 
   env.NIX_CFLAGS_COMPILE = toString [
     "-Wno-error=cpp"
@@ -156,10 +160,12 @@ stdenv.mkDerivation {
     # Add python.interpreter to PATH for now.
     wrapProgram $out/bin/perf \
       --prefix PATH : ${
-        lib.makeBinPath [
-          binutils-unwrapped
-          python3
-        ]
+        lib.makeBinPath (
+          [
+            binutils-unwrapped
+          ]
+          ++ lib.optional withPython python3
+        )
       }
   '';
 
