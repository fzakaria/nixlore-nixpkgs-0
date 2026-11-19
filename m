From: "ooonea" <35407790+ooonea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] systemd: use unwrapped Clang for eBPF
Date: Thu, 19 Nov 2026 21:09:00 +0000
Message-ID: <590602.patch.f4f6cf460582@nixpkgs.nixlore.dev>
In-Reply-To: <590602@nixpkgs.nixlore.dev>
References: <590602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590602/commits/f4f6cf4605826f02f0d57275da8aad97d299b9cd
X-GitHub-Login: ooonea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/os-specific/linux/systemd/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index ea125ddd643f..c9e34fea6e33 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -203,6 +203,7 @@ assert withStorage; # installed by default in 262, meson option in 263
 
 let
   wantCurl = withRemote || withImportd || withImds;
+  bpfClang = lib.getExe' buildPackages.llvmPackages.clang-unwrapped "clang";
 
   # Use the command below to update `releaseTimestamp` on every (major) version
   # change. More details in the commentary at mesonFlags.
@@ -255,7 +256,9 @@ stdenv.mkDerivation (finalAttrs: {
   ''
   + lib.optionalString withLibBPF ''
     substituteInPlace src/bpf/meson.build \
-      --replace-fail "find_program('clang'" "find_program('${stdenv.cc.targetPrefix}clang'"
+      --replace-fail "find_program('clang'" "find_program('${bpfClang}'" \
+      --replace-fail 'clang = cc.cmd_array()' "clang = '${bpfClang}'" \
+      --replace-fail 'bpf_clang_flags = [' "bpf_clang_flags = ['-isystem', '${lib.getDev stdenv.cc.libc}/include',"
   ''
   + lib.optionalString withUkify ''
     substituteInPlace src/ukify/ukify.py \
@@ -321,7 +324,6 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals withLibBPF [
     bpftools
-    buildPackages.llvmPackages.clang
     buildPackages.llvmPackages.libllvm
   ];
 
