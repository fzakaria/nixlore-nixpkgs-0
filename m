From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ispc: fix ignored cmake flags
Date: Sun, 13 Sep 2026 05:45:20 +0000
Message-ID: <562779.patch.ca1fe5e6b513@nixpkgs.nixlore.dev>
In-Reply-To: <562779@nixpkgs.nixlore.dev>
References: <562779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562779/commits/ca1fe5e6b51330cfb406b05d955788da1868612e
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/ispc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/is/ispc/package.nix b/pkgs/by-name/is/ispc/package.nix
index e08668ded3f6..c9f80cad5f78 100644
--- a/pkgs/by-name/is/ispc/package.nix
+++ b/pkgs/by-name/is/ispc/package.nix
@@ -87,10 +87,10 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeFeature "CLANGPP_EXECUTABLE" "${llvmPackages.clang}/bin/clang++")
     (lib.cmakeBool "ISPC_INCLUDE_EXAMPLES" false)
     (lib.cmakeBool "ISPC_INCLUDE_UTILS" false)
-    (lib.cmakeFeature "ARM_ENABLED=" (
+    (lib.cmakeFeature "ARM_ENABLED" (
       if stdenv.hostPlatform.isAarch64 || stdenv.hostPlatform.isAarch32 then "TRUE" else "FALSE"
     ))
-    (lib.cmakeFeature "X86_ENABLED=" (
+    (lib.cmakeFeature "X86_ENABLED" (
       if stdenv.hostPlatform.isx86_64 || stdenv.hostPlatform.isx86_32 then "TRUE" else "FALSE"
     ))
   ];
