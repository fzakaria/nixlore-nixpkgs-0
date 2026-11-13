From: "Yifei Sun" <ysun@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixVersions.git: 2.36pre20261109_16fa212a -> 2.36pre20261112_eb1c3481
Date: Fri, 13 Nov 2026 09:14:44 +0000
Message-ID: <587569.patch.ac725aa454c9@nixpkgs.nixlore.dev>
In-Reply-To: <587569@nixpkgs.nixlore.dev>
References: <587569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587569/commits/ac725aa454c96decebd0f3c6d7dd6e3334fc9d26
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nix/default.nix               | 6 +++---
 .../nix/modular/src/libfetchers-tests/package.nix           | 4 ++++
 2 files changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index 6d2114919094..7b2024a3dc0f 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -210,12 +210,12 @@ lib.makeExtensible (
           src = fetchFromGitHub {
             owner = "NixOS";
             repo = "nix";
-            rev = "16fa212a96192479593620e9b928733aaf7a2a6d";
-            hash = "sha256-htJYfCUGYt+jqedG5ck2BrWAUW1MkSTcqL7mbSPZh4E=";
+            rev = "eb1c34815a4699baba92ffdc7cfbfd82196ca56e";
+            hash = "sha256-nWOxmBRHfjNO71DTno+Jky5V5pMBQT9TIgyjcp1rBaw=";
           };
         in
         (nixDependencies.callPackage ./modular/packages.nix {
-          version = "2.36pre20261109_${lib.substring 0 8 src.rev}";
+          version = "2.36pre20261112_${lib.substring 0 8 src.rev}";
           inherit teams;
           otherSplices = generateSplicesForNixComponents "nixComponents_git";
           src = removeFunctionalTests commonDisabledTests src;
diff --git a/pkgs/tools/package-management/nix/modular/src/libfetchers-tests/package.nix b/pkgs/tools/package-management/nix/modular/src/libfetchers-tests/package.nix
index fee7cabf0c5a..f7a28f8fabf2 100644
--- a/pkgs/tools/package-management/nix/modular/src/libfetchers-tests/package.nix
+++ b/pkgs/tools/package-management/nix/modular/src/libfetchers-tests/package.nix
@@ -10,6 +10,7 @@
   nix-store-test-support,
 
   libgit2,
+  zlib,
   rapidcheck,
   gtest,
   runCommand,
@@ -33,6 +34,9 @@ mkMesonExecutable (finalAttrs: {
     rapidcheck
     gtest
     libgit2
+  ]
+  ++ lib.optionals (lib.versionAtLeast version "2.36pre") [
+    zlib
   ];
 
   mesonFlags = [
