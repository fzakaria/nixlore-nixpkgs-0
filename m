From: "Jack Rosenberg" <mail@jackr.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chickenPackages.fuse: drop
Date: Wed, 24 Jun 2026 12:47:42 +0000
Message-ID: <534930.patch.769b502eddb5@nixpkgs.nixlore.dev>
In-Reply-To: <534930@nixpkgs.nixlore.dev>
References: <534930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534930/commits/769b502eddb5cd681352ea05ffab04a09671ee23
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/chicken/5/overrides.nix | 14 +-------------
 1 file changed, 1 insertion(+), 13 deletions(-)

diff --git a/pkgs/development/compilers/chicken/5/overrides.nix b/pkgs/development/compilers/chicken/5/overrides.nix
index 90e483195687..5b264f91a326 100644
--- a/pkgs/development/compilers/chicken/5/overrides.nix
+++ b/pkgs/development/compilers/chicken/5/overrides.nix
@@ -78,19 +78,7 @@ in
       ];
     };
   freetype = addToBuildInputsWithPkgConfig pkgs.freetype;
-  fuse =
-    old:
-    (addToBuildInputsWithPkgConfig pkgs.fuse old)
-    // {
-      env.NIX_CFLAGS_COMPILE = toString [
-        (
-          if stdenv.cc.isClang then
-            "-Wno-error=incompatible-function-pointer-types"
-          else
-            "-Wno-error=incompatible-pointer-types"
-        )
-      ];
-    };
+  fuse = throw "'chickenPackages.fuse' has been removed, as it depends on 'fuse2' which is deprecated"; # Added 2026-06-24
   isaac =
     old:
     (addToBuildInputsWithPkgConfig pkgs.libffi old)
