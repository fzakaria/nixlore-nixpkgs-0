From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] m1n1: elaborate the bare-metal Rust target platform
Date: Tue, 03 Nov 2026 20:43:07 +0000
Message-ID: <582820.patch.99fb7614611d@nixpkgs.nixlore.dev>
In-Reply-To: <582820@nixpkgs.nixlore.dev>
References: <582820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582820/commits/99fb7614611dc37483a7a18bb91e906664fe6495
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patching `stdenv.targetPlatform` with `lib.recursiveUpdate` left it an
aarch64-linux platform with a few attrs overwritten: `isLinux`,
`rust.isNoStdTarget`, `parsed` and `_withoutFunctions` still described
aarch64-linux, so `lib.systems.equals` considered host and target equal.

Use `lib.systems.elaborate` and `stdenv.override` instead. rustc now
gets the same flags as any other no_std target: `--disable-docs`, and no
`--enable-profiler`.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/m1/m1n1/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/m1/m1n1/package.nix b/pkgs/by-name/m1/m1n1/package.nix
index 385bca6e2f37..5ae6f2d9abf6 100644
--- a/pkgs/by-name/m1/m1n1/package.nix
+++ b/pkgs/by-name/m1/m1n1/package.nix
@@ -11,18 +11,18 @@
 }:
 
 let
-  stdenvOpts = {
-    targetPlatform.system = "aarch64-none-elf";
-    targetPlatform.rust.rustcTarget = "${stdenv.hostPlatform.parsed.cpu.name}-unknown-none-softfloat";
-    targetPlatform.rust.rustcTargetSpec = "${stdenv.hostPlatform.parsed.cpu.name}-unknown-none-softfloat";
+  # m1n1's Rust code targets bare-metal AArch64 without an FPU.
+  targetPlatform = lib.systems.elaborate {
+    config = "${stdenv.hostPlatform.parsed.cpu.name}-none-elf";
+    rust.rustcTarget = "${stdenv.hostPlatform.parsed.cpu.name}-unknown-none-softfloat";
   };
   rust = buildPackages.rust.override {
-    stdenv = lib.recursiveUpdate buildPackages.stdenv stdenvOpts;
+    stdenv = buildPackages.stdenv.override { inherit targetPlatform; };
   };
   rustPackages = rust.packages.stable.overrideScope (
     f: p: {
       rustc-unwrapped = p.rustc-unwrapped.override {
-        stdenv = lib.recursiveUpdate p.rustc-unwrapped.stdenv stdenvOpts;
+        stdenv = p.rustc-unwrapped.stdenv.override { inherit targetPlatform; };
       };
     }
   );
