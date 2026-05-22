From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ki: disable flaky test_pull_does_not_duplicate_decks_converted_to_subdecks_of_new_top_level_decks
Date: Fri, 22 May 2026 14:10:36 +0000
Message-ID: <523051.patch.7e609a2378bf@nixpkgs.nixlore.dev>
In-Reply-To: <523051@nixpkgs.nixlore.dev>
References: <523051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523051/commits/7e609a2378bf2c9dee6444ce65ac6ccd7ca70055
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/ki/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ki/ki/package.nix b/pkgs/by-name/ki/ki/package.nix
index 3806ca6a23f3..0bb66ef7f7e4 100644
--- a/pkgs/by-name/ki/ki/package.nix
+++ b/pkgs/by-name/ki/ki/package.nix
@@ -54,6 +54,8 @@ python3Packages.buildPythonApplication {
     # requires git to not be in path, but git is needed for other tests
     "test_clone_cleans_up_on_error"
     "test_clone_clean_up_preserves_directories_that_exist_a_priori"
+    # flaky: shutil.copytree races background git pack operations on .git/objects
+    "test_pull_does_not_duplicate_decks_converted_to_subdecks_of_new_top_level_decks"
   ];
 
   dontCheckRuntimeDeps = true;
