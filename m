From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages: apply some recent cross fixes only on ghc 9.10+
Date: Tue, 13 Jan 2026 21:35:44 +0000
Message-ID: <479828.patch.46e08b5776b8@nixpkgs.nixlore.dev>
In-Reply-To: <479828@nixpkgs.nixlore.dev>
References: <479828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479828/commits/46e08b5776b89735479f795352795c5d387e6859
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ghc/common-hadrian.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
index 6c4901891a9c..6dc5b96beb7d 100644
--- a/pkgs/development/compilers/ghc/common-hadrian.nix
+++ b/pkgs/development/compilers/ghc/common-hadrian.nix
@@ -262,8 +262,8 @@
         })
       ]
 
-      # Unreleased or still in-progress upstream
-      ++ [
+      # Unreleased or still in-progress upstream cross fixes
+      ++ lib.optionals (lib.versionAtLeast version "9.10.2") [
         # https://gitlab.haskell.org/ghc/ghc/-/merge_requests/13919
         (fetchpatch {
           name = "include-modern-utimbuf.patch";
@@ -273,7 +273,8 @@
 
         # https://gitlab.haskell.org/ghc/ghc/-/issues/26290 krank:ignore-line
         ./export-heap-methods.patch
-
+      ]
+      ++ lib.optionals (lib.versionAtLeast version "9.10.3") [
         # https://gitlab.haskell.org/ghc/ghc/-/issues/26518 krank:ignore-line
         ./ghc-define-undefined-elf-st-visibility.patch
       ]
