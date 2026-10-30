From: "Raw Quartz" <222458886+rawquartz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libvmaf: 3.0.0 -> 3.2.1
Date: Fri, 30 Oct 2026 15:38:02 +0000
Message-ID: <581021.patch.387dd5656e01@nixpkgs.nixlore.dev>
In-Reply-To: <581021@nixpkgs.nixlore.dev>
References: <581021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581021/commits/387dd5656e01fefae8878e3568256ff817911acd
X-GitHub-Login: rawquartz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Netflix/vmaf/releases/tag/v3.2.1

- Accept `-i` in addition to `--include` in `xxd.nix`, as upstream
  switched its Meson custom_target invocation from `xxd --include` to
  `xxd -i`.
- Patch `meson.build` project version (`3.2.0` -> `3.2.1`), which
  upstream forgot to bump when tagging `v3.2.1`, fixing
  `passthru.tests.version` and the installed pkg-config version.
- Drop obsolete FreeBSD `_XOPEN_SOURCE=600` substitution (removed
  upstream).

Assisted-by: Antigravity (Gemini 4)
---
 pkgs/by-name/li/libvmaf/package.nix | 11 ++++++-----
 pkgs/by-name/li/libvmaf/xxd.nix     |  6 +++---
 2 files changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/li/libvmaf/package.nix b/pkgs/by-name/li/libvmaf/package.nix
index b3fc10510f58..4a00003cce84 100644
--- a/pkgs/by-name/li/libvmaf/package.nix
+++ b/pkgs/by-name/li/libvmaf/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libvmaf";
-  version = "3.0.0";
+  version = "3.2.1";
 
   src = fetchFromGitHub {
     owner = "netflix";
     repo = "vmaf";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-6mwU2so1YM2pyWkJbDHVl443GgWtQazbBv3gTMBq5NA=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-kypmbtIOHCu9Hd09TugPbbOA9O4LkBqzqRK9el1ncwo=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/libvmaf";
@@ -31,8 +31,9 @@ stdenv.mkDerivation (finalAttrs: {
     (buildPackages.callPackage ./xxd.nix { })
   ];
 
-  postPatch = lib.optionalString stdenv.hostPlatform.isFreeBSD ''
-    substituteInPlace meson.build --replace-fail '_XOPEN_SOURCE=600' '_XOPEN_SOURCE=700'
+  # Upstream forgot to bump project version in the v3.2.1 tag
+  postPatch = lib.optionalString (finalAttrs.version == "3.2.1") ''
+    substituteInPlace meson.build --replace-fail "version : '3.2.0'" "version : '3.2.1'"
   '';
 
   env = lib.optionalAttrs stdenv.hostPlatform.isFreeBSD {
diff --git a/pkgs/by-name/li/libvmaf/xxd.nix b/pkgs/by-name/li/libvmaf/xxd.nix
index d33517f3a042..2648ab96fd80 100644
--- a/pkgs/by-name/li/libvmaf/xxd.nix
+++ b/pkgs/by-name/li/libvmaf/xxd.nix
@@ -1,10 +1,10 @@
-# Minimal `xxd --include` replacement for embedding binary files as C arrays.
+# Minimal `xxd -i` / `xxd --include` replacement for embedding binary files as C arrays.
 # Used instead of tinyxxd to avoid ~22k rebuilds via libaom -> ffmpeg -> everything.
 { writeShellScriptBin }:
 
 writeShellScriptBin "xxd" ''
-  if [ "$1" != "--include" ]; then
-    echo "xxd: only --include mode is supported" >&2
+  if [ "$1" != "-i" ] && [ "$1" != "--include" ]; then
+    echo "xxd: only -i / --include mode is supported" >&2
     exit 1
   fi
   input="$2"
