From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librashader: 0.11.2 -> 0.12.1
Date: Thu, 19 Nov 2026 11:27:38 +0000
Message-ID: <590393.patch.ec2b5af3a752@nixpkgs.nixlore.dev>
In-Reply-To: <590393@nixpkgs.nixlore.dev>
References: <590393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590393/commits/ec2b5af3a752ac506cced369825e4fb4aa29fdbb
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/li/librashader/package.nix            |  8 ++++----
 .../patches/fix-optional-dep-syntax.patch          | 14 ++++++--------
 2 files changed, 10 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/li/librashader/package.nix b/pkgs/by-name/li/librashader/package.nix
index f5503ab2d078..cb35552d28fd 100644
--- a/pkgs/by-name/li/librashader/package.nix
+++ b/pkgs/by-name/li/librashader/package.nix
@@ -8,24 +8,24 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "librashader";
-  version = "0.11.2";
+  version = "0.12.1";
 
   src = fetchFromGitHub {
     owner = "SnowflakePowered";
     repo = "librashader";
     tag = "librashader-v${finalAttrs.version}";
-    hash = "sha256-MdValg4bCyvrZJ4527N1eMeTE7Qo8EsxI/mMjZcVj7c=";
+    hash = "sha256-QaXKR1lIIWG5ZzE9ygZ3ZcUILO5iZ0cmfifnmFZsVZk=";
   };
 
   patches = [
     ./patches/fix-optional-dep-syntax.patch
   ];
 
-  cargoHash = "sha256-cc9C8IzCLkepJNvL1UNAfuHUUBeXkgrATQBOX9DPijM=";
+  cargoHash = "sha256-WRY4vdbeK8GohTFIwax8E13v8Su2m3B09XlTGyh7mWU=";
 
   buildPhase = ''
     runHook preBuild
-    cargo run -p librashader-build-script -- --profile optimized --stable
+    cargo run -p librashader-build-script -- --profile optimized
     runHook postBuild
   '';
 
diff --git a/pkgs/by-name/li/librashader/patches/fix-optional-dep-syntax.patch b/pkgs/by-name/li/librashader/patches/fix-optional-dep-syntax.patch
index 166d7d6a3512..9e06f08ef288 100644
--- a/pkgs/by-name/li/librashader/patches/fix-optional-dep-syntax.patch
+++ b/pkgs/by-name/li/librashader/patches/fix-optional-dep-syntax.patch
@@ -1,17 +1,15 @@
-diff --git a/librashader-capi/Cargo.toml b/librashader-capi/Cargo.toml
-index 4a103ab7..38971ddb 100644
 --- a/librashader-capi/Cargo.toml
 +++ b/librashader-capi/Cargo.toml
-@@ -17,12 +17,12 @@ crate-type = [ "cdylib", "staticlib" ]
+@@ -17,12 +17,12 @@
  [features]
- default = ["runtime-all" ]
+ default = ["runtime-all"]
  runtime-all = ["runtime-opengl", "runtime-d3d9", "runtime-d3d11", "runtime-d3d12", "runtime-vulkan", "runtime-metal"]
 -runtime-opengl = ["glow", "librashader/runtime-gl"]
--runtime-d3d11 = ["windows", "librashader/runtime-d3d11", "windows/Win32_Graphics_Direct3D11"]
+-runtime-d3d11 = ["windows", "librashader/runtime-d3d11", "librashader/runtime-d3d11-seh", "windows/Win32_Graphics_Direct3D11"]
 -runtime-d3d12 = ["windows", "librashader/runtime-d3d12", "windows/Win32_Graphics_Direct3D12"]
 -runtime-d3d9 = ["windows", "librashader/runtime-d3d9", "windows/Win32_Graphics_Direct3D9"]
 +runtime-opengl = ["dep:glow", "librashader/runtime-gl"]
-+runtime-d3d11 = ["dep:windows", "librashader/runtime-d3d11", "windows/Win32_Graphics_Direct3D11"]
++runtime-d3d11 = ["dep:windows", "librashader/runtime-d3d11", "librashader/runtime-d3d11-seh", "windows/Win32_Graphics_Direct3D11"]
 +runtime-d3d12 = ["dep:windows", "librashader/runtime-d3d12", "windows/Win32_Graphics_Direct3D12"]
 +runtime-d3d9 = ["dep:windows", "librashader/runtime-d3d9", "windows/Win32_Graphics_Direct3D9"]
  
@@ -19,8 +17,8 @@ index 4a103ab7..38971ddb 100644
 +runtime-vulkan = ["dep:ash", "librashader/runtime-vk"]
  runtime-metal = ["__cbindgen_internal_objc", "librashader/runtime-metal"]
  
- reflect-unstable = []
-@@ -33,7 +33,7 @@ __cbindgen_internal = ["runtime-all"]
+ runtime-d3d12-static = [ "runtime-d3d12", "librashader/runtime-d3d12-static"]
+@@ -37,7 +37,7 @@
  
  # make runtime-metal depend on this, so its automatically implied.
  # this will make cbindgen generate __OBJC__ ifdefs for metal functions.
