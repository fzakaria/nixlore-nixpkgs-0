From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] darwin.mkAppleDerivation: use conventional argument names
Date: Sat, 18 Oct 2025 01:13:47 +0000
Message-ID: <453094.patch.a7f89aca060a@nixpkgs.nixlore.dev>
In-Reply-To: <453094@nixpkgs.nixlore.dev>
References: <453094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453094/commits/a7f89aca060a6f96359be62f9fa7b44ae85e4e9f
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mkAppleDerivation.nix                     | 22 +++++++++----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/os-specific/darwin/apple-source-releases/mkAppleDerivation.nix b/pkgs/os-specific/darwin/apple-source-releases/mkAppleDerivation.nix
index 35131914f120..9feabef5265d 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/mkAppleDerivation.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/mkAppleDerivation.nix
@@ -17,22 +17,22 @@ in
 lib.extendMkDerivation {
   constructDrv = bootstrapStdenv.mkDerivation;
   extendDrvArgs =
-    self: super:
-    assert super ? releaseName;
+    finalAttrs: args:
+    assert args ? releaseName;
     let
-      inherit (super) releaseName;
+      inherit (args) releaseName;
       info = versions.${releaseName};
       files = lib.filesystem.listFilesRecursive (lib.path.append ./. releaseName);
       mesonFiles = lib.filter (hasBasenamePrefix "meson") files;
     in
     # You have to have at least `meson.build.in` when using xcodeHash to trigger the Meson
     # build support in `mkAppleDerivation`.
-    assert super ? xcodeHash -> lib.length mesonFiles > 0;
+    assert args ? xcodeHash -> lib.length mesonFiles > 0;
     {
-      pname = super.pname or releaseName;
+      pname = args.pname or releaseName;
       inherit (info) version;
 
-      src = super.src or fetchFromGitHub {
+      src = args.src or fetchFromGitHub {
         owner = "apple-oss-distributions";
         repo = releaseName;
         rev = info.rev or "${releaseName}-${info.version}";
@@ -48,11 +48,11 @@ lib.extendMkDerivation {
         teams = [ lib.teams.darwin ];
         platforms = lib.platforms.darwin;
       }
-      // super.meta or { };
+      // args.meta or { };
     }
-    // lib.optionalAttrs (super ? xcodeHash) {
+    // lib.optionalAttrs (args ? xcodeHash) {
       postUnpack =
-        super.postUnpack or ""
+        args.postUnpack or ""
         + lib.concatMapStrings (
           file:
           if baseNameOf file == "meson.build.in" then
@@ -61,9 +61,9 @@ lib.extendMkDerivation {
             "cp ${lib.escapeShellArg "${file}"} \"$sourceRoot/\"${lib.escapeShellArg (baseNameOf file)}\n"
         ) mesonFiles;
 
-      xcodeProject = super.xcodeProject or "${releaseName}.xcodeproj";
+      xcodeProject = args.xcodeProject or "${releaseName}.xcodeproj";
 
-      nativeBuildInputs = super.nativeBuildInputs or [ ] ++ [
+      nativeBuildInputs = args.nativeBuildInputs or [ ] ++ [
         meson
         ninja
         xcodeProjectCheckHook
