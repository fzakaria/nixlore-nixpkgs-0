From: "Konstantin Alekseev" <konstantin@kotify.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pre-commit: remove dotnet-sdk from nativeCheckInputs
Date: Thu, 14 May 2026 19:52:44 +0000
Message-ID: <520186.patch.33855035806d@nixpkgs.nixlore.dev>
In-Reply-To: <520186@nixpkgs.nixlore.dev>
References: <520186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520186/commits/33855035806d1cb02afa236db285ff0aa1c46c54
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dotnet tests are disabled for a long time now
---
 pkgs/by-name/pr/pre-commit/package.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/by-name/pr/pre-commit/package.nix b/pkgs/by-name/pr/pre-commit/package.nix
index 1a8436fdf13a..24da6e129aa9 100644
--- a/pkgs/by-name/pr/pre-commit/package.nix
+++ b/pkgs/by-name/pr/pre-commit/package.nix
@@ -13,7 +13,6 @@
   versionCheckHook,
   writableTmpDirAsHomeHook,
   coursier,
-  dotnet-sdk,
   nodejs,
 
   # passthru
@@ -77,8 +76,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     # moved back to the main nativeCheckInputs list, don’t forget to re-enable the
     # coursier-related test that is currently disabled on i686-linux.
     coursier
-    # i686-linux: dotnet-sdk not available
-    dotnet-sdk
     # nodejs can be moved back to the main nativeCheckInputs list once this
     # issue is fixed: <https://github.com/NixOS/nixpkgs/issues/387658>. When nodejs gets
     # moved back to the main nativeCheckInputs list, don’t forget to re-enable the
@@ -111,10 +108,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
              GIT_AUTHOR_EMAIL=test@example.com GIT_COMMITTER_EMAIL=test@example.com \
              VIRTUALENV_NO_DOWNLOAD=1 PRE_COMMIT_NO_CONCURRENCY=1
     ''
-    + lib.optionalString (!i686Linux) ''
-      # Resolve `.NET location: Not found` errors for dotnet tests
-      export DOTNET_ROOT="${dotnet-sdk}/share/dotnet"
-    ''
     + ''
       git init -b master
 
