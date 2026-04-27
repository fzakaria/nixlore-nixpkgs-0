From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cudaPackages.cuda_crt: do not patch math headers on >=13.2
Date: Mon, 27 Apr 2026 10:17:41 +0000
Message-ID: <513972.patch.01d468622e3a@nixpkgs.nixlore.dev>
In-Reply-To: <513972@nixpkgs.nixlore.dev>
References: <513972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513972/commits/01d468622e3a767e1951bf72c78eeb49990383ac
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/cuda-modules/packages/cuda_crt.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/cuda-modules/packages/cuda_crt.nix b/pkgs/development/cuda-modules/packages/cuda_crt.nix
index 914967d7cc8d..f8ee427fbed1 100644
--- a/pkgs/development/cuda-modules/packages/cuda_crt.nix
+++ b/pkgs/development/cuda-modules/packages/cuda_crt.nix
@@ -2,6 +2,7 @@
   lib,
   backendStdenv,
   buildRedist,
+  cudaOlder,
   glibc,
 }:
 buildRedist {
@@ -11,10 +12,11 @@ buildRedist {
   outputs = [ "out" ];
 
   # Fix compatibility with glibc 2.42:
-  # CUDA >= 13.0 fixed sinpi/cospi (using __NV_IEC_60559_FUNCS_EXCEPTION_SPECIFIER), but
-  # rsqrt/rsqrtf in math_functions.h still lack noexcept, conflicting with glibc 2.42's
-  # declarations.
-  postInstall = lib.optionalString (lib.versionAtLeast glibc.version "2.42") ''
+  # - CUDA >= 13.0 fixed sinpi/cospi (using __NV_IEC_60559_FUNCS_EXCEPTION_SPECIFIER), but
+  #   rsqrt/rsqrtf in math_functions.h still lack noexcept, conflicting with glibc 2.42's
+  #   declarations.
+  # - CUDA >= 13.2 fixed rsqrt/rsqrtf as well (using _NV_RSQRT_SPECIFIER).
+  postInstall = lib.optionalString (cudaOlder "13.2" && lib.versionAtLeast glibc.version "2.42") ''
     nixLog "Patching math_functions.h rsqrt signatures to match glibc's ones"
     substituteInPlace "''${!outputInclude:?}/include/crt/math_functions.h" \
       --replace-fail \
