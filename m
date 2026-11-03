From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] darwin.mkAppleDerivation: use mesonMinimal
Date: Tue, 03 Nov 2026 16:16:47 +0000
Message-ID: <582736.patch.46d70c1d8f85@nixpkgs.nixlore.dev>
In-Reply-To: <582736@nixpkgs.nixlore.dev>
References: <582736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582736/commits/46d70c1d8f85874f746a9adbf5e3ce8e7967ccd9
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/by-name/bo/bootstrap_cmds/package.nix | 4 ++--
 pkgs/os-specific/darwin/mk-apple-derivation/default.nix       | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/os-specific/darwin/by-name/bo/bootstrap_cmds/package.nix b/pkgs/os-specific/darwin/by-name/bo/bootstrap_cmds/package.nix
index ea9c4ec12273..95df85cd726e 100644
--- a/pkgs/os-specific/darwin/by-name/bo/bootstrap_cmds/package.nix
+++ b/pkgs/os-specific/darwin/by-name/bo/bootstrap_cmds/package.nix
@@ -3,7 +3,7 @@
   bison,
   buildPackages,
   flex,
-  meson,
+  mesonMinimal,
   mkAppleDerivation,
   sourceRelease,
   replaceVars,
@@ -28,7 +28,7 @@ let
   # bootstrap_cmds is used to build libkrb5, which is a transitive dependency of Meson due to OpenLDAP.
   # This causes an infinite recursion unless Meson’s tests are disabled.
   mkAppleDerivation' = mkAppleDerivation.override {
-    meson = meson.overrideAttrs { doInstallCheck = false; };
+    mesonMinimal = mesonMinimal.overrideAttrs { doInstallCheck = false; };
   };
 in
 mkAppleDerivation' {
diff --git a/pkgs/os-specific/darwin/mk-apple-derivation/default.nix b/pkgs/os-specific/darwin/mk-apple-derivation/default.nix
index c52ceea8e983..3a56c14449c9 100644
--- a/pkgs/os-specific/darwin/mk-apple-derivation/default.nix
+++ b/pkgs/os-specific/darwin/mk-apple-derivation/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   bootstrapStdenv,
-  meson,
+  mesonMinimal,
   ninjaMinimal,
   runCommand,
   sourceRelease,
@@ -70,7 +70,7 @@ lib.extendMkDerivation {
         inherit xcodeProject;
 
         nativeBuildInputs = args.nativeBuildInputs or [ ] ++ [
-          meson
+          mesonMinimal
           ninjaMinimal
           xcodeProjectCheckHook
         ];
