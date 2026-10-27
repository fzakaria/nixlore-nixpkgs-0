From: "randomizedcoder" <dave.seddon.ca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/43] rocmPackages_10.rocrand: init at 10.1
Date: Tue, 27 Oct 2026 04:26:15 +0000
Message-ID: <579519.patch.5eef68b796ed@nixpkgs.nixlore.dev>
In-Reply-To: <579519@nixpkgs.nixlore.dev>
References: <579519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579519/commits/5eef68b796ed6041a12980de0da1681564a7c1bc
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update the rocmPackages.rocrand copy from the previous commit to ROCm
10.1 and add it to the rocmPackages_10 scope. Source/version bump only.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/rocm-modules/10/default.nix         | 2 ++
 pkgs/development/rocm-modules/10/rocrand/default.nix | 6 +++---
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/rocm-modules/10/default.nix b/pkgs/development/rocm-modules/10/default.nix
index 9c5f6626b719..9c26f7c00d75 100644
--- a/pkgs/development/rocm-modules/10/default.nix
+++ b/pkgs/development/rocm-modules/10/default.nix
@@ -107,6 +107,8 @@ let
 
       rocthrust = self.callPackage ./rocthrust { };
 
+      rocrand = self.callPackage ./rocrand { };
+
       mscclpp = self.callPackage ../mscclpp { };
 
       rccl = self.callPackage ./rccl { };
diff --git a/pkgs/development/rocm-modules/10/rocrand/default.nix b/pkgs/development/rocm-modules/10/rocrand/default.nix
index cefff33fafd6..412b24ff7ce1 100644
--- a/pkgs/development/rocm-modules/10/rocrand/default.nix
+++ b/pkgs/development/rocm-modules/10/rocrand/default.nix
@@ -15,7 +15,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocrand${clr.gpuArchSuffix}";
-  version = "7.2.4";
+  version = "10.1";
 
   outputs = [
     "out"
@@ -30,12 +30,12 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocm-libraries";
-    tag = "rocm-${finalAttrs.version}";
+    tag = "therock-${finalAttrs.version}";
     sparseCheckout = [
       "projects/rocrand"
       "shared"
     ];
-    hash = "sha256-tl++h7LSEXf0jWe007+RIRwYHdB6TKPDpzipj1Emew8=";
+    hash = "sha256-vBNKXBOfBi+f9VaxZWaka/phgidi/lGOow+aSjBpy+4=";
   };
   sourceRoot = "${finalAttrs.src.name}/projects/rocrand";
 
