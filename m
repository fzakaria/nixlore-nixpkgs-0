From: "randomizedcoder" <dave.seddon.ca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/78] rocmPackages_10.hiprand: init at 10.1
Date: Tue, 27 Oct 2026 04:26:42 +0000
Message-ID: <579527.patch.5f86719fddb6@nixpkgs.nixlore.dev>
In-Reply-To: <579527@nixpkgs.nixlore.dev>
References: <579527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579527/commits/5f86719fddb6660dac9307a57e9ef42c6ad2bd58
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update the rocmPackages.hiprand copy from the previous commit to ROCm
10.1 and add it to the rocmPackages_10 scope. Source/version bump only.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/rocm-modules/10/default.nix         | 2 ++
 pkgs/development/rocm-modules/10/hiprand/default.nix | 6 +++---
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/rocm-modules/10/default.nix b/pkgs/development/rocm-modules/10/default.nix
index 9c26f7c00d75..6474b4cb9666 100644
--- a/pkgs/development/rocm-modules/10/default.nix
+++ b/pkgs/development/rocm-modules/10/default.nix
@@ -109,6 +109,8 @@ let
 
       rocrand = self.callPackage ./rocrand { };
 
+      hiprand = self.callPackage ./hiprand { };
+
       mscclpp = self.callPackage ../mscclpp { };
 
       rccl = self.callPackage ./rccl { };
diff --git a/pkgs/development/rocm-modules/10/hiprand/default.nix b/pkgs/development/rocm-modules/10/hiprand/default.nix
index 5e0fd0812ada..663cd52383aa 100644
--- a/pkgs/development/rocm-modules/10/hiprand/default.nix
+++ b/pkgs/development/rocm-modules/10/hiprand/default.nix
@@ -14,7 +14,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "hiprand";
-  version = "7.2.4";
+  version = "10.1";
 
   outputs = [
     "out"
@@ -26,12 +26,12 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocm-libraries";
-    tag = "rocm-${finalAttrs.version}";
+    tag = "therock-${finalAttrs.version}";
     sparseCheckout = [
       "projects/hiprand"
       "shared"
     ];
-    hash = "sha256-bjcwjN1dNukhoDAbiSpATlK6dtAwM8bOJTe3IjhdwwY=";
+    hash = "sha256-ocVmceoelvCbg95F+z02wbSi+M/Wm4nFolrlpqKIhlk=";
   };
   sourceRoot = "${finalAttrs.src.name}/projects/hiprand";
 
