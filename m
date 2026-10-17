From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] zfp: disable python on cross-builds
Date: Sat, 17 Oct 2026 10:58:02 +0000
Message-ID: <575212.patch.68340dcea696@nixpkgs.nixlore.dev>
In-Reply-To: <575212@nixpkgs.nixlore.dev>
References: <575212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575212/commits/68340dcea69690789d25b2ea882e6aaa336d47fa
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

build system doesn't appear to understand the concept
---
 pkgs/by-name/zf/zfp/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/zf/zfp/package.nix b/pkgs/by-name/zf/zfp/package.nix
index ed5f50601099..d10853d6e260 100644
--- a/pkgs/by-name/zf/zfp/package.nix
+++ b/pkgs/by-name/zf/zfp/package.nix
@@ -14,7 +14,7 @@
   enableCuda ? config.cudaSupport,
   enableFortran ? builtins.elem stdenv.hostPlatform.system gfortran.meta.platforms,
   enableOpenMP ? true,
-  enablePython ? true,
+  enablePython ? stdenv.buildPlatform == stdenv.hostPlatform,
   enableUtilities ? true,
   versionCheckHook,
 }@inputs:
