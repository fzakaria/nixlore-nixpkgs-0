From: "Mirko Lenz" <mirko@mirkolenz.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nvidia-container-toolkit: 1.19.1 -> 1.20.1
Date: Sat, 19 Sep 2026 09:15:14 +0000
Message-ID: <564848.patch.f4fbe000e3bd@nixpkgs.nixlore.dev>
In-Reply-To: <564848@nixpkgs.nixlore.dev>
References: <564848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564848/commits/f4fbe000e3bdd6b1fb0d92bd2709293a2e6f76dc
X-GitHub-Login: mirkolenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- https://github.com/NVIDIA/nvidia-container-toolkit/releases/tag/v1.20.0
- https://github.com/NVIDIA/nvidia-container-toolkit/releases/tag/v1.20.1
- Also removed the unused makeWrapper input and update migrated GitHub references.

Assisted-by: OpenAI Codex (GPT-5.6 Sol)
---
 .../nv/nvidia-container-toolkit/package.nix   | 19 +++++++------------
 1 file changed, 7 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/nv/nvidia-container-toolkit/package.nix b/pkgs/by-name/nv/nvidia-container-toolkit/package.nix
index 4f1c9823801d..0a7b21c9e310 100644
--- a/pkgs/by-name/nv/nvidia-container-toolkit/package.nix
+++ b/pkgs/by-name/nv/nvidia-container-toolkit/package.nix
@@ -2,25 +2,23 @@
   lib,
   glibc,
   fetchFromGitHub,
-  makeWrapper,
   buildGoModule,
   autoAddDriverRunpath,
 }:
 
 let
-  # From https://gitlab.com/nvidia/container-toolkit/container-toolkit/-/blob/03cbf9c6cd26c75afef8a2dd68e0306aace80401/Makefile#L54
+  # From https://github.com/NVIDIA/nvidia-container-toolkit/blob/03cbf9c6cd26c75afef8a2dd68e0306aace80401/Makefile#L54
   cliVersionPackage = "github.com/NVIDIA/nvidia-container-toolkit/internal/info";
 in
 buildGoModule (finalAttrs: {
   pname = "nvidia-container-toolkit";
-  version = "1.19.1";
+  version = "1.20.1";
 
   src = fetchFromGitHub {
     owner = "NVIDIA";
     repo = "nvidia-container-toolkit";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0ivgJA5JY/17FIoOrOvUF7NjMMu7aXfh39sMQcabCm8=";
-
+    hash = "sha256-DGu2T9RU4D9y7EfGe/7NxHUzV5b672ql1fdqXf185Dk=";
   };
 
   outputs = [
@@ -59,19 +57,16 @@ buildGoModule (finalAttrs: {
   ];
 
   # Based on upstream's Makefile:
-  # https://gitlab.com/nvidia/container-toolkit/container-toolkit/-/blob/03cbf9c6cd26c75afef8a2dd68e0306aace80401/Makefile#L64
+  # https://github.com/NVIDIA/nvidia-container-toolkit/blob/03cbf9c6cd26c75afef8a2dd68e0306aace80401/Makefile#L64
   ldflags = [
-    "-extldflags=-Wl,-z,lazy" # May be redunandant, cf. `man ld`: "Lazy binding is the default".
+    "-extldflags=-Wl,-z,lazy" # required with the incomplete NVML stub library.
     "-s" # "disable symbol table"
-
-    # "-X name=value"
     "-X ${cliVersionPackage}.version=${finalAttrs.version}"
     "-X ${cliVersionPackage}.gitCommit=${finalAttrs.src.rev}"
   ];
 
   nativeBuildInputs = [
     autoAddDriverRunpath
-    makeWrapper
   ];
 
   checkFlags =
@@ -82,7 +77,7 @@ buildGoModule (finalAttrs: {
         "TestDuplicateHook"
       ];
     in
-    [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
+    [ "-skip=^(${lib.concatStringsSep "|" skippedTests})$" ];
 
   postInstall = ''
     mkdir -p $tools/bin
@@ -90,7 +85,7 @@ buildGoModule (finalAttrs: {
   '';
 
   meta = {
-    homepage = "https://gitlab.com/nvidia/container-toolkit/container-toolkit";
+    homepage = "https://github.com/NVIDIA/nvidia-container-toolkit";
     description = "NVIDIA Container Toolkit";
     mainProgram = "nvidia-ctk";
     license = lib.licenses.asl20;
