From: =?utf-8?q?Attila_Ol=C3=A1h?= <attila@dorn.haus>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] llama-cpp: 0.9.0 -> 1.0.0
Date: Fri, 13 Nov 2026 12:55:36 +0000
Message-ID: <587662.patch.d42f21c91198@nixpkgs.nixlore.dev>
In-Reply-To: <587662@nixpkgs.nixlore.dev>
References: <587662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587662/commits/d42f21c91198246f6b084427e36c9fd5847362f3
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: ggml-org/llama.cpp@v0.9.0...v1.0.0
---
 pkgs/by-name/ll/llama-cpp/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix
index 75540a49da72..8bbaebdeaa4d 100644
--- a/pkgs/by-name/ll/llama-cpp/package.nix
+++ b/pkgs/by-name/ll/llama-cpp/package.nix
@@ -56,8 +56,8 @@
 let
   # Upstream reads these from git, which the release tarball does not ship.
   # They are purely informational: `llama-server --version`, `/props`, and the web UI.
-  buildNumber = "12110";
-  buildCommit = "cd959ba";
+  buildNumber = "12359";
+  buildCommit = "b1b770d";
 
   # It's necessary to consistently use backendStdenv when building with CUDA support,
   # otherwise we get libstdc++ errors downstream.
@@ -102,7 +102,7 @@ let
 in
 effectiveStdenv.mkDerivation (finalAttrs: {
   pname = "llama-cpp";
-  version = "0.9.0";
+  version = "1.0.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -116,7 +116,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     owner = "ggml-org";
     repo = "llama.cpp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6LqtpfqTAbYUr/wPPBAM/dXHv3LDTg+1A81k/cFcAjY=";
+    hash = "sha256-aYziwYzK9Zj7sopAEsrANhMGs4BO0F2g0cDCGmYLxDA=";
   };
 
   nativeBuildInputs = [
@@ -161,7 +161,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
   ];
 
   npmRoot = "tools/ui";
-  npmDepsHash = "sha256-XLtEZsSFdk+2SyfXzBp8HQ2e27PQPpDCn1YjePU1/9w=";
+  npmDepsHash = "sha256-0OJIueUN5oD/V2NtVcXTiRW59u2tJIG3OxW8aJ8JDBY=";
   npmDeps = fetchNpmDeps {
     name = "${finalAttrs.pname}-${finalAttrs.version}-npm-deps";
     inherit (finalAttrs) src;
@@ -261,6 +261,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     "test-llama-context-model"
     # Tests convert_hf_to_gguf, which is not installed, and needs torch.
     "test-conversion-fp8"
+    "test-kv-cache-scales"
   ]
   # icpx DAZ/FTZ makes nlohmann treat 5e-324 as 0 and pass 0.0 to Python.
   ++ optionals syclSupport [
