From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opencv: allow configuring lapack support
Date: Thu, 18 Sep 2025 22:32:32 +0000
Message-ID: <444149.patch.4c13e8f19ead@nixpkgs.nixlore.dev>
In-Reply-To: <444149@nixpkgs.nixlore.dev>
References: <444149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444149/commits/4c13e8f19eaddefbf46389e65f772d2c16068aa6
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Connor Baker <ConnorBaker01@gmail.com>
---
 pkgs/development/libraries/opencv/4.x.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/opencv/4.x.nix b/pkgs/development/libraries/opencv/4.x.nix
index 26a49c1ae1af..10f6201f67ec 100644
--- a/pkgs/development/libraries/opencv/4.x.nix
+++ b/pkgs/development/libraries/opencv/4.x.nix
@@ -35,6 +35,7 @@
   eigen,
   enableBlas ? true,
   blas,
+  enableLapack ? !stdenv.hostPlatform.isDarwin,
   enableVA ? !stdenv.hostPlatform.isDarwin,
   libva,
   enableContrib ? true,
@@ -483,6 +484,7 @@ effectiveStdenv.mkDerivation {
     (cmakeBool "WITH_OPENJPEG" enableJPEG2000)
     (cmakeBool "WITH_JASPER" false) # OpenCV falls back to a vendored copy of Jasper when OpenJPEG is disabled
     (cmakeBool "WITH_TBB" enableTbb)
+    (cmakeBool "WITH_LAPACK" enableLapack)
 
     # CUDA options
     (cmakeBool "WITH_CUDA" enableCuda)
@@ -518,7 +520,6 @@ effectiveStdenv.mkDerivation {
   ]
   ++ optionals effectiveStdenv.hostPlatform.isDarwin [
     (cmakeBool "WITH_OPENCL" false)
-    (cmakeBool "WITH_LAPACK" false)
 
     # Disable unnecessary vendoring that's enabled by default only for Darwin.
     # Note that the opencvFlag feature flags listed above still take
