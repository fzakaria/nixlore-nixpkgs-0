From: "randomizedcoder" <dave.seddon.ca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/67] rocmPackages_10.hipcub: init at 10.1
Date: Tue, 27 Oct 2026 04:26:37 +0000
Message-ID: <579526.patch.d4cd77833ea5@nixpkgs.nixlore.dev>
In-Reply-To: <579526@nixpkgs.nixlore.dev>
References: <579526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579526/commits/d4cd77833ea581175be2890beb18fe3e6a9e9e41
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update the rocmPackages.hipcub copy from the previous commit to ROCm
10.1 and add it to the rocmPackages_10 scope. Source/version bump only.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/rocm-modules/10/default.nix        | 2 ++
 pkgs/development/rocm-modules/10/hipcub/default.nix | 6 +++---
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/rocm-modules/10/default.nix b/pkgs/development/rocm-modules/10/default.nix
index 42dbd21ab6a5..9c5f6626b719 100644
--- a/pkgs/development/rocm-modules/10/default.nix
+++ b/pkgs/development/rocm-modules/10/default.nix
@@ -113,6 +113,8 @@ let
 
       rocshmem = self.callPackage ./rocshmem { };
 
+      hipcub = self.callPackage ./hipcub { };
+
       half = self.callPackage ./half { };
 
       # Even if config.rocmSupport is false we need rocmSupport true
diff --git a/pkgs/development/rocm-modules/10/hipcub/default.nix b/pkgs/development/rocm-modules/10/hipcub/default.nix
index a775d81509a1..257a52b65508 100644
--- a/pkgs/development/rocm-modules/10/hipcub/default.nix
+++ b/pkgs/development/rocm-modules/10/hipcub/default.nix
@@ -17,7 +17,7 @@
 # CUB can also be used as a backend instead of rocPRIM.
 stdenv.mkDerivation (finalAttrs: {
   pname = "hipcub";
-  version = "7.2.4";
+  version = "10.1";
 
   outputs = [
     "out"
@@ -32,12 +32,12 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocm-libraries";
-    tag = "rocm-${finalAttrs.version}";
+    tag = "therock-${finalAttrs.version}";
     sparseCheckout = [
       "projects/hipcub"
       "shared"
     ];
-    hash = "sha256-geO6LS1osKAlmVRtiZ6keqFHsJccyB7pRZdWPEkue2M=";
+    hash = "sha256-66uC/CxNSXoHWo9uSbrYfqZkchr7zHVLrwbsfZoYtUQ=";
   };
   sourceRoot = "${finalAttrs.src.name}/projects/hipcub";
 
