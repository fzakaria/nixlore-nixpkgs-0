From: "randomizedcoder" <dave.seddon.ca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/43] rocmPackages_10.rocprim: init at 10.1
Date: Tue, 27 Oct 2026 04:26:12 +0000
Message-ID: <579519.patch.f0aa5c341af2@nixpkgs.nixlore.dev>
In-Reply-To: <579519@nixpkgs.nixlore.dev>
References: <579519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579519/commits/f0aa5c341af2bd7a7932730390f35d33026644ad
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update the rocmPackages.rocprim copy from the previous commit to ROCm
10.1 and add it to the rocmPackages_10 scope. Source/version bump only.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/rocm-modules/10/default.nix         | 2 ++
 pkgs/development/rocm-modules/10/rocprim/default.nix | 6 +++---
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/rocm-modules/10/default.nix b/pkgs/development/rocm-modules/10/default.nix
index ca6fa75dbb7f..833cc3a3535f 100644
--- a/pkgs/development/rocm-modules/10/default.nix
+++ b/pkgs/development/rocm-modules/10/default.nix
@@ -103,6 +103,8 @@ let
 
       rocr-debug-agent = self.callPackage ./rocr-debug-agent { };
 
+      rocprim = self.callPackage ./rocprim { };
+
       mscclpp = self.callPackage ../mscclpp { };
 
       rccl = self.callPackage ./rccl { };
diff --git a/pkgs/development/rocm-modules/10/rocprim/default.nix b/pkgs/development/rocm-modules/10/rocprim/default.nix
index 577cbfb86201..07bf5ac9dcd2 100644
--- a/pkgs/development/rocm-modules/10/rocprim/default.nix
+++ b/pkgs/development/rocm-modules/10/rocprim/default.nix
@@ -15,7 +15,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocprim";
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
       "projects/rocprim"
       "shared"
     ];
-    hash = "sha256-e0mZ27OXyblcnXQGv2ex/CvWx9smw6nBbHZIijj7lP8=";
+    hash = "sha256-ObSLanTmi2Utv7kWM7hjnVzmNU2e4P23SB3+7Z3qO0o=";
   };
   sourceRoot = "${finalAttrs.src.name}/projects/rocprim";
 
