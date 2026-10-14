From: "randomizedcoder dave.seddon.ca@gmail.com" <dave.seddon.ca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/36] rocmPackages.{rocdbgapi,rocr-debug-agent}: move to rocm-systems monorepo
Date: Wed, 14 Oct 2026 04:44:08 +0000
Message-ID: <573885.patch.e15ea47de8c0@nixpkgs.nixlore.dev>
In-Reply-To: <573885@nixpkgs.nixlore.dev>
References: <573885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573885/commits/e15ea47de8c0e96d38027560ea634bf572d826a2
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ROCdbgapi and rocr_debug_agent moved into the rocm-systems monorepo in
ROCm 10. Switch both to the sparse-checkout source (projects/<name> +
shared) at the therock-10.1 tag.

Assisted-by: Claude Code (Claude Opus 4.8, Claude Fable 5.1)
---
 .../development/rocm-modules/rocdbgapi/default.nix | 14 ++++++++++----
 .../rocm-modules/rocr-debug-agent/default.nix      | 14 ++++++++++----
 2 files changed, 20 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/rocm-modules/rocdbgapi/default.nix b/pkgs/development/rocm-modules/rocdbgapi/default.nix
index 8cceaa35137b..a6e5ac1ba717 100644
--- a/pkgs/development/rocm-modules/rocdbgapi/default.nix
+++ b/pkgs/development/rocm-modules/rocdbgapi/default.nix
@@ -47,7 +47,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocdbgapi";
-  version = "7.2.4";
+  version = "10.1.0";
 
   outputs = [
     "out"
@@ -60,10 +60,16 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchFromGitHub {
     owner = "ROCm";
-    repo = "ROCdbgapi";
-    tag = "rocm-${finalAttrs.version}";
-    hash = "sha256-KqvhwfIv8pbr8WbnfAKl71fg5yxbwYcpzZcGU9Htdkc=";
+    # ROCdbgapi lives in the rocm-systems monorepo since ROCm 10
+    repo = "rocm-systems";
+    tag = "therock-${lib.versions.majorMinor finalAttrs.version}";
+    sparseCheckout = [
+      "projects/rocdbgapi"
+      "shared"
+    ];
+    hash = "sha256-vadmzQL3Sqtbtf7vMKCN6jabBuxnugPHDJd2yDhVDTM=";
   };
+  sourceRoot = "${finalAttrs.src.name}/projects/rocdbgapi";
 
   nativeBuildInputs = [
     cmake
diff --git a/pkgs/development/rocm-modules/rocr-debug-agent/default.nix b/pkgs/development/rocm-modules/rocr-debug-agent/default.nix
index a153ff75e284..23ef89930668 100644
--- a/pkgs/development/rocm-modules/rocr-debug-agent/default.nix
+++ b/pkgs/development/rocm-modules/rocr-debug-agent/default.nix
@@ -12,14 +12,20 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocr-debug-agent";
-  version = "7.2.4";
+  version = "10.1.0";
 
   src = fetchFromGitHub {
     owner = "ROCm";
-    repo = "rocr_debug_agent";
-    tag = "rocm-${finalAttrs.version}";
-    hash = "sha256-w2Zg4kpuKy68DkVGsBTUsjRZoV/Y/Z3Q8s0oSIR3Ask=";
+    # rocr_debug_agent lives in the rocm-systems monorepo since ROCm 10
+    repo = "rocm-systems";
+    tag = "therock-${lib.versions.majorMinor finalAttrs.version}";
+    sparseCheckout = [
+      "projects/rocr-debug-agent"
+      "shared"
+    ];
+    hash = "sha256-WpBG1ogF161EM3tgXnVGstyDBdCmTXQPUPnkZF1eF3A=";
   };
+  sourceRoot = "${finalAttrs.src.name}/projects/rocr-debug-agent";
 
   nativeBuildInputs = [
     cmake
