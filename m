From: "randomizedcoder" <dave.seddon.ca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/43] rocmPackages_10.hipify: init at 10.1
Date: Tue, 27 Oct 2026 04:25:57 +0000
Message-ID: <579519.patch.42f9decb7538@nixpkgs.nixlore.dev>
In-Reply-To: <579519@nixpkgs.nixlore.dev>
References: <579519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579519/commits/42f9decb75382dcbb9b96dd47e671f12e85663a3
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update the rocmPackages.hipify copy from the previous commit to ROCm
10.1 and add it to the rocmPackages_10 scope. Source/version bump only.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/rocm-modules/10/default.nix        | 4 ++++
 pkgs/development/rocm-modules/10/hipify/default.nix | 6 +++---
 2 files changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/rocm-modules/10/default.nix b/pkgs/development/rocm-modules/10/default.nix
index 75f32e901a18..3356c1c61fdf 100644
--- a/pkgs/development/rocm-modules/10/default.nix
+++ b/pkgs/development/rocm-modules/10/default.nix
@@ -68,6 +68,10 @@ let
 
       # Replaces hip, opencl-runtime, and rocclr
       clr = self.callPackage ./clr { };
+
+      hipify = self.callPackage ./hipify {
+        stdenv = origStdenv;
+      };
       rocprofiler-register = self.callPackage ./rocprofiler-register {
         inherit (llvm) clang;
       };
diff --git a/pkgs/development/rocm-modules/10/hipify/default.nix b/pkgs/development/rocm-modules/10/hipify/default.nix
index b121f0859dce..5f35a82d79f4 100644
--- a/pkgs/development/rocm-modules/10/hipify/default.nix
+++ b/pkgs/development/rocm-modules/10/hipify/default.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "hipify";
-  version = "7.2.4";
+  version = "10.1";
 
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "HIPIFY";
-    tag = "rocm-${finalAttrs.version}";
-    hash = "sha256-LC0lnYetV7RPVw92zew6za6bDH4zmnERXUM4MVaRVtc=";
+    tag = "therock-${finalAttrs.version}";
+    hash = "sha256-Ayw+jfXmeK9XDy1C+cmalTIDStvr6kGY2n78x5b2KYk=";
   };
 
   strictDeps = true;
