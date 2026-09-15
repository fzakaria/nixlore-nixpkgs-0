From: "Marek Fajkus" <marek.faj@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elmPackages.elm-verify-examples: fix build with 0.19.2
Date: Tue, 15 Sep 2026 14:37:33 +0000
Message-ID: <563599.patch.eee3c9e4d7bc@nixpkgs.nixlore.dev>
In-Reply-To: <563599@nixpkgs.nixlore.dev>
References: <563599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563599/commits/eee3c9e4d7bc75520ac204f02ec8762633bd75b6
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

use more recent upstream commit that implements support for elm 0.19.2
---
 .../elm/packages/elm-verify-examples/default.nix         | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/elm/packages/elm-verify-examples/default.nix b/pkgs/development/compilers/elm/packages/elm-verify-examples/default.nix
index 5a25df2e6cf7..4952acad516d 100644
--- a/pkgs/development/compilers/elm/packages/elm-verify-examples/default.nix
+++ b/pkgs/development/compilers/elm/packages/elm-verify-examples/default.nix
@@ -3,6 +3,7 @@
   buildNpmPackage,
   fetchFromGitHub,
   elmPackages,
+  fetchpatch,
 }:
 
 buildNpmPackage (finalAttrs: {
@@ -12,11 +13,13 @@ buildNpmPackage (finalAttrs: {
   src = fetchFromGitHub {
     owner = "stoeffel";
     repo = "elm-verify-examples";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-HUmIrwmJyGvkCRHRiA069Aj25WBIGtJ7DJxwwF6OvWU=";
+    # Using more recent commit to fix elm 0.19.2 support
+    # tag = "v${finalAttrs.version}";
+    rev = "63b84eca9642f6d0de37d6e35e0d8bc6edca19c6";
+    hash = "sha256-tZ/XT/gZKu8iDmJPxYlLXCRCeOs7ZZiqWpYcyScfqVg=";
   };
 
-  npmDepsHash = "sha256-frNCo97GOwiClzQwRXHpqqjimJrmipsBebAshJqGZco=";
+  npmDepsHash = "sha256-Puz7AVXaUy/7wflTcqbrQhTwSeeiG3jkfXYJ7NXhXQ0=";
 
   nativeBuildInputs = [
     elmPackages.elm
