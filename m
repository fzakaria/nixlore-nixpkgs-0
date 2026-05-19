From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] macaulay2: build with Accelerate on darwin
Date: Tue, 19 May 2026 08:16:33 +0000
Message-ID: <521859.patch.074badeb88a4@nixpkgs.nixlore.dev>
In-Reply-To: <521859@nixpkgs.nixlore.dev>
References: <521859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521859/commits/074badeb88a4c3015c9994b478b9e75d1cf4d2bf
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/macaulay2/package.nix | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ma/macaulay2/package.nix b/pkgs/by-name/ma/macaulay2/package.nix
index d2fc7de8fc46..570ced0528ee 100644
--- a/pkgs/by-name/ma/macaulay2/package.nix
+++ b/pkgs/by-name/ma/macaulay2/package.nix
@@ -80,7 +80,6 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   buildInputs = [
-    blas
     boehmgc
     boost
     cddlib
@@ -115,6 +114,9 @@ stdenv.mkDerivation (finalAttrs: {
     singular
     xz
   ]
+  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
+    blas
+  ]
   ++ lib.optionals stdenv.cc.isClang [
     llvmPackages.openmp
   ];
@@ -195,12 +197,6 @@ stdenv.mkDerivation (finalAttrs: {
     "MakeDocumentation=false"
   ];
 
-  env.LDFLAGS = lib.concatStringsSep " " (
-    lib.optionals stdenv.hostPlatform.isDarwin [
-      "-lblas"
-    ]
-  );
-
   postInstall = ''
     substituteInPlace "$out/bin/M2" \
       --replace-fail "/bin/sh" "${runtimeShell}"
