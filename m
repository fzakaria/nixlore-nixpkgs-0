From: "randomizedcoder" <dave.seddon.ca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/58] rocmPackages_10.hipfft: init at 10.1
Date: Tue, 27 Oct 2026 04:26:28 +0000
Message-ID: <579522.patch.a05b61528243@nixpkgs.nixlore.dev>
In-Reply-To: <579522@nixpkgs.nixlore.dev>
References: <579522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579522/commits/a05b61528243b2611d7a8b4a357520ae4a463d0c
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update the rocmPackages.hipfft copy from the previous commit to ROCm
10.1 and add it to the rocmPackages_10 scope. Source/version bump only.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/rocm-modules/10/default.nix        | 2 ++
 pkgs/development/rocm-modules/10/hipfft/default.nix | 6 +++---
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/rocm-modules/10/default.nix b/pkgs/development/rocm-modules/10/default.nix
index cddfb9078d17..759abf2f3308 100644
--- a/pkgs/development/rocm-modules/10/default.nix
+++ b/pkgs/development/rocm-modules/10/default.nix
@@ -121,6 +121,8 @@ let
 
       hipcub = self.callPackage ./hipcub { };
 
+      hipfft = self.callPackage ./hipfft { };
+
       half = self.callPackage ./half { };
 
       # Even if config.rocmSupport is false we need rocmSupport true
diff --git a/pkgs/development/rocm-modules/10/hipfft/default.nix b/pkgs/development/rocm-modules/10/hipfft/default.nix
index 62c98375d029..0d7d6b75b078 100644
--- a/pkgs/development/rocm-modules/10/hipfft/default.nix
+++ b/pkgs/development/rocm-modules/10/hipfft/default.nix
@@ -21,7 +21,7 @@
 # Can also use cuFFT
 stdenv.mkDerivation (finalAttrs: {
   pname = "hipfft";
-  version = "7.2.4";
+  version = "10.1";
 
   outputs = [
     "out"
@@ -39,13 +39,13 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocm-libraries";
-    tag = "rocm-${finalAttrs.version}";
+    tag = "therock-${finalAttrs.version}";
     sparseCheckout = [
       "projects/hipfft"
       "shared"
     ];
     fetchSubmodules = true;
-    hash = "sha256-EtxZuxBPx6trTN9iC7uri2+UR0Eolp919Ry4U1PEqNA=";
+    hash = "sha256-QTcdNpA/xEH99DZ6rlhMGWUVpc0aitve4lKlhNiF0OM=";
   };
   sourceRoot = "${finalAttrs.src.name}/projects/hipfft";
 
