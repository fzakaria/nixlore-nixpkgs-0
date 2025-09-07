From: "Mauricio Collares" <mauricio@collares.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] sage: import cython and rpy2 update patches
Date: Sun, 07 Sep 2025 20:03:45 +0000
Message-ID: <441027.patch.ac85f482e3ec@nixpkgs.nixlore.dev>
In-Reply-To: <441027@nixpkgs.nixlore.dev>
References: <441027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441027/commits/ac85f482e3ec52f6c9d81bfc32e11aa0b9eaf1df
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/sage/sage-src.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/by-name/sa/sage/sage-src.nix b/pkgs/by-name/sa/sage/sage-src.nix
index c5a9092216ca..ad3fb2438cd5 100644
--- a/pkgs/by-name/sa/sage/sage-src.nix
+++ b/pkgs/by-name/sa/sage/sage-src.nix
@@ -82,6 +82,20 @@ stdenv.mkDerivation rec {
       url = "https://github.com/sagemath/sage/commit/d0cbe9d353722580f98a327694f1a361c9b83ccd.patch?full_index=1";
       hash = "sha256-uV2nttxCKDsNqMf1O+lUmuoiDrx7/CfiS00JBb9kiM8=";
     })
+
+    # https://github.com/sagemath/sage/pull/40156, landed in 10.7.beta5
+    (fetchpatch2 {
+      name = "cython-3.1-update.patch";
+      url = "https://github.com/sagemath/sage/commit/5ea8db28977ec113aec3c4c4b208d1783e3937a7.patch?full_index=1";
+      hash = "sha256-5DPPxMuidPpVHrjK8j0UVZzuwiVy9vQzFd6hBYwNAok=";
+    })
+
+    # https://github.com/sagemath/sage/pull/40175, landed in 10.7.beta8
+    (fetchpatch2 {
+      name = "rpy2-3.6-update.patch";
+      url = "https://github.com/sagemath/sage/commit/db2d8db99d9a7dfa1972d534ecd89e3d2ba5c55b.patch?full_index=1";
+      hash = "sha256-6Bk0uGlKFsiDsgv+ljMC1YnmAT+g+he6aFNkpvw2on0=";
+    })
   ];
 
   patches = nixPatches ++ bugfixPatches ++ packageUpgradePatches;
