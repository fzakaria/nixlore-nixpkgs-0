From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maa-assistant-arknights: modernize
Date: Sat, 28 Nov 2026 21:11:38 +0000
Message-ID: <594719.patch.5f46260f6edd@nixpkgs.nixlore.dev>
In-Reply-To: <594719@nixpkgs.nixlore.dev>
References: <594719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594719/commits/5f46260f6eddc66e135cd9ad627ab030a6f2b09c
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 .../ma/maa-assistant-arknights/fastdeploy-ppocr.nix       | 5 ++++-
 pkgs/by-name/ma/maa-assistant-arknights/package.nix       | 8 ++++++--
 2 files changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/maa-assistant-arknights/fastdeploy-ppocr.nix b/pkgs/by-name/ma/maa-assistant-arknights/fastdeploy-ppocr.nix
index 16343ec424a5..8d831d73b133 100644
--- a/pkgs/by-name/ma/maa-assistant-arknights/fastdeploy-ppocr.nix
+++ b/pkgs/by-name/ma/maa-assistant-arknights/fastdeploy-ppocr.nix
@@ -18,6 +18,9 @@ effectiveStdenv.mkDerivation (finalAttrs: {
   pname = "fastdeploy-ppocr";
   version = "0-unstable-2023-10-09";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "MaaAssistantArknights";
     repo = "FastDeploy";
@@ -33,11 +36,11 @@ effectiveStdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     cmake
-    eigen
   ]
   ++ lib.optionals cudaSupport [ cudaPackages.cuda_nvcc ];
 
   buildInputs = [
+    eigen
     onnxruntime
     opencv
   ]
diff --git a/pkgs/by-name/ma/maa-assistant-arknights/package.nix b/pkgs/by-name/ma/maa-assistant-arknights/package.nix
index 14cc604059bc..28a72ffd7fe9 100644
--- a/pkgs/by-name/ma/maa-assistant-arknights/package.nix
+++ b/pkgs/by-name/ma/maa-assistant-arknights/package.nix
@@ -22,21 +22,24 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "maa-assistant-arknights" + lib.optionalString isBeta "-beta";
   version = if isBeta then sources.beta.version else sources.stable.version;
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "MaaAssistantArknights";
     repo = "MaaAssistantArknights";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = if isBeta then sources.beta.hash else sources.stable.hash;
   };
 
   nativeBuildInputs = [
-    asio
     cmake
     fastdeploy.cmake
   ]
   ++ lib.optionals cudaSupport [ cudaPackages.cuda_nvcc ];
 
   buildInputs = [
+    asio
     fastdeploy
     libcpr
     onnxruntime
@@ -80,6 +83,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Arknights assistant";
     homepage = "https://github.com/MaaAssistantArknights/MaaAssistantArknights";
+    changelog = "https://github.com/MaaAssistantArknights/MaaAssistantArknights/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [ Cryolitia ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
