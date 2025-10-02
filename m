From: "FlameFlag" <57304299+FlameFlag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] whisper-cpp: 1.7.6 -> 1.8.0
Date: Thu, 02 Oct 2025 03:09:14 +0000
Message-ID: <447887.patch.5e281742a547@nixpkgs.nixlore.dev>
In-Reply-To: <447887@nixpkgs.nixlore.dev>
References: <447887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447887/commits/5e281742a547ac9416823b8b776c27f33cd4b12b
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/ggml-org/whisper.cpp/releases/tag/v1.8.0
Diff: https://github.com/ggml-org/whisper.cpp/compare/v1.7.6...v1.8.0
---
 pkgs/by-name/wh/whisper-cpp/package.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/wh/whisper-cpp/package.nix b/pkgs/by-name/wh/whisper-cpp/package.nix
index 95d31ad3b662..12a2ad28de86 100644
--- a/pkgs/by-name/wh/whisper-cpp/package.nix
+++ b/pkgs/by-name/wh/whisper-cpp/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   cmake,
   git,
-  apple-sdk_11,
+  apple-sdk_13,
   ninja,
   fetchFromGitHub,
   SDL2,
@@ -47,7 +47,7 @@ let
     optionals
     ;
 
-  darwinBuildInputs = [ apple-sdk_11 ];
+  darwinBuildInputs = [ apple-sdk_13 ];
 
   cudaBuildInputs = with cudaPackages; [
     cuda_cccl # <nv/target>
@@ -73,13 +73,13 @@ let
 in
 effectiveStdenv.mkDerivation (finalAttrs: {
   pname = "whisper-cpp";
-  version = "1.7.6";
+  version = "1.8.0";
 
   src = fetchFromGitHub {
     owner = "ggml-org";
     repo = "whisper.cpp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-dppBhiCS4C3ELw/Ckx5W0KOMUvOHUiisdZvkS7gkxj4=";
+    hash = "sha256-6mEBhxZNAXu+Ya/jbI0G0tb6Wf5Wqz4KxPEZSrfsgv8=";
   };
 
   # The upstream download script tries to download the models to the
@@ -183,7 +183,6 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.mit;
     mainProgram = "whisper-cli";
     platforms = lib.platforms.all;
-    broken = coreMLSupport;
     badPlatforms = optionals cudaSupport lib.platforms.darwin;
     maintainers = with lib.maintainers; [
       dit7ya
