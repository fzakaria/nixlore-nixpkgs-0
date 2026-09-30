From: =?utf-8?q?Attila_Ol=C3=A1h?= <attila@dorn.haus>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opencv: fix build against CUDA 13.3+
Date: Wed, 30 Sep 2026 14:25:42 +0000
Message-ID: <568676.patch.7ae6d7ed6941@nixpkgs.nixlore.dev>
In-Reply-To: <568676@nixpkgs.nixlore.dev>
References: <568676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568676/commits/7ae6d7ed6941bdecce2989d392818dfdd42ac7aa
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/opencv/4.x.nix | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/opencv/4.x.nix b/pkgs/development/libraries/opencv/4.x.nix
index 63dc9ac1edb6..3bf32c63f31a 100644
--- a/pkgs/development/libraries/opencv/4.x.nix
+++ b/pkgs/development/libraries/opencv/4.x.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchurl,
   fetchFromGitHub,
-  fetchpatch,
+  fetchpatch2,
   cmake,
   pkg-config,
   unzip,
@@ -308,12 +308,20 @@ effectiveStdenv.mkDerivation {
     ]
     ++ optionals (cudaPackages.cudaAtLeast "13.2") [
       # Backport https://github.com/opencv/opencv_contrib/pull/4097
-      (fetchpatch {
-        name = "fix-cuda-13-2-compat";
-        url = "https://github.com/opencv/opencv_contrib/commit/f2854f4f5e7b67d4e073ea002ae0174d437e2962.patch";
+      (fetchpatch2 {
+        url = "https://github.com/opencv/opencv_contrib/commit/f2854f4f5e7b67d4e073ea002ae0174d437e2962.patch?full_index=1";
+        hash = "sha256-bvxauVyLtHmvTaTJnnoGLr5A97Qf7DF2buXkeynDxow=";
+        extraPrefix = "opencv_contrib/";
         stripLen = 2;
+      })
+    ]
+    ++ optionals (cudaPackages.cudaAtLeast "13.3") [
+      # Backport https://github.com/opencv/opencv_contrib/pull/4130
+      (fetchpatch2 {
+        url = "https://github.com/opencv/opencv_contrib/commit/054007b78c8288ef2fd040e77dc0cf2e45f70c15.patch?full_index=1";
+        hash = "sha256-CavwPNVW3CapGmh/8cDDfuA+ufDgxbNipVeSFp5+PDg=";
         extraPrefix = "opencv_contrib/";
-        hash = "sha256-nJqPT3gvqTTKFDR9uTFR/7gummlpz1Dw+UQ4EWPfqOA=";
+        stripLen = 2;
       })
     ]
   );
