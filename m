From: =?utf-8?q?=C5=81ukasz_Stelmach?= <stlman@poczta.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openblas: Fix compilation for armv7hf
Date: Thu, 19 Nov 2026 12:15:43 +0000
Message-ID: <590404.patch.38a502567974@nixpkgs.nixlore.dev>
In-Reply-To: <590404@nixpkgs.nixlore.dev>
References: <590404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590404/commits/38a50256797449d9868226ef380260f0cb75b0f0
X-GitHub-Login: steelman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With fpu set to vfpv3-d16 for armv7l-hf-multiplatform following Debian,
OpenBLAS target must be set to ARMV6 the same way Debian does in
their package because ARMV7 assembly code uses registers d16-d32.

[1] https://github.com/OpenMathLib/OpenBLAS/issues/388
---
 pkgs/development/libraries/science/math/openblas/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/science/math/openblas/default.nix b/pkgs/development/libraries/science/math/openblas/default.nix
index 89ad14774c9f..1359180253b0 100644
--- a/pkgs/development/libraries/science/math/openblas/default.nix
+++ b/pkgs/development/libraries/science/math/openblas/default.nix
@@ -66,7 +66,9 @@ let
 
     armv7l-linux = {
       BINARY = 32;
-      TARGET = setTarget "ARMV7";
+      # The code in the library uses d16-d31 regiter unavailable in our
+      # platofrm settings with fpu set to vfpv3-d16.
+      TARGET = setTarget "ARMV6";
       DYNAMIC_ARCH = setDynamicArch false;
       USE_OPENMP = true;
     };
