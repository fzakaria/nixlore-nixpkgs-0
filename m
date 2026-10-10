From: "Flaviu Tamas" <me@flaviutamas.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openblas: use D16-compatible kernels for generic ARMv7
Date: Sat, 10 Oct 2026 23:51:55 +0000
Message-ID: <572636.patch.3e86ce3f10e3@nixpkgs.nixlore.dev>
In-Reply-To: <572636@nixpkgs.nixlore.dev>
References: <572636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572636/commits/3e86ce3f10e30f1cf0243b9a0d06f0406a1a4b94
X-GitHub-Login: flaviut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The generic armv7l-linux platform configures GCC with fpu = "vfpv3-d16"
in lib/systems/platforms.nix, so only d0-d15 are guaranteed. OpenBLAS
ARMV7 kernels use d16-d31, causing assembler errors with the default
toolchain.

Default to its ARMV6 target, whose VFP kernels use d0-d15, while
retaining the ARMv7 compiler platform and hard-float ABI.

Assisted-by: Codex (GPT-6)
---
 pkgs/development/libraries/science/math/openblas/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/science/math/openblas/default.nix b/pkgs/development/libraries/science/math/openblas/default.nix
index 89ad14774c9f..5aedc6238080 100644
--- a/pkgs/development/libraries/science/math/openblas/default.nix
+++ b/pkgs/development/libraries/science/math/openblas/default.nix
@@ -66,7 +66,8 @@ let
 
     armv7l-linux = {
       BINARY = 32;
-      TARGET = setTarget "ARMV7";
+      # Generic ARMv7 only guarantees VFPv3-D16; ARMV7 kernels require d16-d31.
+      TARGET = setTarget "ARMV6";
       DYNAMIC_ARCH = setDynamicArch false;
       USE_OPENMP = true;
     };
