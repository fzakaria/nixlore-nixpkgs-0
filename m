From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] cmake/setup-hook: do not pass -j in jobserver mode
Date: Sat, 28 Nov 2026 15:58:10 +0000
Message-ID: <594615.patch.44648f824d70@nixpkgs.nixlore.dev>
In-Reply-To: <594615@nixpkgs.nixlore.dev>
References: <594615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594615/commits/44648f824d706f4596252da269804c2c0a2f5d1f
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

make or ninja may reject it in jobserver mode.

Signed-off-by: Raito Bezarius <masterancpp@gmail.com>
---
 pkgs/by-name/cm/cmake/setup-hook.sh | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/cm/cmake/setup-hook.sh b/pkgs/by-name/cm/cmake/setup-hook.sh
index 01302284eb4f..d72e052268c5 100755
--- a/pkgs/by-name/cm/cmake/setup-hook.sh
+++ b/pkgs/by-name/cm/cmake/setup-hook.sh
@@ -109,7 +109,10 @@ cmakeConfigurePhase() {
         enableParallelBuilding=1
         echo "cmake: enabled parallel building"
     fi
-    if [[ "$enableParallelBuilding" -ne 0 ]]; then
+
+    # CMake can turn CMAKE_BUILD_PARALLEL_LEVEL into -j invocations which should not occur
+    # under jobserver mode.
+    if [[ "$enableParallelBuilding" -ne 0 ]] && ! inJobserver; then
         export CMAKE_BUILD_PARALLEL_LEVEL=$NIX_BUILD_CORES
     fi
 
