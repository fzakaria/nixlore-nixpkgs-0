From: "Ryan Yin" <xiaoyin_c@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tealdeer: fix tests on darwin
Date: Tue, 18 Nov 2025 04:48:47 +0000
Message-ID: <462776.patch.09c2452c5561@nixpkgs.nixlore.dev>
In-Reply-To: <462776@nixpkgs.nixlore.dev>
References: <462776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462776/commits/09c2452c55617677799563dac34814f31ca7b137
X-GitHub-Login: ryan4yin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tealdeer/package.nix | 14 +++-----------
 1 file changed, 3 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/te/tealdeer/package.nix b/pkgs/by-name/te/tealdeer/package.nix
index 485e366796b4..38f7b49826ca 100644
--- a/pkgs/by-name/te/tealdeer/package.nix
+++ b/pkgs/by-name/te/tealdeer/package.nix
@@ -28,17 +28,9 @@ rustPlatform.buildRustPackage rec {
   '';
 
   # Disable tests that require Internet access:
-  checkFlags = [
-    "--skip test_autoupdate_cache"
-    "--skip test_create_cache_directory_path"
-    "--skip test_pager_flag_enable"
-    "--skip test_quiet_cache"
-    "--skip test_quiet_failures"
-    "--skip test_quiet_old_cache"
-    "--skip test_spaces_find_command"
-    "--skip test_update_cache"
-    "--skip test_update_language_arg"
-  ];
+  checkFeatures = [ "ignore-online-tests" ];
+  # tealdeer requires --test-threads=1
+  dontUseCargoParallelTests = true;
 
   meta = with lib; {
     description = "Very fast implementation of tldr in Rust";
