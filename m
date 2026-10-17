From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pre-commit: fix dotnet tests in darwin sandbox
Date: Sat, 17 Oct 2026 01:18:54 +0000
Message-ID: <575067.patch.07498e136290@nixpkgs.nixlore.dev>
In-Reply-To: <575067@nixpkgs.nixlore.dev>
References: <575067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575067/commits/07498e136290df3643f9a6b7454e7499fb9f1c83
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use the source-built SDK, which patches the codesign path for the
sandbox. Disable NuGet auditing so restore stays offline.

Assisted-by: Codex, GPT-6.1-Sol medium
---
 pkgs/by-name/pr/pre-commit/package.nix | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/pr/pre-commit/package.nix b/pkgs/by-name/pr/pre-commit/package.nix
index d6647ca48472..43b8a0a69191 100644
--- a/pkgs/by-name/pr/pre-commit/package.nix
+++ b/pkgs/by-name/pr/pre-commit/package.nix
@@ -14,7 +14,7 @@
   versionCheckHook,
   writableTmpDirAsHomeHook,
   coursier,
-  dotnet-sdk,
+  dotnetCorePackages,
   nodejs,
 
   # passthru
@@ -25,6 +25,9 @@
 
 let
   i686Linux = stdenv.buildPlatform.system == "i686-linux";
+
+  # The source-built SDK patches codesign paths for the Darwin sandbox.
+  dotnet-sdk = dotnetCorePackages.sdk_8_0-source;
 in
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "pre-commit";
@@ -97,6 +100,13 @@ python3Packages.buildPythonApplication (finalAttrs: {
     patchShebangs pre_commit/resources/hook-tmpl
   '';
 
+  env = lib.optionalAttrs (!i686Linux) {
+    DOTNET_ROOT = "${dotnet-sdk}/share/dotnet";
+
+    # NuGet auditing requires network access.
+    NuGetAudit = "false";
+  };
+
   preCheck = ''
     export GIT_AUTHOR_NAME=test GIT_COMMITTER_NAME=test \
            GIT_AUTHOR_EMAIL=test@example.com GIT_COMMITTER_EMAIL=test@example.com \
@@ -104,10 +114,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
     # Some CLI tests expect to run in a Git repository.
     git init
-  ''
-  + lib.optionalString (!i686Linux) ''
-    # Resolve `.NET location: Not found` errors for dotnet tests
-    export DOTNET_ROOT="${dotnet-sdk}/share/dotnet"
   '';
 
   disabledTests = [
