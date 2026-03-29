From: "Peter H. Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildCrystalPackage: fix env overrides
Date: Sun, 29 Mar 2026 09:03:39 +0000
Message-ID: <504643.patch.05f00b2fdea2@nixpkgs.nixlore.dev>
In-Reply-To: <504643@nixpkgs.nixlore.dev>
References: <504643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504643/commits/05f00b2fdea22e34da51a4e3920882c2b5c14644
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Passing variables through `env` was broken for 2 reasons:

1. due to missing parens, no merging of `env` would take place, and
2. it was impossible to override defaults due to the order
---
 pkgs/development/compilers/crystal/build-package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/compilers/crystal/build-package.nix b/pkgs/development/compilers/crystal/build-package.nix
index 31d491236a6b..888872d7afcc 100644
--- a/pkgs/development/compilers/crystal/build-package.nix
+++ b/pkgs/development/compilers/crystal/build-package.nix
@@ -108,11 +108,12 @@ stdenv.mkDerivation (
         ++ [ "runHook postConfigure" ]
       ));
 
-    env = args.env or { } // {
+    env = {
       CRFLAGS = lib.concatStringsSep " " defaultOptions;
 
       PREFIX = placeholder "out";
-    };
+    }
+    // (args.env or { });
 
     inherit enableParallelBuilding;
     strictDeps = true;
@@ -205,8 +206,9 @@ stdenv.mkDerivation (
         done
       '';
 
-    meta = args.meta or { } // {
-      platforms = args.meta.platforms or crystal.meta.platforms;
-    };
+    meta = {
+      platforms = crystal.meta.platforms;
+    }
+    // (args.meta or { });
   }
 )
