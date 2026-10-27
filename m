From: "randomizedcoder" <dave.seddon.ca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 45/65] rocmPackages_10.tensile: init at 10.1
Date: Tue, 27 Oct 2026 04:26:42 +0000
Message-ID: <579525.patch.a91ac4f8f826@nixpkgs.nixlore.dev>
In-Reply-To: <579525@nixpkgs.nixlore.dev>
References: <579525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579525/commits/a91ac4f8f826f8fe1d6191ff3e9f224214c85407
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update the rocmPackages.tensile copy from the previous commit to ROCm
10.1 and add it to the rocmPackages_10 scope. Source/version bump only.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/rocm-modules/10/default.nix         | 7 +++++++
 pkgs/development/rocm-modules/10/tensile/default.nix | 6 +++---
 2 files changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/rocm-modules/10/default.nix b/pkgs/development/rocm-modules/10/default.nix
index f5412ffe4775..4ed29774a59a 100644
--- a/pkgs/development/rocm-modules/10/default.nix
+++ b/pkgs/development/rocm-modules/10/default.nix
@@ -123,6 +123,13 @@ let
 
       hipfft = self.callPackage ./hipfft { };
 
+      tensile = pyPackages.callPackage ./tensile {
+        inherit (self)
+          rocmUpdateScript
+          clr
+          ;
+      };
+
       hipblas-common = self.callPackage ./hipblas-common { };
 
       hipblaslt = self.callPackage ./hipblaslt { };
diff --git a/pkgs/development/rocm-modules/10/tensile/default.nix b/pkgs/development/rocm-modules/10/tensile/default.nix
index ee84ccc4eabe..313729dee02d 100644
--- a/pkgs/development/rocm-modules/10/tensile/default.nix
+++ b/pkgs/development/rocm-modules/10/tensile/default.nix
@@ -18,18 +18,18 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "tensile";
-  version = "7.2.4";
+  version = "10.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocm-libraries";
-    tag = "rocm-${finalAttrs.version}";
+    tag = "therock-${finalAttrs.version}";
     sparseCheckout = [
       "shared/tensile"
       "shared"
     ];
-    hash = "sha256-sYudPiEPGeZLmf6+3XfQDZqRXiKgRsGPucApzYwlGV8=";
+    hash = "sha256-OJPndaRrXoWsqrEFYRRhU8qnivb1zLigFQ2McWqMMDk=";
   };
   sourceRoot = "${finalAttrs.src.name}/shared/tensile";
 
