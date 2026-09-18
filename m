From: "rokokol" <git@rokokol.art>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.torch-bin: derive cuda-bindings from cudaPackages
Date: Fri, 18 Sep 2026 18:49:01 +0000
Message-ID: <564686.patch.099118770e67@nixpkgs.nixlore.dev>
In-Reply-To: <564686@nixpkgs.nixlore.dev>
References: <564686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564686/commits/099118770e673d223a7ab34f9671ed630e58ff94
X-GitHub-Login: rokokol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code:claude-opus-5 (mostly)
---
 .../development/python-modules/torch/bin/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/torch/bin/default.nix b/pkgs/development/python-modules/torch/bin/default.nix
index 6094e0f2343d..33ace0d1ddba 100644
--- a/pkgs/development/python-modules/torch/bin/default.nix
+++ b/pkgs/development/python-modules/torch/bin/default.nix
@@ -39,6 +39,7 @@ let
   srcs = import ./binary-hashes.nix version;
   unsupported = throw "Unsupported system";
   version = "2.13.0";
+  cuda-bindings' = cuda-bindings.override { inherit cudaPackages; };
 in
 buildPythonPackage {
   inherit version;
@@ -112,7 +113,7 @@ buildPythonPackage {
     typing-extensions
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
-    cuda-bindings
+    cuda-bindings'
   ]
   ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86_64) [
     triton
@@ -180,13 +181,12 @@ buildPythonPackage {
       GaetanLepage
       junjihashimoto
     ];
-    # cuda-bindings<14,>=13.0.3 not satisfied by version 12.9.7
-    problems = lib.optionalAttrs (lib.versionOlder cuda-bindings.version "13.0.3") {
+    problems = lib.optionalAttrs (lib.versionOlder cuda-bindings'.version "13.0.3") {
       unsupported-cuda-version = {
         message = ''
-          cudaPackages is too old (${cudaPackages.cudaMajorMinorVersion}).
-          PyTorch expects cuda-bindings>=13.0.3, current is ${cuda-bindings.version}.
-          Please override cudaPackages with a more recent version.
+          The cudaPackages used by torch-bin is too old,
+          the minimum required cuda-bindings version is 13.0.3, but the current used one is ${cuda-bindings'.version}.
+          Please override cudaPackages of torch-bin with a more recent version.
         '';
         kind = "broken";
       };
