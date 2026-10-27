From: "randomizedcoder" <dave.seddon.ca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/58] rocmPackages_10.hip-common: init at 10.1
Date: Tue, 27 Oct 2026 04:26:04 +0000
Message-ID: <579522.patch.f5d1623465ca@nixpkgs.nixlore.dev>
In-Reply-To: <579522@nixpkgs.nixlore.dev>
References: <579522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579522/commits/f5d1623465ca4ac6c5e104d120d0ae6e62f2d0b9
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update the rocmPackages.hip-common copy from the previous commit to ROCm
10.1 and add it to the rocmPackages_10 scope. Source/version bump only.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/rocm-modules/10/default.nix            | 2 ++
 pkgs/development/rocm-modules/10/hip-common/default.nix | 6 +++---
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/rocm-modules/10/default.nix b/pkgs/development/rocm-modules/10/default.nix
index b96aa6b235f1..63fd18ac140c 100644
--- a/pkgs/development/rocm-modules/10/default.nix
+++ b/pkgs/development/rocm-modules/10/default.nix
@@ -62,6 +62,8 @@ let
 
       rocm-docs-core = python3Packages.callPackage ../rocm-docs-core { };
 
+      hip-common = self.callPackage ./hip-common { };
+
       hipcc = self.callPackage ../hipcc { stdenv = origStdenv; };
       rocprofiler-register = self.callPackage ./rocprofiler-register {
         inherit (llvm) clang;
diff --git a/pkgs/development/rocm-modules/10/hip-common/default.nix b/pkgs/development/rocm-modules/10/hip-common/default.nix
index f2415ab549c3..c791e60f5b31 100644
--- a/pkgs/development/rocm-modules/10/hip-common/default.nix
+++ b/pkgs/development/rocm-modules/10/hip-common/default.nix
@@ -7,17 +7,17 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "hip-common";
-  version = "7.2.4";
+  version = "10.1";
 
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocm-systems";
-    tag = "rocm-${finalAttrs.version}";
+    tag = "therock-${finalAttrs.version}";
     sparseCheckout = [
       "projects/hip"
       "shared"
     ];
-    hash = "sha256-orfTXKjcZJ5E73cmXEyltZVYhCQo8FLExVHM3J/rqUM=";
+    hash = "sha256-MP92iAemtjBLt9hy4JJpud+UfT2xolfm7mtLknrU5EE=";
   };
   sourceRoot = "${finalAttrs.src.name}/projects/hip";
 
