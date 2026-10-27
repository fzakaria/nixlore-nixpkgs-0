From: "randomizedcoder" <dave.seddon.ca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/65] rocmPackages_10.rocminfo: init at 10.1
Date: Tue, 27 Oct 2026 04:26:10 +0000
Message-ID: <579525.patch.8f99c38ef13b@nixpkgs.nixlore.dev>
In-Reply-To: <579525@nixpkgs.nixlore.dev>
References: <579525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579525/commits/8f99c38ef13b2d2c24838892cc3d92ee269ff807
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update the rocmPackages.rocminfo copy from the previous commit to ROCm
10.1 and add it to the rocmPackages_10 scope. Source/version bump only.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/rocm-modules/10/default.nix          | 2 ++
 pkgs/development/rocm-modules/10/rocminfo/default.nix | 6 +++---
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/rocm-modules/10/default.nix b/pkgs/development/rocm-modules/10/default.nix
index 16120eabf283..834bdb6efef8 100644
--- a/pkgs/development/rocm-modules/10/default.nix
+++ b/pkgs/development/rocm-modules/10/default.nix
@@ -49,6 +49,8 @@ let
 
       rocm-comgr = self.callPackage ./rocm-comgr { };
 
+      rocminfo = self.callPackage ./rocminfo { stdenv = origStdenv; };
+
       rocm-docs-core = python3Packages.callPackage ../rocm-docs-core { };
 
       hipcc = self.callPackage ../hipcc { stdenv = origStdenv; };
diff --git a/pkgs/development/rocm-modules/10/rocminfo/default.nix b/pkgs/development/rocm-modules/10/rocminfo/default.nix
index 1cfbe4ddc9b7..2da6d54f403d 100644
--- a/pkgs/development/rocm-modules/10/rocminfo/default.nix
+++ b/pkgs/development/rocm-modules/10/rocminfo/default.nix
@@ -12,18 +12,18 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "7.2.4";
+  version = "10.1";
   pname = "rocminfo";
 
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocm-systems";
-    tag = "rocm-${finalAttrs.version}";
+    tag = "therock-${finalAttrs.version}";
     sparseCheckout = [
       "projects/rocminfo"
       "shared"
     ];
-    hash = "sha256-0esRBEXVibC2uzyonpc0ABNNHQ2NAWZrBmmg6p1zP0c=";
+    hash = "sha256-oK9fUtHb2qvFTpQ/9KE6LfiopDUvoreApZtsDb9aGvA=";
   };
   sourceRoot = "${finalAttrs.src.name}/projects/rocminfo";
 
