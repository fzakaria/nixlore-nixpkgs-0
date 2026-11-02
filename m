From: "TANIGUCHI Masaya" <ta2gch@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ccl: preserve absolute echo substitution
Date: Mon, 02 Nov 2026 10:30:46 +0000
Message-ID: <582183.patch.13ac47fdfdfe@nixpkgs.nixlore.dev>
In-Reply-To: <582183@nixpkgs.nixlore.dev>
References: <582183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582183/commits/13ac47fdfdfe56ce50f41f9e6076a06f9237148f
X-GitHub-Login: tani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The 1.14 Linux x86-64 and 32-bit ARM Makefiles still use /bin/echo
for linker and assembler flag probes. Keep replacing it with the
coreutils path, while allowing Makefiles without this command.

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/development/compilers/ccl/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/ccl/default.nix b/pkgs/development/compilers/ccl/default.nix
index 387cbfb93924..961d1e4f6207 100644
--- a/pkgs/development/compilers/ccl/default.nix
+++ b/pkgs/development/compilers/ccl/default.nix
@@ -74,7 +74,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     substituteInPlace lisp-kernel/${finalAttrs.env.CCL_KERNEL}/Makefile \
-      --replace-fail "/bin/rm" "${coreutils}/bin/rm"
+      --replace-fail "/bin/rm" "${coreutils}/bin/rm" \
+      --replace-quiet "/bin/echo" "${coreutils}/bin/echo"
 
     substituteInPlace lisp-kernel/m4macros.m4 \
       --replace-fail "/bin/pwd" "${coreutils}/bin/pwd"
