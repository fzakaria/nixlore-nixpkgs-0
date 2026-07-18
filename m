From: "Arik" <40479733+ArikRahman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] jank: fix to force phase 2
Date: Sat, 18 Jul 2026 04:18:16 +0000
Message-ID: <543118.patch.71375ceefb44@nixpkgs.nixlore.dev>
In-Reply-To: <543118@nixpkgs.nixlore.dev>
References: <543118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543118/commits/71375ceefb44f466b902b540a372a0e9c4edfc48
X-GitHub-Login: ArikRahman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/jank/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ja/jank/package.nix b/pkgs/by-name/ja/jank/package.nix
index e9c84dd3a631..6f0d34924aa2 100644
--- a/pkgs/by-name/ja/jank/package.nix
+++ b/pkgs/by-name/ja/jank/package.nix
@@ -82,6 +82,7 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
     "-DFETCHCONTENT_SOURCE_DIR_ZSTD=${zstd-src}"
     (lib.cmakeBool "jank_unity_build" true)
     (lib.cmakeBool "jank_test" finalAttrs.doCheck)
+    (lib.cmakeBool "jank_force_phase_2" true)
   ];
 
   preConfigure = ''
