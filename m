From: "KangaZero" <samuelyongw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] task-keeper: 0.33.0 -> 0.35.3
Date: Tue, 04 Aug 2026 07:28:49 +0000
Message-ID: <549050.patch.2a134f4ada11@nixpkgs.nixlore.dev>
In-Reply-To: <549050@nixpkgs.nixlore.dev>
References: <549050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549050/commits/2a134f4ada115e417f8cf3cc6f1c1ebde056fbf7
X-GitHub-Login: KangaZero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Drop `version.patch`: upstream PR #20 was merged since and only relevant
for `v0.33.0`.
Added `nix-update-script` to `passthru`.
Added `versionCheckhook`.
Added `changelog` to `meta`
---
 pkgs/by-name/ta/task-keeper/package.nix   | 18 ++++++++++--------
 pkgs/by-name/ta/task-keeper/version.patch | 13 -------------
 2 files changed, 10 insertions(+), 21 deletions(-)
 delete mode 100644 pkgs/by-name/ta/task-keeper/version.patch

diff --git a/pkgs/by-name/ta/task-keeper/package.nix b/pkgs/by-name/ta/task-keeper/package.nix
index 51ac41f7b6a8..2bb22ab2dfd4 100644
--- a/pkgs/by-name/ta/task-keeper/package.nix
+++ b/pkgs/by-name/ta/task-keeper/package.nix
@@ -6,24 +6,21 @@
   openssl,
   pkg-config,
   runCommand,
+  nix-update-script,
+  versionCheckHook,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "task-keeper";
-  version = "0.33.0";
+  version = "0.35.3";
 
   src = fetchFromGitHub {
     owner = "linux-china";
     repo = "task-keeper";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-pSMF0ORwHUV9H6RAMRaEt/A61MVIj5cQcsY+wDDyAwk=";
+    hash = "sha256-T68AtpWTJCT2D9fqG/qxriofYYTcKc429njbMCFaTcw=";
   };
 
-  patches = [
-    # https://github.com/linux-china/task-keeper/pull/20
-    ./version.patch
-  ];
-
   env = {
     OPENSSL_NO_VENDOR = 1;
   };
@@ -31,12 +28,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ openssl ];
 
-  cargoHash = "sha256-leQpeB145seO2mPg+eqA3S5ATbRBzsXj9cWNsVpXF+U=";
+  cargoHash = "sha256-eox9D/6YrdlkTRN8X6nmkuDmr3edoyyj4Wn0fDfhYyI=";
 
   # tests depend on many packages (java, node, python, sbt, ...) - which I'm not currently willing to set up 😅
   doCheck = false;
 
   passthru = {
+    updateScript = nix-update-script { };
     tests = {
       makefile =
         runCommand "task-keeper-makefile-test"
@@ -74,8 +72,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     };
   };
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   meta = {
     homepage = "https://github.com/linux-china/task-keeper";
+    changelog = "https://github.com/linux-china/task-keeper/releases/tag/v${finalAttrs.version}";
     description = "CLI to manage tasks from different task runners or package managers";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
diff --git a/pkgs/by-name/ta/task-keeper/version.patch b/pkgs/by-name/ta/task-keeper/version.patch
deleted file mode 100644
index 2f0326529128..000000000000
--- a/pkgs/by-name/ta/task-keeper/version.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/src/app.rs b/src/app.rs
-index 77eaee4..daf3633 100644
---- a/src/app.rs
-+++ b/src/app.rs
-@@ -1,7 +1,7 @@
- //! clap App for command cli
- use clap::{Command, Arg, ArgAction};
- 
--pub const VERSION: &str = "0.32.0";
-+pub const VERSION: &str = "0.33.0";
- 
- pub fn build_app() -> Command {
-     Command::new("tk")
