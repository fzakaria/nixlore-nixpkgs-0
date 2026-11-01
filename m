From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bpftools: enable structuredAttrs, use --replace-fail
Date: Sun, 01 Nov 2026 13:42:48 +0000
Message-ID: <581764.patch.b4b3193f7bbb@nixpkgs.nixlore.dev>
In-Reply-To: <581764@nixpkgs.nixlore.dev>
References: <581764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581764/commits/b4b3193f7bbb1f06f2e4b1ad1c404250bc9f3e67
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bp/bpftools/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bp/bpftools/package.nix b/pkgs/by-name/bp/bpftools/package.nix
index 20cee875785c..4b3241a9138c 100644
--- a/pkgs/by-name/bp/bpftools/package.nix
+++ b/pkgs/by-name/bp/bpftools/package.nix
@@ -66,9 +66,9 @@ stdenv.mkDerivation (finalAttrs: {
 
     cd tools/bpf
     substituteInPlace ./bpftool/Makefile \
-      --replace '/usr/local' "$out" \
-      --replace '/usr'       "$out" \
-      --replace '/sbin'      '/bin'
+      --replace-fail '/usr/local' "$out" \
+      --replace-fail '/usr'       "$out" \
+      --replace-fail '/sbin'      '/bin'
   '';
 
   buildFlags = [
@@ -86,6 +86,8 @@ stdenv.mkDerivation (finalAttrs: {
     install -Dm755 -t $out/bin bpf_dbg
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://github.com/libbpf/bpftool";
     description = "Debugging/program analysis tools for the eBPF subsystem";
