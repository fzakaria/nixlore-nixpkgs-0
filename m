From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/14] pre-commit: consolidate preCheck setup
Date: Sat, 29 Aug 2026 17:02:00 +0000
Message-ID: <557750.patch.f3fb180b3f79@nixpkgs.nixlore.dev>
In-Reply-To: <557750@nixpkgs.nixlore.dev>
References: <557750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557750/commits/f3fb180b3f79bbf9021b5d5069ebab95473253ab
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/pre-commit/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pr/pre-commit/package.nix b/pkgs/by-name/pr/pre-commit/package.nix
index 432cfcf4f135..446a16ebb7bd 100644
--- a/pkgs/by-name/pr/pre-commit/package.nix
+++ b/pkgs/by-name/pr/pre-commit/package.nix
@@ -96,14 +96,13 @@ python3Packages.buildPythonApplication (finalAttrs: {
     export GIT_AUTHOR_NAME=test GIT_COMMITTER_NAME=test \
            GIT_AUTHOR_EMAIL=test@example.com GIT_COMMITTER_EMAIL=test@example.com \
            PRE_COMMIT_NO_CONCURRENCY=1
+
+    # Some CLI tests expect to run in a Git repository.
+    git init
   ''
   + lib.optionalString (!i686Linux) ''
     # Resolve `.NET location: Not found` errors for dotnet tests
     export DOTNET_ROOT="${dotnet-sdk}/share/dotnet"
-  ''
-  + ''
-    # Some CLI tests expect to run in a Git repository.
-    git init
   '';
 
   disabledTests = [
