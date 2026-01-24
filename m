From: "Gaoyang Zhang" <gy@blurgy.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zfp: fix cuda stdenv
Date: Sat, 24 Jan 2026 12:06:39 +0000
Message-ID: <483344.patch.1c236a06517f@nixpkgs.nixlore.dev>
In-Reply-To: <483344@nixpkgs.nixlore.dev>
References: <483344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483344/commits/1c236a06517f1d823838303e87021ed28e235c10
X-GitHub-Login: blurgyy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Gaoyang Zhang <gy@blurgy.xyz>
(cherry picked from commit 8db766584001094d74bb1ea603a286ae984d0fbf)
---
 pkgs/by-name/zf/zfp/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/zf/zfp/package.nix b/pkgs/by-name/zf/zfp/package.nix
index a4aee973dd84..7c833382e6bd 100644
--- a/pkgs/by-name/zf/zfp/package.nix
+++ b/pkgs/by-name/zf/zfp/package.nix
@@ -6,6 +6,7 @@
   lib,
   llvmPackages,
   python3Packages,
+  cudaPackages,
   stdenv,
   config,
   enableCfp ? true,
@@ -14,9 +15,14 @@
   enableOpenMP ? true,
   enablePython ? true,
   enableUtilities ? true,
-}:
+}@inputs:
 
-stdenv.mkDerivation (finalAttrs: {
+let
+  stdenv = throw "Use effectiveStdenv instead";
+  effectiveStdenv = if enableCuda then cudaPackages.backendStdenv else inputs.stdenv;
+in
+
+effectiveStdenv.mkDerivation (finalAttrs: {
   pname = "zfp";
   version = "1.0.1";
 
