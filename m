From: "ooonea" <35407790+ooonea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] systemd: use unwrapped Clang for BPF
Date: Thu, 26 Nov 2026 13:08:58 +0000
Message-ID: <593616.patch.5bbdb32e88ba@nixpkgs.nixlore.dev>
In-Reply-To: <593616@nixpkgs.nixlore.dev>
References: <593616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593616/commits/5bbdb32e88ba6bd5d89e7d61ebe5113fb0c63959
X-GitHub-Login: ooonea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/os-specific/linux/systemd/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index 769f3fc14135..34a88c62e7d3 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -211,6 +211,7 @@ let
   #  $ curl -s https://api.github.com/repos/systemd/systemd/releases/latest | \
   #     jq '.created_at|strptime("%Y-%m-%dT%H:%M:%SZ")|mktime'
   releaseTimestamp = "1793885120";
+  bpfClang = buildPackages.llvmPackages.clang-unwrapped;
 in
 stdenv.mkDerivation (finalAttrs: {
   inherit pname;
@@ -257,7 +258,9 @@ stdenv.mkDerivation (finalAttrs: {
   ''
   + lib.optionalString withLibBPF ''
     substituteInPlace src/bpf/meson.build \
-      --replace-fail "find_program('clang'" "find_program('${stdenv.cc.targetPrefix}clang'"
+      --replace-fail "find_program('clang'," "find_program('${bpfClang}/bin/clang'," \
+      --replace-fail "clang = cc.cmd_array()" "clang = '${bpfClang}/bin/clang'" \
+      --replace-fail "bpf_clang_flags = [" "bpf_clang_flags = ['-isystem', '${lib.getDev stdenv.cc.libc}/include',"
   ''
   + lib.optionalString withUkify ''
     substituteInPlace src/ukify/ukify.py \
@@ -325,7 +328,6 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals withLibBPF [
     bpftools
-    buildPackages.llvmPackages.clang
     buildPackages.llvmPackages.libllvm
   ];
 
