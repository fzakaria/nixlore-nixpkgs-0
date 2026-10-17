From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pre-commit: check coursier availability
Date: Sat, 17 Oct 2026 02:15:59 +0000
Message-ID: <575087.patch.6f8228e0773d@nixpkgs.nixlore.dev>
In-Reply-To: <575087@nixpkgs.nixlore.dev>
References: <575087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575087/commits/6f8228e0773dab702694ba9fdaca888bf6845c67
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use platform metadata instead of hardcoding to !i686-linux.

Assisted-by: Codex, GPT-6.1-Sol medium
---
 pkgs/by-name/pr/pre-commit/package.nix | 12 +++---------
 1 file changed, 3 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/pr/pre-commit/package.nix b/pkgs/by-name/pr/pre-commit/package.nix
index 055b490b0fd2..67f3d17bf3c5 100644
--- a/pkgs/by-name/pr/pre-commit/package.nix
+++ b/pkgs/by-name/pr/pre-commit/package.nix
@@ -24,7 +24,7 @@
 }:
 
 let
-  i686Linux = stdenv.buildPlatform.system == "i686-linux";
+  coursierAvailable = lib.meta.availableOn stdenv.buildPlatform coursier;
 
   # The source-built SDK patches codesign paths for the Darwin sandbox.
   dotnet-sdk = dotnetCorePackages.sdk_8_0-source;
@@ -74,13 +74,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     pytest-xdist
     re-assert
   ])
-  ++ lib.optionals (!i686Linux) [
-    # coursier can be moved back to the main nativeCheckInputs list once we’re able to bootstrap a
-    # JRE on i686-linux: <https://github.com/NixOS/nixpkgs/issues/314873>. When coursier gets
-    # moved back to the main nativeCheckInputs list, don’t forget to re-enable the
-    # coursier-related test that is currently disabled on i686-linux.
-    coursier
-  ]
+  ++ lib.optional coursierAvailable coursier
   ++ lib.optional dotnetAvailable dotnet-sdk;
 
   nativeInstallCheckInputs = [ versionCheckHook ];
@@ -194,7 +188,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "test_docker_image_"
   ]
   ++ lib.optional (!dotnetAvailable) "test_dotnet_"
-  ++ lib.optionals i686Linux [
+  ++ lib.optionals (!coursierAvailable) [
     # From coursier_test.py:
     "test_error_if_no_deps_or_channel"
   ];
