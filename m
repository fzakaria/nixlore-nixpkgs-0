From: "yunfachi" <yunfachi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/48] nixos/modules/services/misc/autorandr: refactor matrixOf
Date: Tue, 30 Sep 2025 17:03:06 +0000
Message-ID: <447536.patch.77c71681568a@nixpkgs.nixlore.dev>
In-Reply-To: <447536@nixpkgs.nixlore.dev>
References: <447536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447536/commits/77c71681568ab7a7b877ad3ec31ef0bc2135bce1
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/autorandr.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/misc/autorandr.nix b/nixos/modules/services/misc/autorandr.nix
index 4eb59340fc9c..4591addab517 100644
--- a/nixos/modules/services/misc/autorandr.nix
+++ b/nixos/modules/services/misc/autorandr.nix
@@ -11,7 +11,7 @@ let
 
   matrixOf =
     n: m: elemType:
-    lib.mkOptionType rec {
+    lib.mkOptionType (self: {
       name = "matrixOf";
       description = "${toString n}×${toString m} matrix of ${elemType.description}s";
       check =
@@ -31,11 +31,11 @@ let
           ]
         );
       getSubModules = elemType.getSubModules;
-      substSubModules = mod: matrixOf n m (elemType.substSubModules mod);
-      functor = (lib.defaultFunctor name) // {
+      substSubModules = mod: self.__constructor__ n m (elemType.substSubModules mod);
+      functor = lib.defaultFunctor self // {
         wrapped = elemType;
       };
-    };
+    });
 
   profileModule = lib.types.submodule {
     options = {
