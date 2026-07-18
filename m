From: "Arik" <40479733+ArikRahman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] jank: add comment about removing phase 2 checks
Date: Sat, 18 Jul 2026 04:18:11 +0000
Message-ID: <543118.patch.d68a2a80fe05@nixpkgs.nixlore.dev>
In-Reply-To: <543118@nixpkgs.nixlore.dev>
References: <543118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543118/commits/d68a2a80fe05d43229caae9190e99a75a994ea20
X-GitHub-Login: ArikRahman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/jank/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ja/jank/package.nix b/pkgs/by-name/ja/jank/package.nix
index 26821cdc322f..72e6f4b14b3b 100644
--- a/pkgs/by-name/ja/jank/package.nix
+++ b/pkgs/by-name/ja/jank/package.nix
@@ -86,7 +86,7 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
     "-DFETCHCONTENT_SOURCE_DIR_ZSTD=${zstd-src}"
     (lib.cmakeBool "jank_unity_build" true)
     (lib.cmakeBool "jank_test" finalAttrs.doCheck)
-    (lib.cmakeBool "jank_force_phase_2" true)
+    # (lib.cmakeBool "jank_force_phase_2" true) # This phase 2 force should only be needed if we're not using CMAKE_BUILD_TYPE=Release. 
   ];
 
   # This runs as a bash script just before CMake configures the project
