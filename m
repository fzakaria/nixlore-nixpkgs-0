From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/16] gcc: remove unused Darwin patch file
Date: Sat, 29 Aug 2026 00:48:20 +0000
Message-ID: <557566.patch.61fbeccdc961@nixpkgs.nixlore.dev>
In-Reply-To: <557566@nixpkgs.nixlore.dev>
References: <557566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557566/commits/61fbeccdc961998109036651ad2ca9dd6c39bf05
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: 02eb6d057194cd9670bfe669617161d9e7736f5a
(cherry picked from commit 400c70ff320a7ab096db446b7b285bed10b1f6ab)
---
 .../patches/cfi_startproc-reorder-label-2.diff   | 16 ----------------
 1 file changed, 16 deletions(-)
 delete mode 100644 pkgs/development/compilers/gcc/patches/cfi_startproc-reorder-label-2.diff

diff --git a/pkgs/development/compilers/gcc/patches/cfi_startproc-reorder-label-2.diff b/pkgs/development/compilers/gcc/patches/cfi_startproc-reorder-label-2.diff
deleted file mode 100644
index 83aecff1a0df..000000000000
--- a/pkgs/development/compilers/gcc/patches/cfi_startproc-reorder-label-2.diff
+++ /dev/null
@@ -1,16 +0,0 @@
-this patch fixes build for clang-18+
-
-diff --git a/libgcc/config/aarch64/lse.S b/libgcc/config/aarch64/lse.S
-index d3235bc33..1a56eb61c 100644
---- a/libgcc/config/aarch64/lse.S
-+++ b/libgcc/config/aarch64/lse.S
-@@ -197,8 +197,8 @@ see the files COPYING3 and COPYING.RUNTIME respectively.  If not, see
- 	.text
- 	.balign	16
- 	.private_extern	_\name
--	.cfi_startproc
- _\name:
-+	.cfi_startproc
- 	BTI_C
- .endm
- 
