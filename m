From: "randomizedcoder" <dave.seddon.ca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/32] rocmPackages_10.rocdbgapi: init at 10.1
Date: Tue, 27 Oct 2026 04:25:56 +0000
Message-ID: <579517.patch.8028af87fdf2@nixpkgs.nixlore.dev>
In-Reply-To: <579517@nixpkgs.nixlore.dev>
References: <579517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579517/commits/8028af87fdf20933e8d6a262f21016d31cd7cc69
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update the rocmPackages.rocdbgapi copy from the previous commit to ROCm
10.1 and add it to the rocmPackages_10 scope.

From "rocmPackages.{rocdbgapi,rocr-debug-agent}: move to rocm-systems
monorepo":

ROCdbgapi and rocr_debug_agent moved into the rocm-systems monorepo in
ROCm 10. Switch both to the sparse-checkout source (projects/<name> +
shared) at the therock-10.1 tag.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/rocm-modules/10/default.nix       |  2 ++
 .../rocm-modules/10/rocdbgapi/default.nix          | 14 ++++++++++----
 2 files changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/rocm-modules/10/default.nix b/pkgs/development/rocm-modules/10/default.nix
index a11712cb371a..76ea49641bb1 100644
--- a/pkgs/development/rocm-modules/10/default.nix
+++ b/pkgs/development/rocm-modules/10/default.nix
@@ -90,6 +90,8 @@ let
 
       roctracer = self.callPackage ./roctracer { };
 
+      rocdbgapi = self.callPackage ./rocdbgapi { };
+
       mscclpp = self.callPackage ../mscclpp { };
 
       half = self.callPackage ./half { };
diff --git a/pkgs/development/rocm-modules/10/rocdbgapi/default.nix b/pkgs/development/rocm-modules/10/rocdbgapi/default.nix
index 8cceaa35137b..c0014ac9a364 100644
--- a/pkgs/development/rocm-modules/10/rocdbgapi/default.nix
+++ b/pkgs/development/rocm-modules/10/rocdbgapi/default.nix
@@ -47,7 +47,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocdbgapi";
-  version = "7.2.4";
+  version = "10.1";
 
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
+    tag = "therock-${finalAttrs.version}";
+    sparseCheckout = [
+      "projects/rocdbgapi"
+      "shared"
+    ];
+    hash = "sha256-vadmzQL3Sqtbtf7vMKCN6jabBuxnugPHDJd2yDhVDTM=";
   };
+  sourceRoot = "${finalAttrs.src.name}/projects/rocdbgapi";
 
   nativeBuildInputs = [
     cmake
