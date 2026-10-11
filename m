From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] redumper: modernize
Date: Sun, 11 Oct 2026 12:15:23 +0000
Message-ID: <572787.patch.8103cd885de8@nixpkgs.nixlore.dev>
In-Reply-To: <572787@nixpkgs.nixlore.dev>
References: <572787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572787/commits/8103cd885de84c061a7c45284b0b93131b8326f8
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/redumper/package.nix | 27 +++++++++++++--------------
 1 file changed, 13 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/re/redumper/package.nix b/pkgs/by-name/re/redumper/package.nix
index 1a004d984a1a..5ab59d5c83d9 100644
--- a/pkgs/by-name/re/redumper/package.nix
+++ b/pkgs/by-name/re/redumper/package.nix
@@ -3,11 +3,11 @@
   fetchFromGitHub,
   cmake,
   ctestCheckHook,
-  ninja,
-  llvmPackages,
   gtest,
-  versionCheckHook,
+  llvmPackages,
+  ninja,
   nix-update-script,
+  versionCheckHook,
 }:
 
 # redumper is using C++ modules, this requires latest C++20 compiler and build tools
@@ -15,6 +15,9 @@ llvmPackages.libcxxStdenv.mkDerivation (finalAttrs: {
   pname = "redumper";
   version = "770";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "superg";
     repo = "redumper";
@@ -26,43 +29,39 @@ llvmPackages.libcxxStdenv.mkDerivation (finalAttrs: {
     ./remove-macos-bundling.patch
   ];
 
-  __structuredAttrs = true;
-
-  strictDeps = true;
-
   nativeBuildInputs = [
     cmake
-    ctestCheckHook
     ninja
     llvmPackages.clang-tools
   ];
 
   # https://github.com/superg/redumper/blob/main/.github/workflows/cmake.yml
   cmakeFlags = [
-    (lib.cmakeFeature "REDUMPER_VERSION_BUILD" "${finalAttrs.src.tag}")
+    (lib.cmakeFeature "REDUMPER_VERSION_BUILD" finalAttrs.src.tag)
     (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_GOOGLETEST" "${gtest.src}")
+    # upstream links statically on Linux by default
     (lib.cmakeFeature "REDUMPER_LINKER_FLAGS" "")
   ];
 
   doCheck = true;
-
+  nativeCheckInputs = [ ctestCheckHook ];
   doInstallCheck = true;
-
   nativeInstallCheckInputs = [ versionCheckHook ];
 
   passthru.updateScript = nix-update-script {
     extraArgs = [
       "--version-regex"
-      "b(.*)"
+      "b(\\d+)"
     ];
   };
 
   meta = {
-    homepage = "https://github.com/superg/redumper";
     description = "Low level CD dumper utility";
+    homepage = "https://github.com/superg/redumper";
+    changelog = "https://github.com/superg/redumper/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ hughobrien ];
-    platforms = lib.platforms.unix;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
     mainProgram = "redumper";
   };
 })
