From: "randomizedcoder" <dave.seddon.ca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/32] rocmPackages_10.rocm-smi: init at 10.1
Date: Tue, 27 Oct 2026 04:25:46 +0000
Message-ID: <579517.patch.73518dd3c459@nixpkgs.nixlore.dev>
In-Reply-To: <579517@nixpkgs.nixlore.dev>
References: <579517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579517/commits/73518dd3c45939c7a5c505426e237cff5d2fd0ef
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update the rocmPackages.rocm-smi copy from the previous commit to ROCm
10.1 and add it to the rocmPackages_10 scope. Source/version bump only.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/rocm-modules/10/default.nix          | 4 ++++
 pkgs/development/rocm-modules/10/rocm-smi/default.nix | 6 +++---
 2 files changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/rocm-modules/10/default.nix b/pkgs/development/rocm-modules/10/default.nix
index 486046756902..b96aa6b235f1 100644
--- a/pkgs/development/rocm-modules/10/default.nix
+++ b/pkgs/development/rocm-modules/10/default.nix
@@ -56,6 +56,10 @@ let
         inherit (self) rocmUpdateScript;
       };
 
+      rocm-smi = pyPackages.callPackage ./rocm-smi {
+        inherit (self) rocmUpdateScript;
+      };
+
       rocm-docs-core = python3Packages.callPackage ../rocm-docs-core { };
 
       hipcc = self.callPackage ../hipcc { stdenv = origStdenv; };
diff --git a/pkgs/development/rocm-modules/10/rocm-smi/default.nix b/pkgs/development/rocm-modules/10/rocm-smi/default.nix
index ad5309419916..35fc58c037bf 100644
--- a/pkgs/development/rocm-modules/10/rocm-smi/default.nix
+++ b/pkgs/development/rocm-modules/10/rocm-smi/default.nix
@@ -11,17 +11,17 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocm-smi";
-  version = "7.2.4";
+  version = "10.1";
 
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocm-systems";
-    tag = "rocm-${finalAttrs.version}";
+    tag = "therock-${finalAttrs.version}";
     sparseCheckout = [
       "projects/rocm-smi-lib"
       "shared"
     ];
-    hash = "sha256-Si8SbeVKUBtqk6h2QJ9ssQV68bLq6TvESrYXJuArHd8=";
+    hash = "sha256-t5yMLdDaylgdhreVzWBmhY5rFvNSGRs3v2bZcRQyqI0=";
   };
   sourceRoot = "${finalAttrs.src.name}/projects/rocm-smi-lib";
 
