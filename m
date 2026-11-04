From: =?utf-8?q?Attila_Ol=C3=A1h?= <attila@dorn.haus>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llama-cpp: 0.8.0 -> 0.9.0
Date: Wed, 04 Nov 2026 19:05:13 +0000
Message-ID: <583290.patch.93447c33faf5@nixpkgs.nixlore.dev>
In-Reply-To: <583290@nixpkgs.nixlore.dev>
References: <583290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583290/commits/93447c33faf58ec72d5e0f95eabba1aad1ed4bc9
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ggml-org/llama.cpp/compare/v0.8.0...v0.9.0
Assisted-by: OpenCode (GPT 6.1 Terra)
Co-Authored-By: Katsumi Takeuchi <contact@recutita.com>
---
 pkgs/by-name/ll/llama-cpp/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix
index 3365bb8aa2f9..7ed4a3e80992 100644
--- a/pkgs/by-name/ll/llama-cpp/package.nix
+++ b/pkgs/by-name/ll/llama-cpp/package.nix
@@ -102,7 +102,7 @@ let
 in
 effectiveStdenv.mkDerivation (finalAttrs: {
   pname = "llama-cpp";
-  version = "0.8.0";
+  version = "0.9.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -116,7 +116,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     owner = "ggml-org";
     repo = "llama.cpp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-WQAtD8Hos6fEtgPQId7nZiLGyP4asAMKJYEXZid1nqc=";
+    hash = "sha256-6LqtpfqTAbYUr/wPPBAM/dXHv3LDTg+1A81k/cFcAjY=";
   };
 
   nativeBuildInputs = [
@@ -259,6 +259,8 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     "test-arg-parser"
     "test-thread-safety"
     "test-llama-context-model"
+    # Tests convert_hf_to_gguf, which is not installed, and needs torch.
+    "test-conversion-fp8"
   ]
   # icpx DAZ/FTZ makes nlohmann treat 5e-324 as 0 and pass 0.0 to Python.
   ++ optionals syclSupport [
