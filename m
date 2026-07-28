From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gcc13: fix build with linux 7.1 headers
Date: Tue, 28 Jul 2026 23:10:31 +0000
Message-ID: <546868.patch.4e34283c2eba@nixpkgs.nixlore.dev>
In-Reply-To: <546868@nixpkgs.nixlore.dev>
References: <546868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546868/commits/4e34283c2ebaf906175a08b8595bd82881940d1b
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Linux 7.1 removed `linux/scc.h`.

For GCC 14 and higher, there have already been releases with the fix.

Hydra: https://hydra.nixos.org/build/339623513
---
 pkgs/development/compilers/gcc/patches/default.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/development/compilers/gcc/patches/default.nix b/pkgs/development/compilers/gcc/patches/default.nix
index 02bf294db332..c9ff40d8de57 100644
--- a/pkgs/development/compilers/gcc/patches/default.nix
+++ b/pkgs/development/compilers/gcc/patches/default.nix
@@ -108,6 +108,18 @@ optionals noSysDirs (
 
 ## 2. Patches relevant on specific platforms ####################################
 
+## Linux
+
+# Linux 7.1 removed `linux/scc.h`.
+# For GCC 14 and higher, there have already been releases with the fix.
+++ optional (is13 && targetPlatform.isLinux) (fetchpatch {
+  name = "libsanitizer-fix-with-linux-7.1-headers.patch";
+  url = "https://github.com/llvm/llvm-project/commit/3dc4fd6dd41100f051a63642f449b16324389c96.patch";
+  relative = "compiler-rt/lib";
+  extraPrefix = "libsanitizer/";
+  hash = "sha256-UYekGGOkYdBNJEp48QFPFadf3wPFJZL2t3D+iwUeGJA=";
+})
+
 ## Darwin
 
 # Here we apply patches by Iains (https://github.com/iains)
