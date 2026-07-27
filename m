From: "Varun Biniwale" <vbiniwale@qumulo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] perf: read zstd-compressed debug sections
Date: Mon, 27 Jul 2026 21:24:50 +0000
Message-ID: <546439.patch.145092238bd5@nixpkgs.nixlore.dev>
In-Reply-To: <546439@nixpkgs.nixlore.dev>
References: <546439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546439/commits/145092238bd5697a44b78c85dba0a5e810101f12
X-GitHub-Login: varun-qumulo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

perf resolves source lines and inline frames by spawning the addr2line
found on its wrapper PATH, and annotates with objdump from the same
place. Both come from binutils-unwrapped, which is built without zstd
support, so profiling a binary with zstd-compressed debug sections
fails:

    addr2line configuration failed

Wrap perf with a zstd-enabled binutils instead.

Assisted-by: Claude Code (Claude Fable 5)
---
 pkgs/by-name/pe/perf/package.nix | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pe/perf/package.nix b/pkgs/by-name/pe/perf/package.nix
index 2bd4953a7231..ab50aa513fc6 100644
--- a/pkgs/by-name/pe/perf/package.nix
+++ b/pkgs/by-name/pe/perf/package.nix
@@ -36,8 +36,15 @@
   libcap,
   withPython ? true,
   buildPackages,
+  runCommandCC,
 }:
 let
+  binutilsWithZstd = binutils-unwrapped.override {
+    zstdSupport = true;
+    # the bootstrap-built binutils cannot resolve new inputs itself
+    inherit pkg-config zstd;
+  };
+
   d3-flame-graph-templates = stdenv.mkDerivation rec {
     pname = "d3-flame-graph-templates";
     version = "4.1.3";
@@ -162,13 +169,22 @@ stdenv.mkDerivation {
       --prefix PATH : ${
         lib.makeBinPath (
           [
-            binutils-unwrapped
+            binutilsWithZstd
           ]
           ++ lib.optional withPython python3
         )
       }
   '';
 
+  passthru.tests.zstd-debug-sections = runCommandCC "perf-zstd-debug-sections" { } ''
+    echo 'int main(void) { return 0; }' > test.c
+    $CC -g -o test test.c
+    ${binutilsWithZstd}/bin/objcopy --compress-debug-sections=zstd test
+    main_addr=$(${binutilsWithZstd}/bin/nm test | awk '$3 == "main" { print $1 }')
+    ${binutilsWithZstd}/bin/addr2line -e test "$main_addr" | grep -q test.c
+    touch $out
+  '';
+
   meta = {
     homepage = "https://perf.wiki.kernel.org/";
     description = "Linux tools to profile with performance counters";
