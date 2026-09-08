From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] truecrack: modernize and remove cudatoolkit
Date: Tue, 08 Sep 2026 20:06:40 +0000
Message-ID: <561405.patch.f6c57beaa767@nixpkgs.nixlore.dev>
In-Reply-To: <561405@nixpkgs.nixlore.dev>
References: <561405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561405/commits/f6c57beaa767e2344a23c03f40528d5c834b6b2e
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/tr/truecrack/package.nix | 37 ++++++++++++++++-----------
 1 file changed, 22 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/tr/truecrack/package.nix b/pkgs/by-name/tr/truecrack/package.nix
index 2dc314ee0411..58d1d9a5e262 100644
--- a/pkgs/by-name/tr/truecrack/package.nix
+++ b/pkgs/by-name/tr/truecrack/package.nix
@@ -2,6 +2,7 @@
   lib,
   gccStdenv,
   cudaPackages,
+  autoAddDriverRunpath,
   fetchFromGitLab,
   config,
   cudaSupport ? config.cudaSupport,
@@ -16,6 +17,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "truecrack";
   version = "3.6";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitLab {
     owner = "kalilinux";
     repo = "packages/truecrack";
@@ -32,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
   configureFlags = (
     if cudaSupport then
       [
-        "--with-cuda=${cudaPackages.cudatoolkit}"
+        "--with-cuda=${lib.getLib cudaPackages.cuda_nvcc}"
       ]
     else
       [
@@ -42,10 +46,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     pkg-config
+  ]
+  ++ lib.optionals cudaSupport [
+    autoAddDriverRunpath
   ];
 
   buildInputs = lib.optionals cudaSupport [
-    cudaPackages.cudatoolkit
     cudaPackages.cuda_cudart
   ];
 
@@ -67,28 +73,29 @@ stdenv.mkDerivation (finalAttrs: {
 
   installFlags = [ "prefix=$(out)" ];
 
-  doInstallCheck = !cudaSupport;
-
+  doInstallCheck = false;
+  nativeInstallCheckInputs = [ versionCheckHook ];
   installCheckPhase = ''
     runHook preInstallCheck
 
     echo "Cracking test volumes"
-    $out/bin/${finalAttrs.meta.mainProgram} -t test/ripemd160_aes.test.tc -w test/passwords.txt | grep -aF "Found password"
-    $out/bin/${finalAttrs.meta.mainProgram} -t test/ripemd160_aes.test.tc -c test/tes -m 4 | grep -aF "Found password"
-    $out/bin/${finalAttrs.meta.mainProgram} -t test/ripemd160_aes.test.tc -w test/passwords.txt | grep -aF "Found password"
-    $out/bin/${finalAttrs.meta.mainProgram} -t test/whirlpool_aes.test.tc -w test/passwords.txt -k whirlpool | grep -aF "Found password"
-    $out/bin/${finalAttrs.meta.mainProgram} -t test/sha512_aes.test.tc -w test/passwords.txt -k sha512 | grep -aF "Found password"
-    $out/bin/${finalAttrs.meta.mainProgram} -t test/ripemd160_aes.test.tc -w test/passwords.txt | grep -aF "Found password"
-    $out/bin/${finalAttrs.meta.mainProgram} -t test/ripemd160_serpent.test.tc -w test/passwords.txt -e serpent | grep -aF "Found password"
-    $out/bin/${finalAttrs.meta.mainProgram} -t test/ripemd160_twofish.test.tc -w test/passwords.txt -e twofish | grep -aF "Found password"
+    $out/bin/truecrack -t test/ripemd160_aes.test.tc -w test/passwords.txt | grep -aF "Found password"
+    $out/bin/truecrack -t test/ripemd160_aes.test.tc -c test/tes -m 4 | grep -aF "Found password"
+    $out/bin/truecrack -t test/ripemd160_aes.test.tc -w test/passwords.txt | grep -aF "Found password"
+    $out/bin/truecrack -t test/whirlpool_aes.test.tc -w test/passwords.txt -k whirlpool | grep -aF "Found password"
+    $out/bin/truecrack -t test/sha512_aes.test.tc -w test/passwords.txt -k sha512 | grep -aF "Found password"
+    $out/bin/truecrack -t test/ripemd160_aes.test.tc -w test/passwords.txt | grep -aF "Found password"
+    $out/bin/truecrack -t test/ripemd160_serpent.test.tc -w test/passwords.txt -e serpent | grep -aF "Found password"
+    $out/bin/truecrack -t test/ripemd160_twofish.test.tc -w test/passwords.txt -e twofish | grep -aF "Found password"
     echo "Finished cracking test volumes"
 
     runHook postInstallCheck
   '';
 
-  nativeInstallCheckInputs = [
-    versionCheckHook
-  ];
+  passthru.gpuCheck = finalAttrs.finalPackage.overrideAttrs (oldAttrs: {
+    requiredSystemFeatures = [ "cuda" ];
+    doInstallCheck = true;
+  });
 
   meta = {
     description = "Brute-force password cracker for TrueCrypt volumes, optimized for Nvidia Cuda technology";
