From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ardour: 9.7 -> 9.8
Date: Fri, 28 Aug 2026 05:40:24 +0000
Message-ID: <557256.patch.561b88438c65@nixpkgs.nixlore.dev>
In-Reply-To: <557256@nixpkgs.nixlore.dev>
References: <557256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557256/commits/561b88438c65f3c0ecc2e3134ec3b2d8a07f0fe6
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Ardour/ardour/compare/9.7...9.8
---
 .../ar/ardour/default-plugin-search-paths.patch     |  4 ++--
 pkgs/by-name/ar/ardour/package.nix                  | 13 ++-----------
 2 files changed, 4 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/ar/ardour/default-plugin-search-paths.patch b/pkgs/by-name/ar/ardour/default-plugin-search-paths.patch
index 68d67ce8b9bc..5b8fcd6e026c 100644
--- a/pkgs/by-name/ar/ardour/default-plugin-search-paths.patch
+++ b/pkgs/by-name/ar/ardour/default-plugin-search-paths.patch
@@ -30,8 +30,8 @@ index a572ed55dd..3dd6c2fda6 100644
  	std::string prog = PBD::get_win_special_folder_path (CSIDL_PROGRAM_FILES);
  	vst3_discover_from_path (Glib::build_filename (prog, "Common Files", "VST3"), cache_only);
  #else
--	vst3_discover_from_path ("~/.vst3:/usr/local/lib/vst3:/usr/lib/vst3", cache_only);
-+	vst3_discover_from_path ("~/.vst3:/usr/local/lib/vst3:/usr/lib/vst3:~/.nix-profile/lib/vst3:/run/current-system/sw/lib/vst3:/etc/profiles/per-user/$USER/lib/vst3", cache_only);
+-	vst3_discover_from_path ("~/.vst3:/usr/lib64/vst3:/usr/lib/vst3:/usr/local/lib64/vst3:/usr/local/lib/vst3", cache_only);
++	vst3_discover_from_path ("~/.vst3:/usr/lib64/vst3:/usr/lib/vst3:/usr/local/lib64/vst3:/usr/local/lib/vst3:/run/current-system/sw/lib/vst3:/etc/profiles/per-user/$USER/lib/vst3", cache_only);
  #endif
  }
  
diff --git a/pkgs/by-name/ar/ardour/package.nix b/pkgs/by-name/ar/ardour/package.nix
index 0659af469370..3c0088960caf 100644
--- a/pkgs/by-name/ar/ardour/package.nix
+++ b/pkgs/by-name/ar/ardour/package.nix
@@ -88,14 +88,14 @@ let
 
   generic = stdenv.mkDerivation (finalAttrs: {
     pname = "ardour";
-    version = "9.7";
+    version = "9.8";
 
     # We can't use `fetchFromGitea` here, as attempting to fetch release archives from git.ardour.org
     # result in an empty archive. See https://tracker.ardour.org/view.php?id=7328 for more info.
     src = fetchgit {
       url = "git://git.ardour.org/ardour/ardour.git";
       tag = finalAttrs.version;
-      hash = "sha256-6gtlnk/oPXWJcN5tcb1r7dXyLpHPTSJwd8VfOjjFnWQ=";
+      hash = "sha256-h+JS3T2pr/VOtR9E2NMY4gd3IxL0leWATUV52u459iM=";
     };
 
     patches = [
@@ -294,15 +294,6 @@ let
       majorVersion = lib.versions.major finalAttrs.version;
     in
     {
-      patches = finalAttrs.patches ++ [
-        (fetchpatch {
-          # TODO: Remove with the next release of Ardour
-          url = "https://github.com/Ardour/ardour/commit/bff1ebbca2f50f1a0d2285efcf6e0c8237a07d8f.diff";
-          hash = "sha256-Ye22S2bmRt+c/GrrvgWCDlzUqSwaOdAh5vFuJb/BqV8=";
-          name = "fix-path-to-mo-files.diff";
-        })
-      ];
-
       postPatch = finalAttrs.postPatch + ''
         substituteInPlace wscript \
           --replace-fail '-DMAC_OS_X_VERSION_MAX_ALLOWED=110000' '-DMAC_OS_X_VERSION_MAX_ALLOWED=140000' \
