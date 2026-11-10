From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixVersions.git: 2.36pre20261013_a9f38ea0 -> 2.36pre20261020_f3f18483
Date: Tue, 10 Nov 2026 16:26:37 +0000
Message-ID: <586229.patch.931ee5fe7ae5@nixpkgs.nixlore.dev>
In-Reply-To: <586229@nixpkgs.nixlore.dev>
References: <586229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586229/commits/931ee5fe7ae55542b641719145d4d2306604e156
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5bf62b7c5ce6e0a97c4ffe01c6e15733cc483e65)
---
 pkgs/tools/package-management/nix/default.nix          |  6 +++---
 .../nix/modular/src/libutil-tests/package.nix          | 10 +++++++---
 2 files changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index 10c79c2efd39..80d7bc293705 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -229,14 +229,14 @@ lib.makeExtensible (
 
       nixComponents_git =
         (nixDependencies.callPackage ./modular/packages.nix rec {
-          version = "2.36pre20261013_${lib.substring 0 8 src.rev}";
+          version = "2.36pre20261020_${lib.substring 0 8 src.rev}";
           inherit teams;
           otherSplices = generateSplicesForNixComponents "nixComponents_git";
           src = fetchFromGitHub {
             owner = "NixOS";
             repo = "nix";
-            rev = "a9f38ea0ee89f550616f342386f45e896f4abd18";
-            hash = "sha256-jUzXXzi1x8Ub4kdBCMcrz1LoCuElBq4mFjOw59rFPCE=";
+            rev = "f3f184834895f45030d69f20a311b2eac99ebf1d";
+            hash = "sha256-TyuLrhxjzHjIYWtpBgSHi8wdKw7ciLiyfrdfJe33uEc=";
           };
         }).appendPatches
           patches_common;
diff --git a/pkgs/tools/package-management/nix/modular/src/libutil-tests/package.nix b/pkgs/tools/package-management/nix/modular/src/libutil-tests/package.nix
index 45f38c758bb0..92a8ec9c8bf4 100644
--- a/pkgs/tools/package-management/nix/modular/src/libutil-tests/package.nix
+++ b/pkgs/tools/package-management/nix/modular/src/libutil-tests/package.nix
@@ -37,9 +37,13 @@ mkMesonExecutable (finalAttrs: {
   mesonFlags = [
   ];
 
-  excludedTestPatterns = lib.optionals (lib.versions.majorMinor version == "2.34") [
-    "fchmodatTryNoFollow.fallbackWithoutProc"
-  ];
+  excludedTestPatterns =
+    lib.optionals (lib.versions.majorMinor version == "2.34") [
+      "fchmodatTryNoFollow.fallbackWithoutProc"
+    ]
+    ++ lib.optionals (lib.versionAtLeast version "2.36pre") [
+      "Root*"
+    ];
 
   passthru = {
     tests = {
