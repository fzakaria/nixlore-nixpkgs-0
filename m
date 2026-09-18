From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/19] replaceDependencies: use lib.getAttrs
Date: Fri, 18 Sep 2026 18:58:48 +0000
Message-ID: <564688.patch.04648a05e703@nixpkgs.nixlore.dev>
In-Reply-To: <564688@nixpkgs.nixlore.dev>
References: <564688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564688/commits/04648a05e703633b4c1e222058616627c77de0ea
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/replace-dependencies.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/build-support/replace-dependencies.nix b/pkgs/build-support/replace-dependencies.nix
index cd97e8b566ed..2d449dcee1af 100644
--- a/pkgs/build-support/replace-dependencies.nix
+++ b/pkgs/build-support/replace-dependencies.nix
@@ -48,6 +48,7 @@ let
     attrValues
     mapAttrs
     filter
+    getAttrs
     hasAttr
     mapAttrsToList
     ;
@@ -169,12 +170,7 @@ let
       drv: references:
       let
         rewrittenReferences = filter (dep: dep != drv && toString rewriteMemo.${dep} != dep) references;
-        rewrites = listToAttrs (
-          map (reference: {
-            name = reference;
-            value = rewriteMemo.${reference};
-          }) rewrittenReferences
-        );
+        rewrites = getAttrs rewrittenReferences rewriteMemo;
       in
       replaceDirectDependencies {
         drv = storePathOrKnownTargetDerivationMemo.${drv};
