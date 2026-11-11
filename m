From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.parallel-n64: 0-unstable-2026-04-20 -> 0-unstable-2026-11-11
Date: Wed, 11 Nov 2026 22:30:38 +0000
Message-ID: <586945.patch.79e492d98fcc@nixpkgs.nixlore.dev>
In-Reply-To: <586945@nixpkgs.nixlore.dev>
References: <586945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586945/commits/79e492d98fcc4d5623f055269c585cca8f1c608b
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/libretro/parallel-n64/compare/51aefbd38751563138b5fee3810ff653a78c4f24...51def588f1c0ddb25caed1848d3e3ca6a4898b5f

- drop the gcc15 fsqrt patch: it no longer applies after upstream's
  src/device/ reorganisation and the core builds fine without it
- add nasm on x86, now needed for the new_dynarec/hacktarux linkage
- drop aarch64-linux from badPlatforms to retest the arm64 dynarec
  after the upstream rewrite

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../libretroPackages/cores/parallel-n64.nix   | 21 ++-----
 .../cores/patches/parallel-n64-gcc15.patch    | 62 -------------------
 2 files changed, 5 insertions(+), 78 deletions(-)
 delete mode 100644 pkgs/by-name/li/libretroPackages/cores/patches/parallel-n64-gcc15.patch

diff --git a/pkgs/by-name/li/libretroPackages/cores/parallel-n64.nix b/pkgs/by-name/li/libretroPackages/cores/parallel-n64.nix
index aa4655474a4b..77f1e397a794 100644
--- a/pkgs/by-name/li/libretroPackages/cores/parallel-n64.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/parallel-n64.nix
@@ -6,25 +6,20 @@
   libGLU,
   libpng,
   mkLibretroCore,
+  nasm,
 }:
 mkLibretroCore {
   core = "parallel-n64";
-  version = "0-unstable-2026-04-20";
+  version = "0-unstable-2026-11-11";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "parallel-n64";
-    rev = "51aefbd38751563138b5fee3810ff653a78c4f24";
-    hash = "sha256-E+3dcc+NgwdY23K9YqbH2El+hL1n+ihN4Sby19cYRBE=";
+    rev = "51def588f1c0ddb25caed1848d3e3ca6a4898b5f";
+    hash = "sha256-vCCRKYUd0P+9rY854UV5Dl9aidhmW1tDFKxs8ZbK1tw=";
   };
 
-  patches = [
-    # Fix build with gcc15
-    # Upstream considers this core legacy (for "potato PC") and won't fix.
-    # See: https://github.com/libretro/parallel-n64/issues/797
-    #   /nix/store/...-glibc-2.40-66-dev/include/bits/mathcalls-narrow.h:36:20: error: conflicting types for 'fsqrt'; have 'float(double)'
-    ./patches/parallel-n64-gcc15.patch
-  ];
+  extraNativeBuildInputs = lib.optionals stdenv.hostPlatform.isx86 [ nasm ];
 
   extraBuildInputs = [
     libGLU
@@ -46,11 +41,5 @@ mkLibretroCore {
     description = "Parallel Mupen64plus rewrite for libretro";
     homepage = "https://github.com/libretro/parallel-n64";
     license = lib.licenses.gpl3Only;
-    badPlatforms = [
-      # ./mupen64plus-core/src/r4300/new_dynarec/arm64/linkage_aarch64.o: in function `.E12':
-      # (.text+0x5b4): relocation truncated to fit: R_AARCH64_CONDBR19 against symbol `invalidate_block' defined in .text section in ./mupen64plus-core/src/r4300/new_dynarec/new_dynarec_64.o
-      # collect2: error: ld returned 1 exit status
-      "aarch64-linux"
-    ];
   };
 }
diff --git a/pkgs/by-name/li/libretroPackages/cores/patches/parallel-n64-gcc15.patch b/pkgs/by-name/li/libretroPackages/cores/patches/parallel-n64-gcc15.patch
deleted file mode 100644
index 52e0bc3e64ea..000000000000
--- a/pkgs/by-name/li/libretroPackages/cores/patches/parallel-n64-gcc15.patch
+++ /dev/null
@@ -1,62 +0,0 @@
-From 3a891c0450c4968afbe76c594c22347354bd8834 Mon Sep 17 00:00:00 2001
-From: Moraxyc <i@qaq.li>
-Date: Sat, 3 Jan 2026 13:41:55 +0800
-Subject: [PATCH] Rename fsqrt to _fsqrt to avoid conflict
-
----
- mupen64plus-core/src/r4300/hacktarux_dynarec/assemble.h   | 2 +-
- .../src/r4300/hacktarux_dynarec/hacktarux_dynarec.c       | 8 ++++----
- 2 files changed, 5 insertions(+), 5 deletions(-)
-
-diff --git a/mupen64plus-core/src/r4300/hacktarux_dynarec/assemble.h b/mupen64plus-core/src/r4300/hacktarux_dynarec/assemble.h
-index 8161292..e256dd9 100644
---- a/mupen64plus-core/src/r4300/hacktarux_dynarec/assemble.h
-+++ b/mupen64plus-core/src/r4300/hacktarux_dynarec/assemble.h
-@@ -1650,7 +1650,7 @@ static INLINE void fchs(void)
- }
- 
- 
--static INLINE void fsqrt(void)
-+static INLINE void _fsqrt(void)
- {
-    put8(0xD9);
-    put8(0xFA);
-diff --git a/mupen64plus-core/src/r4300/hacktarux_dynarec/hacktarux_dynarec.c b/mupen64plus-core/src/r4300/hacktarux_dynarec/hacktarux_dynarec.c
-index 89fb982..2fc70d1 100644
---- a/mupen64plus-core/src/r4300/hacktarux_dynarec/hacktarux_dynarec.c
-+++ b/mupen64plus-core/src/r4300/hacktarux_dynarec/hacktarux_dynarec.c
-@@ -6317,13 +6317,13 @@ void gensqrt_d(void)
- #ifdef __x86_64__
-    mov_xreg64_m64rel(RAX, (uint64_t *)(&reg_cop1_double[dst->f.cf.fs]));
-    fld_preg64_qword(RAX);
--   fsqrt();
-+   _fsqrt();
-    mov_xreg64_m64rel(RAX, (uint64_t *)(&reg_cop1_double[dst->f.cf.fd]));
-    fstp_preg64_qword(RAX);
- #else
-    mov_eax_memoffs32((unsigned int *)(&reg_cop1_double[dst->f.cf.fs]));
-    fld_preg32_qword(EAX);
--   fsqrt();
-+   _fsqrt();
-    mov_eax_memoffs32((unsigned int *)(&reg_cop1_double[dst->f.cf.fd]));
-    fstp_preg32_qword(EAX);
- #endif
-@@ -7301,13 +7301,13 @@ void gensqrt_s(void)
- #ifdef __x86_64__
-    mov_xreg64_m64rel(RAX, (uint64_t *)(&reg_cop1_simple[dst->f.cf.fs]));
-    fld_preg64_dword(RAX);
--   fsqrt();
-+   _fsqrt();
-    mov_xreg64_m64rel(RAX, (uint64_t *)(&reg_cop1_simple[dst->f.cf.fd]));
-    fstp_preg64_dword(RAX);
- #else
-    mov_eax_memoffs32((unsigned int *)(&reg_cop1_simple[dst->f.cf.fs]));
-    fld_preg32_dword(EAX);
--   fsqrt();
-+   _fsqrt();
-    mov_eax_memoffs32((unsigned int *)(&reg_cop1_simple[dst->f.cf.fd]));
-    fstp_preg32_dword(EAX);
- #endif
--- 
-2.52.0
-
