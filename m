From: "randomizedcoder" <dave.seddon.ca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/61] rocmPackages_10.aqlprofile: init at 10.1
Date: Tue, 27 Oct 2026 04:26:17 +0000
Message-ID: <579524.patch.903e9ee43e90@nixpkgs.nixlore.dev>
In-Reply-To: <579524@nixpkgs.nixlore.dev>
References: <579524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579524/commits/903e9ee43e90c45d043e51380204f29299930138
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update the rocmPackages.aqlprofile copy from the previous commit to ROCm
10.1 and add it to the rocmPackages_10 scope. Source/version bump only.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/rocm-modules/10/aqlprofile/default.nix | 6 +++---
 pkgs/development/rocm-modules/10/default.nix            | 2 ++
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/rocm-modules/10/aqlprofile/default.nix b/pkgs/development/rocm-modules/10/aqlprofile/default.nix
index 85e2e1f93166..4aa78189704d 100644
--- a/pkgs/development/rocm-modules/10/aqlprofile/default.nix
+++ b/pkgs/development/rocm-modules/10/aqlprofile/default.nix
@@ -9,17 +9,17 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "aqlprofile";
-  version = "7.2.4";
+  version = "10.1";
 
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocm-systems";
-    tag = "rocm-${finalAttrs.version}";
+    tag = "therock-${finalAttrs.version}";
     sparseCheckout = [
       "projects/aqlprofile"
       "shared"
     ];
-    hash = "sha256-74HjB5Ughu17rSRx9mfCCsPJI4TVyXnT4aU7vIbm7ak=";
+    hash = "sha256-7yeEJoyShSCwy1MTCeArYBabh5qTVm5uZL8N74rvxPA=";
   };
   sourceRoot = "${finalAttrs.src.name}/projects/aqlprofile";
 
diff --git a/pkgs/development/rocm-modules/10/default.nix b/pkgs/development/rocm-modules/10/default.nix
index 6adebf4b7c68..853eb103d452 100644
--- a/pkgs/development/rocm-modules/10/default.nix
+++ b/pkgs/development/rocm-modules/10/default.nix
@@ -63,6 +63,8 @@ let
         inherit (self) rocmUpdateScript;
       };
 
+      aqlprofile = self.callPackage ./aqlprofile { };
+
       rocm-docs-core = python3Packages.callPackage ../rocm-docs-core { };
 
       hip-common = self.callPackage ./hip-common { };
