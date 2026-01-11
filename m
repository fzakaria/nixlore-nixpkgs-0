From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python313Packages.gtp: migrate to gitSetupHook
Date: Sun, 11 Jan 2026 19:51:00 +0000
Message-ID: <479121.patch.635bc5dcf898@nixpkgs.nixlore.dev>
In-Reply-To: <479121@nixpkgs.nixlore.dev>
References: <479121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479121/commits/635bc5dcf898f5c1423d7ac0c723f324695cd98f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gto/default.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/gto/default.nix b/pkgs/development/python-modules/gto/default.nix
index ab5b0044074d..880a1e5c7ef6 100644
--- a/pkgs/development/python-modules/gto/default.nix
+++ b/pkgs/development/python-modules/gto/default.nix
@@ -6,7 +6,7 @@
   fetchFromGitHub,
   freezegun,
   funcy,
-  gitMinimal,
+  gitSetupHook,
   pydantic,
   pydantic-settings,
   pytest-cov-stub,
@@ -56,7 +56,7 @@ buildPythonPackage (finalAttrs: {
 
   nativeCheckInputs = [
     freezegun
-    gitMinimal
+    gitSetupHook
     pytest-cov-stub
     pytest-mock
     pytest-test-utils
@@ -65,18 +65,16 @@ buildPythonPackage (finalAttrs: {
   ];
 
   preCheck = ''
-    git config --global user.email "nobody@example.com"
-    git config --global user.name "Nobody"
-
     # _pygit2.GitError: OpenSSL error: failed to load certificates: error:00000000:lib(0)::reason(0)
     export SSL_CERT_FILE=${cacert}/etc/ssl/certs/ca-bundle.crt
   '';
 
   disabledTests = [
-    # Tests want to with a remote repo
+    # Tests want to do it with a remote repo
     "remote_repo"
     "remote_git_repo"
     "test_action_doesnt_push_even_if_repo_has_remotes_set"
+    "test_api"
     # ValueError: stderr not separately captured
     "test_register"
     "test_assign"
