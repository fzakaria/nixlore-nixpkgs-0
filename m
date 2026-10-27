From: "randomizedcoder" <dave.seddon.ca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/40] rocmPackages_10.rocthrust: init at 10.1
Date: Tue, 27 Oct 2026 04:26:09 +0000
Message-ID: <579518.patch.354a792e086f@nixpkgs.nixlore.dev>
In-Reply-To: <579518@nixpkgs.nixlore.dev>
References: <579518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579518/commits/354a792e086fb0952434f0d1e38f86170e79ab98
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update the rocmPackages.rocthrust copy from the previous commit to ROCm
10.1 and add it to the rocmPackages_10 scope. Source/version bump only.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/rocm-modules/10/default.nix           | 2 ++
 pkgs/development/rocm-modules/10/rocthrust/default.nix | 6 +++---
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/rocm-modules/10/default.nix b/pkgs/development/rocm-modules/10/default.nix
index 833cc3a3535f..42dbd21ab6a5 100644
--- a/pkgs/development/rocm-modules/10/default.nix
+++ b/pkgs/development/rocm-modules/10/default.nix
@@ -105,6 +105,8 @@ let
 
       rocprim = self.callPackage ./rocprim { };
 
+      rocthrust = self.callPackage ./rocthrust { };
+
       mscclpp = self.callPackage ../mscclpp { };
 
       rccl = self.callPackage ./rccl { };
diff --git a/pkgs/development/rocm-modules/10/rocthrust/default.nix b/pkgs/development/rocm-modules/10/rocthrust/default.nix
index 653498cb8565..8e3febeddccc 100644
--- a/pkgs/development/rocm-modules/10/rocthrust/default.nix
+++ b/pkgs/development/rocm-modules/10/rocthrust/default.nix
@@ -15,7 +15,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocthrust";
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
       "projects/rocthrust"
       "shared"
     ];
-    hash = "sha256-wHEgpmBZCYtvp+OyebrRyfoFz3WQyKWfHPrdzQVL8lY=";
+    hash = "sha256-VYIOMrJj+6fxuV3SkntYnPnCsyqAvLERlxrQQ5qzYJA=";
   };
   sourceRoot = "${finalAttrs.src.name}/projects/rocthrust";
 
