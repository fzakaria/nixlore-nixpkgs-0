From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] shadps4: fix build with magic-enum 0.10.0
Date: Fri, 04 Dec 2026 14:43:04 +0000
Message-ID: <597524.patch.67c6d1318940@nixpkgs.nixlore.dev>
In-Reply-To: <597524@nixpkgs.nixlore.dev>
References: <597524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597524/commits/67c6d1318940244fca18af45e4cc420a2502e690
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/sh/shadps4/package.nix | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sh/shadps4/package.nix b/pkgs/by-name/sh/shadps4/package.nix
index c052fc80ff18..fdbb10801607 100644
--- a/pkgs/by-name/sh/shadps4/package.nix
+++ b/pkgs/by-name/sh/shadps4/package.nix
@@ -110,10 +110,23 @@ clangStdenv.mkDerivation (finalAttrs: {
 
     sed -i '3i #include <cstring>' src/video_core/amdgpu/regs.cpp
     sed -i '/#pragma once/a #include <cstring>' src/video_core/amdgpu/resource.h
+  ''
+  # The magic_enum range of Opcode stops at GroupAny, but Memtime comes after it.
+  # magic-enum >= 0.10.0 rejects named values outside the reflected range.
+  + ''
+    substituteInPlace src/shader_recompiler/ir/opcodes.h \
+      --replace-fail \
+        "static_cast<int>(Shader::IR::Opcode::GroupAny)" \
+        "static_cast<int>(Shader::IR::Opcode::Memtime)"
   '';
 
   env = {
-    NIX_CFLAGS_COMPILE = "-Wno-deprecated-declarations";
+    NIX_CFLAGS_COMPILE = toString [
+      "-Wno-deprecated-declarations"
+      # magic-enum >= 0.10.0 auto-detects enums with operator| and operator& as flags,
+      # which breaks on multi-bit named values (e.g. MemoryProt::CpuReadWrite)
+      "-DMAGIC_ENUM_NO_AUTO_IS_FLAGS"
+    ];
 
     # System Zstd is not linked by default
     NIX_LDFLAGS = "-lzstd";
