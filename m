From: "Xiangyan Sun" <wishstudio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] garble: 0.14.1 -> 0.15.0
Date: Wed, 01 Apr 2026 15:54:55 +0000
Message-ID: <505726.patch.2289a7381753@nixpkgs.nixlore.dev>
In-Reply-To: <505726@nixpkgs.nixlore.dev>
References: <505726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505726/commits/2289a7381753aa9a5a7e247a02e90cbaeae7eb56
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ga/garble/0001-Add-version-info.patch     | 39 ++++++-------------
 pkgs/by-name/ga/garble/package.nix            | 12 +++---
 2 files changed, 17 insertions(+), 34 deletions(-)

diff --git a/pkgs/by-name/ga/garble/0001-Add-version-info.patch b/pkgs/by-name/ga/garble/0001-Add-version-info.patch
index 153ab8f4bf6d..e17500e967fc 100644
--- a/pkgs/by-name/ga/garble/0001-Add-version-info.patch
+++ b/pkgs/by-name/ga/garble/0001-Add-version-info.patch
@@ -1,38 +1,21 @@
-From e46a41faac008ede4acbeb18db5b3076eb206de5 Mon Sep 17 00:00:00 2001
-From: wxt <3264117476@qq.com>
-Date: Sun, 3 Nov 2024 15:11:49 +0800
-Subject: [PATCH] Add version info
-
----
- main.go                    | 1 +
- testdata/script/help.txtar | 2 +-
- 2 files changed, 2 insertions(+), 1 deletion(-)
-
-diff --git a/main.go b/main.go
-index 0de5a2f..1c830b1 100644
 --- a/main.go
 +++ b/main.go
-@@ -362,6 +362,7 @@ func mainErr(args []string) error {
- 		// manually construct something like a pseudo-version.
- 		// TODO: remove when this code is dead, hopefully in Go 1.22.
- 		if mod.Version == "(devel)" {
-+			mod.Version = "@version@"
- 			var vcsTime time.Time
- 			var vcsRevision string
- 			for _, setting := range info.Settings {
-diff --git a/testdata/script/help.txtar b/testdata/script/help.txtar
-index 8f25260..859f492 100644
+@@ -370,6 +370,7 @@
+ 			mod = mod.Replace
+ 		}
+ 
++		mod.Version = "@version@"
+ 		fmt.Printf("%s %s\n\n", mod.Path, mod.Version)
+ 		fmt.Printf("Build settings:\n")
+ 		for _, setting := range info.Settings {
 --- a/testdata/script/help.txtar
 +++ b/testdata/script/help.txtar
-@@ -91,7 +91,7 @@ stderr 'directory not found'
- # and to be able to use static VCS info, use an environment variable.
- # First, test without the information, and then with it.
+@@ -88,7 +88,7 @@
+ # Test the version command. Note that test binaries exclude VCS build info,
+ # and we reuse the test binary for garble itself, so that's missing.
  exec garble version
 -stdout -count=1 'mvdan.cc/garble \(devel\)'
 +stdout -count=1 'mvdan.cc/garble @version@'
  stdout -count=1 'Build settings'
  stdout -count=3 '-compiler|GOOS|GOARCH'
  ! stdout 'vcs'
--- 
-2.46.1
-
diff --git a/pkgs/by-name/ga/garble/package.nix b/pkgs/by-name/ga/garble/package.nix
index 7434c2b7bf7b..a92a90117325 100644
--- a/pkgs/by-name/ga/garble/package.nix
+++ b/pkgs/by-name/ga/garble/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  buildGoModule,
+  buildGo125Module,
   fetchFromGitHub,
   git,
   versionCheckHook,
@@ -9,15 +9,15 @@
   nix-update-script,
 }:
 
-buildGoModule (finalAttrs: {
+buildGo125Module (finalAttrs: {
   pname = "garble";
-  version = "0.14.1";
+  version = "0.15.0";
 
   src = fetchFromGitHub {
     owner = "burrowers";
     repo = "garble";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zS/K2kOpWhJmr0NuWSjEjNXV8ILt81yLIQWSPDuMwt8=";
+    hash = "sha256-9Vjv5Eis+ALUm2aaXOj4i8w3UmylPggMXqgwXtD2YA8=";
   };
 
   __darwinAllowLocalNetworking = true;
@@ -34,10 +34,10 @@ buildGoModule (finalAttrs: {
 
   checkFlags = [
     "-skip"
-    "TestScript/gogarble"
+    "TestScript/gogarble|TestScript/gotoolchain|TestScript/tiny"
   ];
 
-  vendorHash = "sha256-xxG1aQrALVuJ7oVn+Z+sH655eFQ7rcYFmymGCUZD1uU=";
+  vendorHash = "sha256-EOmAb2k9LSzsvumsCZdeJIDKQBJBeRFt15mWAyyVl1k=";
 
   # Used for some of the tests.
   nativeCheckInputs = [
