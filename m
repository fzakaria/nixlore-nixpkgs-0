From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pre-commit: check dotnet sdk availability instead of i686-linux check
Date: Sat, 17 Oct 2026 01:18:55 +0000
Message-ID: <575067.patch.d53586e36c03@nixpkgs.nixlore.dev>
In-Reply-To: <575067@nixpkgs.nixlore.dev>
References: <575067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575067/commits/d53586e36c03eec6f19458d0274a14a3923ebc46
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex, GPT-6.1-Sol medium
---
 pkgs/by-name/pr/pre-commit/package.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/pr/pre-commit/package.nix b/pkgs/by-name/pr/pre-commit/package.nix
index 43b8a0a69191..055b490b0fd2 100644
--- a/pkgs/by-name/pr/pre-commit/package.nix
+++ b/pkgs/by-name/pr/pre-commit/package.nix
@@ -28,6 +28,7 @@ let
 
   # The source-built SDK patches codesign paths for the Darwin sandbox.
   dotnet-sdk = dotnetCorePackages.sdk_8_0-source;
+  dotnetAvailable = lib.meta.availableOn stdenv.buildPlatform dotnet-sdk;
 in
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "pre-commit";
@@ -79,9 +80,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
     # moved back to the main nativeCheckInputs list, don’t forget to re-enable the
     # coursier-related test that is currently disabled on i686-linux.
     coursier
-    # i686-linux: dotnet-sdk not available
-    dotnet-sdk
-  ];
+  ]
+  ++ lib.optional dotnetAvailable dotnet-sdk;
 
   nativeInstallCheckInputs = [ versionCheckHook ];
 
@@ -100,7 +100,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     patchShebangs pre_commit/resources/hook-tmpl
   '';
 
-  env = lib.optionalAttrs (!i686Linux) {
+  env = lib.optionalAttrs dotnetAvailable {
     DOTNET_ROOT = "${dotnet-sdk}/share/dotnet";
 
     # NuGet auditing requires network access.
@@ -193,9 +193,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "test_docker_hook"
     "test_docker_image_"
   ]
+  ++ lib.optional (!dotnetAvailable) "test_dotnet_"
   ++ lib.optionals i686Linux [
-    # i686-linux: dotnet-sdk not available
-    "test_dotnet_"
     # From coursier_test.py:
     "test_error_if_no_deps_or_channel"
   ];
