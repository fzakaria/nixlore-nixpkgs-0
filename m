From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] honggfuzz: 2.6 -> 2.6-unstable-2026-04-13
Date: Fri, 08 May 2026 20:31:31 +0000
Message-ID: <518179.patch.43d0eaac89a0@nixpkgs.nixlore.dev>
In-Reply-To: <518179@nixpkgs.nixlore.dev>
References: <518179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518179/commits/43d0eaac89a0246a1760f12d0aaa2a7e604c8811
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`honggfuzz` stopped doing tagged releases. Let's use latest `master`
instead.

This update fixes the build fialure against latest `binutils` in `master`:
https://hydra.nixos.org/build/327016208

```
linux/bfd.c: In function 'arch_bfdDisasm':
linux/bfd.c:233:51: error: incompatible type for argument 1 of 'disassembler'
  233 |     disassembler_ftype disassemble = disassembler(bfdh);
      |                                                   ^~~~
      |                                                   |
      |                                                   bfd *
```
---
 pkgs/by-name/ho/honggfuzz/package.nix | 20 ++++++++------------
 1 file changed, 8 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/ho/honggfuzz/package.nix b/pkgs/by-name/ho/honggfuzz/package.nix
index c18b2b88f951..72f7330a77a6 100644
--- a/pkgs/by-name/ho/honggfuzz/package.nix
+++ b/pkgs/by-name/ho/honggfuzz/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch2,
   makeWrapper,
   clang,
   llvm,
@@ -10,27 +9,20 @@
   libopcodes,
   libunwind,
   libblocksruntime,
+  unstableGitUpdater,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "honggfuzz";
-  version = "2.6";
+  version = "2.6-unstable-2026-04-13";
 
   src = fetchFromGitHub {
     owner = "google";
     repo = "honggfuzz";
-    rev = finalAttrs.version;
-    sha256 = "sha256-/ra6g0qjjC8Lo8/n2XEbwnZ95yDHcGhYd5+TTvQ6FAc=";
+    rev = "48790f7b18f30ba4a95272ea290b720662ed56c9";
+    hash = "sha256-RHNOZF5ttqdh3daGGVRHkvL9g2aZFDGDmmW056ohI6w=";
   };
 
-  patches = [
-    # [PATCH] mangle: support gcc-15 with __attribute__((nonstring))
-    (fetchpatch2 {
-      url = "https://github.com/google/honggfuzz/commit/4cfa62f4fdb56e3027c1cb3aecf04812e786f0fd.patch?full_index=1";
-      hash = "sha256-79/GZfqTH1o/21P7At5ZPmvcCSYWAsVakSv5dNCT+XI=";
-    })
-  ];
-
   postPatch = ''
     substituteInPlace hfuzz_cc/hfuzz-cc.c \
       --replace '"clang' '"${clang}/bin/clang'
@@ -66,6 +58,10 @@ stdenv.mkDerivation (finalAttrs: {
     cp libhfnetdriver/libhfnetdriver.a $out/lib
   '';
 
+  passthru.updateScript = unstableGitUpdater {
+    tagFormat = "[0-9]*";
+  };
+
   meta = {
     description = "Security oriented, feedback-driven, evolutionary, easy-to-use fuzzer";
     longDescription = ''
