From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scx.cscheds: patch build_bpftool meson script explicitly
Date: Thu, 11 Sep 2025 18:10:31 +0000
Message-ID: <442124.patch.0b14bcb36298@nixpkgs.nixlore.dev>
In-Reply-To: <442124@nixpkgs.nixlore.dev>
References: <442124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442124/commits/0b14bcb36298f3f5a700843dede751a695ba122f
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out ./patchShebangs wasn't doing its job properly.
This was verified after running `patchShebangs ./meson-scripts`
and then `cat ./meson-scripts/build_bpftool`
---
 pkgs/os-specific/linux/scx/scx_cscheds.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/scx/scx_cscheds.nix b/pkgs/os-specific/linux/scx/scx_cscheds.nix
index 8497ddac1d15..a487493bad5b 100644
--- a/pkgs/os-specific/linux/scx/scx_cscheds.nix
+++ b/pkgs/os-specific/linux/scx/scx_cscheds.nix
@@ -56,8 +56,8 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
     patchShebangs ./meson-scripts
     cp ${finalAttrs.fetchBpftool} meson-scripts/fetch_bpftool
     cp ${finalAttrs.fetchLibbpf} meson-scripts/fetch_libbpf
-    substituteInPlace meson.build \
-      --replace-fail '[build_bpftool' "['${lib.getExe bash}', build_bpftool"
+    substituteInPlace ./meson-scripts/build_bpftool \
+      --replace-fail '/bin/bash' '${lib.getExe bash}'
   '';
 
   nativeBuildInputs = [
