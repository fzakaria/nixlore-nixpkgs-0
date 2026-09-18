From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/19] dhallPackages: use lib.mirrorFunctionArgs
Date: Fri, 18 Sep 2026 18:58:51 +0000
Message-ID: <564688.patch.7d304367f408@nixpkgs.nixlore.dev>
In-Reply-To: <564688@nixpkgs.nixlore.dev>
References: <564688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564688/commits/7d304367f40802b2c04847b7694ddba18cfe5845
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/dhall-modules/lib.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/dhall-modules/lib.nix b/pkgs/development/dhall-modules/lib.nix
index 826fea819483..e1958bd8b81a 100644
--- a/pkgs/development/dhall-modules/lib.nix
+++ b/pkgs/development/dhall-modules/lib.nix
@@ -9,11 +9,9 @@ let
     let
       result = lib.makeOverridable f args;
 
-      copyArgs = g: lib.setFunctionArgs g (lib.functionArgs f);
-
       overrideWith = update: args // (if lib.isFunction update then update args else update);
 
-      overridePackage = copyArgs (update: makePackageOverridable f (overrideWith update));
+      overridePackage = lib.mirrorFunctionArgs f (update: makePackageOverridable f (overrideWith update));
 
     in
     result // { inherit overridePackage; };
