From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cmake: respect separateDebugInfo setting
Date: Tue, 12 Aug 2025 15:35:07 +0000
Message-ID: <433122.patch.a782f578bbfd@nixpkgs.nixlore.dev>
In-Reply-To: <433122@nixpkgs.nixlore.dev>
References: <433122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433122/commits/a782f578bbfd3ac125adf481188a56ee9522c7c4
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Connor Baker <ConnorBaker01@gmail.com>
---
 pkgs/by-name/cm/cmake/setup-hook.sh | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cm/cmake/setup-hook.sh b/pkgs/by-name/cm/cmake/setup-hook.sh
index ea2d3d2a45bb..cf74588fa55d 100755
--- a/pkgs/by-name/cm/cmake/setup-hook.sh
+++ b/pkgs/by-name/cm/cmake/setup-hook.sh
@@ -105,8 +105,12 @@ cmakeConfigurePhase() {
         prependToVar cmakeFlags "-DBUILD_TESTING=OFF"
     fi
 
-    # Always build Release, to ensure optimisation flags
-    prependToVar cmakeFlags "-DCMAKE_BUILD_TYPE=${cmakeBuildType:-Release}"
+    # Always use a release build type to ensure optimizations are enabled.
+    if [[ -n "${separateDebugInfo-}" ]]; then
+        prependToVar cmakeFlags "-DCMAKE_BUILD_TYPE=${cmakeBuildType:-RelWithDebInfo}"
+    else
+        prependToVar cmakeFlags "-DCMAKE_BUILD_TYPE=${cmakeBuildType:-Release}"
+    fi
 
     # Disable user package registry to avoid potential side effects
     # and unecessary attempts to access non-existent home folder
