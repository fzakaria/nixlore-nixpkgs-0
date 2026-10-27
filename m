From: "randomizedcoder" <dave.seddon.ca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/59] rocmPackages_10.roctracer: init at 10.1
Date: Tue, 27 Oct 2026 04:26:08 +0000
Message-ID: <579523.patch.609ecd02b330@nixpkgs.nixlore.dev>
In-Reply-To: <579523@nixpkgs.nixlore.dev>
References: <579523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579523/commits/609ecd02b3306d69a5955f65c1b3cb14ba2c3350
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update the rocmPackages.roctracer copy from the previous commit to ROCm
10.1 and add it to the rocmPackages_10 scope. Source/version bump only.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/rocm-modules/10/default.nix           | 2 ++
 pkgs/development/rocm-modules/10/roctracer/default.nix | 6 +++---
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/rocm-modules/10/default.nix b/pkgs/development/rocm-modules/10/default.nix
index 63fd18ac140c..f8da269205ae 100644
--- a/pkgs/development/rocm-modules/10/default.nix
+++ b/pkgs/development/rocm-modules/10/default.nix
@@ -68,6 +68,8 @@ let
       rocprofiler-register = self.callPackage ./rocprofiler-register {
         inherit (llvm) clang;
       };
+
+      roctracer = self.callPackage ./roctracer { };
     }
   );
 in
diff --git a/pkgs/development/rocm-modules/10/roctracer/default.nix b/pkgs/development/rocm-modules/10/roctracer/default.nix
index 6cc979eb3648..0fd5b25342c3 100644
--- a/pkgs/development/rocm-modules/10/roctracer/default.nix
+++ b/pkgs/development/rocm-modules/10/roctracer/default.nix
@@ -19,7 +19,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "roctracer";
-  version = "7.2.4";
+  version = "10.1";
 
   outputs = [
     "out"
@@ -34,12 +34,12 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocm-systems";
-    tag = "rocm-${finalAttrs.version}";
+    tag = "therock-${finalAttrs.version}";
     sparseCheckout = [
       "projects/roctracer"
       "shared"
     ];
-    hash = "sha256-Ps9b/MMdxXthGV96ZDg0kZGPdmn7Sy5if1a/Fjx2fEE=";
+    hash = "sha256-1pXWl8yUlfw5C3PFhrLxXPwHxscu1+AHx+lEqhl59vk=";
   };
   sourceRoot = "${finalAttrs.src.name}/projects/roctracer";
 
