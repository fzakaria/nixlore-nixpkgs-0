From: "randomizedcoder" <dave.seddon.ca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/32] rocmPackages_10.rocm-cmake: init at 10.1
Date: Tue, 27 Oct 2026 04:25:40 +0000
Message-ID: <579517.patch.f9321dbab48b@nixpkgs.nixlore.dev>
In-Reply-To: <579517@nixpkgs.nixlore.dev>
References: <579517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579517/commits/f9321dbab48bde03e0cd7292bd3cc0f6bb355a9b
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update the rocmPackages.rocm-cmake copy from the previous commit to ROCm
10.1 and add it to the rocmPackages_10 scope. Source/version bump only.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/rocm-modules/10/default.nix            | 2 ++
 pkgs/development/rocm-modules/10/rocm-cmake/default.nix | 6 +++---
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/rocm-modules/10/default.nix b/pkgs/development/rocm-modules/10/default.nix
index 03cf5ad7aa6d..0b51f8101a9f 100644
--- a/pkgs/development/rocm-modules/10/default.nix
+++ b/pkgs/development/rocm-modules/10/default.nix
@@ -39,6 +39,8 @@ let
 
       rocm-core = self.callPackage ./rocm-core { stdenv = origStdenv; };
 
+      rocm-cmake = self.callPackage ./rocm-cmake { stdenv = origStdenv; };
+
       rocm-device-libs = self.callPackage ./rocm-device-libs { };
 
       rocm-docs-core = python3Packages.callPackage ../rocm-docs-core { };
diff --git a/pkgs/development/rocm-modules/10/rocm-cmake/default.nix b/pkgs/development/rocm-modules/10/rocm-cmake/default.nix
index dac12d5d0fcc..1c0a5e4e7a22 100644
--- a/pkgs/development/rocm-modules/10/rocm-cmake/default.nix
+++ b/pkgs/development/rocm-modules/10/rocm-cmake/default.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocm-cmake";
-  version = "7.2.4";
+  version = "10.1";
 
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocm-cmake";
-    tag = "rocm-${finalAttrs.version}";
-    hash = "sha256-gY6jzIIN1pSXGbCMN6y35Q/VJgbIqWDRjD8aI/fc1L0=";
+    tag = "therock-${finalAttrs.version}";
+    hash = "sha256-im6UO0crO0Jc27zkTsdvJYPHit8IGlw/vDPGrmP1XqY=";
   };
 
   nativeBuildInputs = [ cmake ];
