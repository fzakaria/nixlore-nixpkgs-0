From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/73] haskell.compiler.ghc9122: drop
Date: Fri, 17 Apr 2026 12:28:26 +0000
Message-ID: <510883.patch.19885395bb05@nixpkgs.nixlore.dev>
In-Reply-To: <510883@nixpkgs.nixlore.dev>
References: <510883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510883/commits/19885395bb05c186e12118d5b14153da788b79c8
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Latest 9.12.x minor release is 9.12.4, which is also in Stackage Nightly
already, so will never be the latest in a Stackage major version.

Thus, dropping according to the GHC Deprecation Policy.
---
 pkgs/development/compilers/ghc/9.12.2.nix     |  4 --
 .../compilers/ghc/common-hadrian.nix          | 40 +++++++------------
 pkgs/top-level/haskell-packages.nix           | 13 ------
 3 files changed, 14 insertions(+), 43 deletions(-)
 delete mode 100644 pkgs/development/compilers/ghc/9.12.2.nix

diff --git a/pkgs/development/compilers/ghc/9.12.2.nix b/pkgs/development/compilers/ghc/9.12.2.nix
deleted file mode 100644
index 40ca6681a391..000000000000
--- a/pkgs/development/compilers/ghc/9.12.2.nix
+++ /dev/null
@@ -1,4 +0,0 @@
-import ./common-hadrian.nix {
-  version = "9.12.2";
-  sha256 = "0e49cd5dde43f348c5716e5de9a5d7a0f8d68d945dc41cf75dfdefe65084f933";
-}
diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
index 58c9e868d939..57b96292af1b 100644
--- a/pkgs/development/compilers/ghc/common-hadrian.nix
+++ b/pkgs/development/compilers/ghc/common-hadrian.nix
@@ -254,35 +254,23 @@
               "sha256-vtjT+TL/7sYPu4rcVV3xCqJQ+uqkyBbf9l0KIi97j/0=";
         })
       ]
-      ++
-        lib.optionals
-          (
-            (lib.versions.majorMinor version == "9.12" && lib.versionOlder version "9.12.3")
-            || (lib.versions.majorMinor version != "9.12" && lib.versionOlder version "9.14.1")
-          )
-          [
-            (fetchpatch {
-              name = "ghc-rts-Fix-compile-on-powerpc64-elf-v1.patch";
-              url = "https://gitlab.haskell.org/ghc/ghc/-/commit/05e5785a3157c71e327a8e9bdc80fa7082918739.patch";
-              hash = "sha256-xP5v3cKhXeTRSFvRiKEn9hPxGXgVgykjTILKjh/pdDU=";
-            })
-          ]
+      ++ lib.optionals (lib.versionOlder version "9.12") [
+        (fetchpatch {
+          name = "ghc-rts-Fix-compile-on-powerpc64-elf-v1.patch";
+          url = "https://gitlab.haskell.org/ghc/ghc/-/commit/05e5785a3157c71e327a8e9bdc80fa7082918739.patch";
+          hash = "sha256-xP5v3cKhXeTRSFvRiKEn9hPxGXgVgykjTILKjh/pdDU=";
+        })
+      ]
       # Fix build with gcc15
       # https://gitlab.haskell.org/ghc/ghc/-/issues/25662
       # https://gitlab.haskell.org/ghc/ghc/-/merge_requests/13863
-      ++
-        lib.optionals
-          (
-            lib.versionOlder version "9.12.3"
-            && !(lib.versionAtLeast version "9.10.2" && lib.versionOlder version "9.12")
-          )
-          [
-            (fetchpatch {
-              name = "ghc-hp2ps-c-gnu17.patch";
-              url = "https://src.fedoraproject.org/rpms/ghc/raw/9c26d7c3c3de73509a25806e5663b37bcf2e0b4e/f/hp2ps-C-gnu17.patch";
-              hash = "sha256-Vr5wkiSE1S5e+cJ8pWUvG9KFpxtmvQ8wAy08ElGNp5E=";
-            })
-          ]
+      ++ lib.optionals (lib.versionOlder version "9.10") [
+        (fetchpatch {
+          name = "ghc-hp2ps-c-gnu17.patch";
+          url = "https://src.fedoraproject.org/rpms/ghc/raw/9c26d7c3c3de73509a25806e5663b37bcf2e0b4e/f/hp2ps-C-gnu17.patch";
+          hash = "sha256-Vr5wkiSE1S5e+cJ8pWUvG9KFpxtmvQ8wAy08ElGNp5E=";
+        })
+      ]
       # Fix subword division regression in 9.12.3 https://gitlab.haskell.org/ghc/ghc/-/merge_requests/15264
       ++ lib.optionals (version == "9.12.3") [
         (fetchpatch {
diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index ad82a4609e4f..0467e7ff2ae4 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -161,14 +161,6 @@ in
         inherit (buildPackages.darwin) xattr autoSignDarwinBinariesHook;
         inherit buildTargetLlvmPackages llvmPackages;
       };
-      ghc9122 = callPackage ../development/compilers/ghc/9.12.2.nix {
-        bootPkgs =
-          # No suitable bindist packaged yet
-          bb.packages.ghc9103;
-        inherit (buildPackages.python3Packages) sphinx;
-        inherit (buildPackages.darwin) xattr autoSignDarwinBinariesHook;
-        inherit buildTargetLlvmPackages llvmPackages;
-      };
       ghc9123 = callPackage ../development/compilers/ghc/9.12.3.nix {
         bootPkgs =
           # No suitable bindist packaged yet
@@ -283,11 +275,6 @@ in
         ghc = bh.compiler.ghc9103;
         compilerConfig = callPackage ../development/haskell-modules/configuration-ghc-9.10.x.nix { };
       };
-      ghc9122 = callPackage ../development/haskell-modules {
-        buildHaskellPackages = bh.packages.ghc9122;
-        ghc = bh.compiler.ghc9122;
-        compilerConfig = callPackage ../development/haskell-modules/configuration-ghc-9.12.x.nix { };
-      };
       ghc9123 = callPackage ../development/haskell-modules {
         buildHaskellPackages = bh.packages.ghc9123;
         ghc = bh.compiler.ghc9123;
