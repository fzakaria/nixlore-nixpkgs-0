From: "aln730" <arnavgawas707@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/4]_bpftune:_0-unstable-2025-03-20_=E2=86=92_0.4-2?=
Date: Thu, 25 Dec 2025 01:45:53 +0000
Message-ID: <473980.patch.7de2653f0efc@nixpkgs.nixlore.dev>
In-Reply-To: <473980@nixpkgs.nixlore.dev>
References: <473980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473980/commits/7de2653f0efc12eda9381cb5b1239531c05c2825
X-GitHub-Login: aln730
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bp/bpftune/package.nix | 21 ++++++++++++++-------
 1 file changed, 14 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/bp/bpftune/package.nix b/pkgs/by-name/bp/bpftune/package.nix
index 3a7a0ce77b6f..8bbaa4cf6b12 100644
--- a/pkgs/by-name/bp/bpftune/package.nix
+++ b/pkgs/by-name/bp/bpftune/package.nix
@@ -14,26 +14,33 @@
 
 stdenv.mkDerivation rec {
   pname = "bpftune";
-  version = "0-unstable-2025-03-20";
+  version = "0.4-2";
 
   src = fetchFromGitHub {
     owner = "oracle";
     repo = "bpftune";
-    rev = "8c6a3ffc09265bd44ed89b75c400ef97959d1aff";
-    hash = "sha256-TQ8WaGvMcvyeZC4B9gSjJ2k5NOxpTaV4n7Qi36aA78Q=";
+    rev = "0.4-2";
+    hash = "sha256-clfR2nZKB9ztfUEw+znr9/Rdefv4K+mTeRCSBLIBmVY=";
   };
 
+# Only run this patch if /lib/modules exists
+# because older versions hardcoded that path
+# but in 0.4-2 the code no longer uses it
   postPatch = ''
-    # otherwise shrink rpath would drop $out/lib from rpath
     substituteInPlace src/Makefile \
-      --replace-fail /sbin    /bin \
+      --replace-fail /sbin /bin \
       --replace-fail ldconfig true
     substituteInPlace src/bpftune.service \
       --replace-fail /usr/sbin/bpftune "$out/bin/bpftune"
-    substituteInPlace src/libbpftune.c \
-      --replace-fail /lib/modules /run/booted-system/kernel-modules/lib/modules
+
+    if grep -q "/lib/modules" src/libbpftune.c; then
+      substituteInPlace src/libbpftune.c \
+        --replace-fail /lib/modules /run/booted-system/kernel-modules/lib/modules
+    fi
   '';
 
+
+
   nativeBuildInputs = [
     clang
     bpftools
