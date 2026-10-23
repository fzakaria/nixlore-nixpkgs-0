From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gcc: fix libgomp device UID buffer size in legacy GCC 16
Date: Fri, 23 Oct 2026 03:56:54 +0000
Message-ID: <577654.patch.e592ecbb6852@nixpkgs.nixlore.dev>
In-Reply-To: <577654@nixpkgs.nixlore.dev>
References: <577654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577654/commits/e592ecbb6852b988460cfd6db318ffa79223b4ac
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reuse the GCC NG libgomp patch to fix -Werror=format-truncation when cross-compiling GCC against glibc, including the GCC used by cross-built bootstrap tools.

Fixes #577062

Assisted-by: Pi (OpenAI GPT-6.1, gpt-6.1-sol)
---
 pkgs/development/compilers/gcc/patches/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/compilers/gcc/patches/default.nix b/pkgs/development/compilers/gcc/patches/default.nix
index 8a8994d406ad..6b7284111006 100644
--- a/pkgs/development/compilers/gcc/patches/default.nix
+++ b/pkgs/development/compilers/gcc/patches/default.nix
@@ -108,6 +108,9 @@ optionals noSysDirs (
 # LoongArch: fix miscompile of both_non_zero{,_subreg} when operands[0] == operands[2]
 # See https://gcc.gnu.org/bugzilla/show_bug.cgi?id=127153
 ++ optional is16 ./16/loongarch-fix-miscompile-of-both_non_zero.patch
+# Allow room for the sign in libgomp device UIDs; GCC 16 otherwise fails with
+# -Werror=format-truncation when cross-compiling against glibc.
+++ optional is16 ../ng/16/libgomp/uid-buffer-size.patch
 
 ## 2. Patches relevant on specific platforms ####################################
 
