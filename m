From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wmderland: unstable-2020-07-17 -> 1.0.5
Date: Sat, 29 Aug 2026 18:21:49 +0000
Message-ID: <557775.patch.ceaff50f8635@nixpkgs.nixlore.dev>
In-Reply-To: <557775@nixpkgs.nixlore.dev>
References: <557775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557775/commits/ceaff50f8635129e3182b68d1c1aed3112bbb7a9
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release: https://github.com/aesophor/wmderland/releases/tag/1.0.5
Diff: https://github.com/aesophor/wmderland/compare/a40a3505dd735b401d937203ab6d8d1978307d72...1.0.5
---
 pkgs/by-name/wm/wmderland/0001-remove-flto.patch |  6 ++----
 pkgs/by-name/wm/wmderland/package.nix            | 11 ++++++-----
 2 files changed, 8 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/wm/wmderland/0001-remove-flto.patch b/pkgs/by-name/wm/wmderland/0001-remove-flto.patch
index cae1eac0a204..fbf127a768b5 100644
--- a/pkgs/by-name/wm/wmderland/0001-remove-flto.patch
+++ b/pkgs/by-name/wm/wmderland/0001-remove-flto.patch
@@ -1,9 +1,7 @@
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 17a4944..33406f3 100644
 --- a/CMakeLists.txt
 +++ b/CMakeLists.txt
-@@ -10,7 +10,7 @@ include(BuildType)
- # Request C++14 standard, using new CMake variables.
+@@ -9,7 +9,7 @@
+ 
  set(CMAKE_CXX_STANDARD 14)
  set(CMAKE_CXX_STANDARD_REQUIRED True)
 -set(CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS} -flto -Wall")
diff --git a/pkgs/by-name/wm/wmderland/package.nix b/pkgs/by-name/wm/wmderland/package.nix
index d64c266b548f..e4dd6bb5b28e 100644
--- a/pkgs/by-name/wm/wmderland/package.nix
+++ b/pkgs/by-name/wm/wmderland/package.nix
@@ -9,15 +9,15 @@
   nixosTests,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "wmderland";
-  version = "unstable-2020-07-17";
+  version = "1.0.5";
 
   src = fetchFromGitHub {
     owner = "aesophor";
     repo = "wmderland";
-    rev = "a40a3505dd735b401d937203ab6d8d1978307d72";
-    sha256 = "0npmlnybblp82mfpinjbz7dhwqgpdqc1s63wc1zs8mlcs19pdh98";
+    tag = finalAttrs.version;
+    hash = "sha256-kzd5Wo+HruPC8R7UENyvjTOXBs0gmYWd5wVykr/DQHY=";
   };
 
   nativeBuildInputs = [
@@ -51,9 +51,10 @@ stdenv.mkDerivation {
   meta = {
     description = "Modern and minimal X11 tiling window manager";
     homepage = "https://github.com/aesophor/wmderland";
+    changelog = "https://github.com/aesophor/wmderland/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     platforms = libx11.meta.platforms;
     maintainers = with lib.maintainers; [ takagiy ];
     mainProgram = "wmderland";
   };
-}
+})
