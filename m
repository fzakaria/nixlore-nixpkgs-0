From: "randomizedcoder" <dave.seddon.ca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/65] rocmPackages_10: share hipcc, rocm-docs-core with rocmPackages
Date: Tue, 27 Oct 2026 04:26:04 +0000
Message-ID: <579525.patch.bb093961ac89@nixpkgs.nixlore.dev>
In-Reply-To: <579525@nixpkgs.nixlore.dev>
References: <579525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579525/commits/bb093961ac897a76f63fb7dfeea5a7042357ea4e
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hipcc, rocm-docs-core are unchanged between ROCm 7.2.4 and 10.1 (no 10.x
upstream release, or versioned independently of ROCm), so the
rocmPackages_10 scope calls the existing expression instead of copying
it.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/rocm-modules/10/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/rocm-modules/10/default.nix b/pkgs/development/rocm-modules/10/default.nix
index 07d5e6bca569..22be4a41f52e 100644
--- a/pkgs/development/rocm-modules/10/default.nix
+++ b/pkgs/development/rocm-modules/10/default.nix
@@ -2,6 +2,7 @@
   lib,
   callPackage,
   newScope,
+  python3Packages,
   stdenv,
 }:
 
@@ -10,6 +11,7 @@ let
     self:
     let
       inherit (self) llvm;
+      origStdenv = stdenv;
       rocmClangStdenv = llvm.rocmClangStdenv;
     in
     {
@@ -36,6 +38,10 @@ let
       inherit (self.llvm) rocm-toolchain clang openmp;
 
       rocm-device-libs = self.callPackage ./rocm-device-libs { };
+
+      rocm-docs-core = python3Packages.callPackage ../rocm-docs-core { };
+
+      hipcc = self.callPackage ../hipcc { stdenv = origStdenv; };
     }
   );
 in
