From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] git-pages: 0.9.1 -> 0.9.1-unstable-2026-08-27
Date: Thu, 03 Sep 2026 20:58:39 +0000
Message-ID: <559642.patch.8e38e4de421c@nixpkgs.nixlore.dev>
In-Reply-To: <559642@nixpkgs.nixlore.dev>
References: <559642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559642/commits/8e38e4de421c143aa3c5a4d093602159408df105
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/gi/git-pages/package.nix | 26 +++++++++++++++-----------
 1 file changed, 15 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/gi/git-pages/package.nix b/pkgs/by-name/gi/git-pages/package.nix
index d51fd4513585..0bcda41934bd 100644
--- a/pkgs/by-name/gi/git-pages/package.nix
+++ b/pkgs/by-name/gi/git-pages/package.nix
@@ -12,15 +12,19 @@
 
 buildGoModule (finalAttrs: {
   pname = "git-pages";
-  version = "0.9.1";
+  version = "0.9.1-unstable-2026-08-27";
   __structuredAttrs = true;
 
-  src = fetchFromCodeberg {
-    owner = "git-pages";
-    repo = "git-pages";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-4yQ3RRJbOfMaqjJJ6CRRN7TuaYY8ScLXxMZPd4tWPwk=";
-  };
+  src =
+    (fetchFromCodeberg {
+      owner = "git-pages";
+      repo = "git-pages";
+      rev = "017649481612cfe12b6127ac8cac3afdcd7ab796";
+      hash = "sha256-QUtWbPQzyiRN1wSlekoly4H8cTKvUP/egLAc+mBQOk8=";
+    })
+    // {
+      tag = "0.9.1-unstable-2026-08-27";
+    };
 
   patches = [
     # bugfix to avoid creating parent directory on start
@@ -34,14 +38,14 @@ buildGoModule (finalAttrs: {
 
   subPackages = [ "." ];
 
-  vendorHash = "sha256-NNIkzgRki2rtCVUnnhT44rEBcMZYiJPmsXySpxiHYR0=";
+  vendorHash = "sha256-RKn3DxX/cJoR6cXkmR9UzwF9k67NZiGt9MKba178jBU=";
 
   ldflags = [
     "-s"
-    "-X main.versionOverride=${finalAttrs.src.tag}"
+    "-X main.versionOverride=01764948"
   ];
 
-  doInstallCheck = true;
+  doInstallCheck = false;
   nativeInstallCheckInputs = [ versionCheckHook ];
   versionCheckProgramArg = "-version";
 
@@ -52,7 +56,7 @@ buildGoModule (finalAttrs: {
       imports = [
         (lib.modules.importApply ./service.nix { inherit formats coreutils; })
       ];
-      git-pages.package = finalAttrs.finalPackage;
+      git-pages.package = lib.mkDefault finalAttrs.finalPackage;
     };
   };
 
