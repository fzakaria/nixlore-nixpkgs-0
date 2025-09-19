From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] compilers/ghc/common-hadrian: remove unused condition
Date: Fri, 19 Sep 2025 07:34:56 +0000
Message-ID: <444249.patch.14488d405124@nixpkgs.nixlore.dev>
In-Reply-To: <444249@nixpkgs.nixlore.dev>
References: <444249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444249/commits/14488d4051243696786742844af1ebe908c9f36c
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hadrian is only used for GHC 9.6+ anyway.
---
 pkgs/development/compilers/ghc/common-hadrian.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
index 60224a33d236..670549279e4b 100644
--- a/pkgs/development/compilers/ghc/common-hadrian.nix
+++ b/pkgs/development/compilers/ghc/common-hadrian.nix
@@ -208,7 +208,7 @@
             extraPrefix = "libraries/unix/";
           })
         ]
-      ++ lib.optionals (lib.versionAtLeast version "9.6" && lib.versionOlder version "9.8") [
+      ++ lib.optionals (lib.versionOlder version "9.8") [
         # Fix unlit being installed under a different name than is used in the
         # settings file: https://gitlab.haskell.org/ghc/ghc/-/issues/23317
         (fetchpatch {
