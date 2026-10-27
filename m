From: "randomizedcoder" <dave.seddon.ca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 42/61] rocmPackages_10.hipblas-common: init at 10.1
Date: Tue, 27 Oct 2026 04:26:36 +0000
Message-ID: <579524.patch.03b7e958dd9c@nixpkgs.nixlore.dev>
In-Reply-To: <579524@nixpkgs.nixlore.dev>
References: <579524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579524/commits/03b7e958dd9cc6ce3f7184c3630e4c9611907a7a
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update the rocmPackages.hipblas-common copy from the previous commit to
ROCm 10.1 and add it to the rocmPackages_10 scope. Source/version bump
only.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/rocm-modules/10/default.nix                | 2 ++
 pkgs/development/rocm-modules/10/hipblas-common/default.nix | 6 +++---
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/rocm-modules/10/default.nix b/pkgs/development/rocm-modules/10/default.nix
index 759abf2f3308..2b5214bc6e4e 100644
--- a/pkgs/development/rocm-modules/10/default.nix
+++ b/pkgs/development/rocm-modules/10/default.nix
@@ -123,6 +123,8 @@ let
 
       hipfft = self.callPackage ./hipfft { };
 
+      hipblas-common = self.callPackage ./hipblas-common { };
+
       half = self.callPackage ./half { };
 
       # Even if config.rocmSupport is false we need rocmSupport true
diff --git a/pkgs/development/rocm-modules/10/hipblas-common/default.nix b/pkgs/development/rocm-modules/10/hipblas-common/default.nix
index 6ddc7c8e258a..620be6f63942 100644
--- a/pkgs/development/rocm-modules/10/hipblas-common/default.nix
+++ b/pkgs/development/rocm-modules/10/hipblas-common/default.nix
@@ -8,17 +8,17 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "hipblas-common";
-  version = "7.2.4";
+  version = "10.1";
 
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocm-libraries";
-    tag = "rocm-${finalAttrs.version}";
+    tag = "therock-${finalAttrs.version}";
     sparseCheckout = [
       "projects/hipblas-common"
       "shared"
     ];
-    hash = "sha256-83LgS4I1fMSaNtWdVFf1qhYRMT7a9jVzO3XpUzEipXg=";
+    hash = "sha256-2sUJqcy/LSfKOvY1IBzlxmbKZImMxf6YGA+qQml8DLc=";
   };
   sourceRoot = "${finalAttrs.src.name}/projects/hipblas-common";
 
