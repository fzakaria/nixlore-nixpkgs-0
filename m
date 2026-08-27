From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] garble: 1.15.0 -> 1.17.0
Date: Thu, 27 Aug 2026 20:28:55 +0000
Message-ID: <557156.patch.572b678504a6@nixpkgs.nixlore.dev>
In-Reply-To: <557156@nixpkgs.nixlore.dev>
References: <557156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557156/commits/572b678504a6cfc4508afe1d9d7e356506e76a4a
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/burrowers/garble/releases/tag/v0.16.0
https://github.com/burrowers/garble/releases/tag/v0.17.0
---
 .../ga/garble/0001-Add-version-info.patch     | 18 ++++++-----
 pkgs/by-name/ga/garble/package.nix            | 31 +++++++++++++------
 2 files changed, 32 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/ga/garble/0001-Add-version-info.patch b/pkgs/by-name/ga/garble/0001-Add-version-info.patch
index e17500e967fc..75e7a0d5ab25 100644
--- a/pkgs/by-name/ga/garble/0001-Add-version-info.patch
+++ b/pkgs/by-name/ga/garble/0001-Add-version-info.patch
@@ -1,13 +1,17 @@
+diff --git a/main.go b/main.go
+index 6ef2dc50c1..0083d75a3b 100644
 --- a/main.go
 +++ b/main.go
-@@ -370,6 +370,7 @@
- 			mod = mod.Replace
- 		}
+@@ -823,6 +823,7 @@
+ 		mod = mod.Replace
+ 	}
  
-+		mod.Version = "@version@"
- 		fmt.Printf("%s %s\n\n", mod.Path, mod.Version)
- 		fmt.Printf("Build settings:\n")
- 		for _, setting := range info.Settings {
++	mod.Version = "@version@"
+ 	fmt.Fprintf(w, "%s %s\n\n", mod.Path, mod.Version)
+ 	fmt.Fprintf(w, "Build settings:\n")
+ 	for _, setting := range info.Settings {
+diff --git a/testdata/script/help.txtar b/testdata/script/help.txtar
+index 8e4eb39a53..ddc48f59b0 100644
 --- a/testdata/script/help.txtar
 +++ b/testdata/script/help.txtar
 @@ -88,7 +88,7 @@
diff --git a/pkgs/by-name/ga/garble/package.nix b/pkgs/by-name/ga/garble/package.nix
index a92a90117325..4d2461836675 100644
--- a/pkgs/by-name/ga/garble/package.nix
+++ b/pkgs/by-name/ga/garble/package.nix
@@ -1,23 +1,26 @@
 {
   lib,
   stdenv,
-  buildGo125Module,
+  buildGo126Module,
   fetchFromGitHub,
   git,
   versionCheckHook,
   replaceVars,
   nix-update-script,
 }:
-
-buildGo125Module (finalAttrs: {
+# garble has strict go version requirements; we should pin the go version
+# directly prior to the first unsupported version as described in the
+# `goVersionOK()` function
+# https://github.com/burrowers/garble/blob/v0.17.0/main.go#L536
+buildGo126Module (finalAttrs: {
   pname = "garble";
-  version = "0.15.0";
+  version = "0.17.0";
 
   src = fetchFromGitHub {
     owner = "burrowers";
     repo = "garble";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9Vjv5Eis+ALUm2aaXOj4i8w3UmylPggMXqgwXtD2YA8=";
+    hash = "sha256-yIdyvKxqlrYp77biXUiCrvMyTFStafkB+y5QF1M0CEg=";
   };
 
   __darwinAllowLocalNetworking = true;
@@ -32,12 +35,20 @@ buildGo125Module (finalAttrs: {
     })
   ];
 
-  checkFlags = [
-    "-skip"
-    "TestScript/gogarble|TestScript/gotoolchain|TestScript/tiny"
-  ];
+  checkFlags =
+    let
+      skippedTests = [
+        # tries to mess with the installed go toolchain
+        "TestScript/gotoolchain"
+        # requires parts of a 32-bit glibc on some platforms
+        "TestScript/atomic"
+        # passes an `-arch` flag to gcc which does not exist
+        "TestScript/crossbuild"
+      ];
+    in
+    [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
 
-  vendorHash = "sha256-EOmAb2k9LSzsvumsCZdeJIDKQBJBeRFt15mWAyyVl1k=";
+  vendorHash = "sha256-F0Jc15ulA+qRDZu5W3FU9dZ+oXq8lGXP4dQeWnZwYbk=";
 
   # Used for some of the tests.
   nativeCheckInputs = [
