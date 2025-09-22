From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 58/75] maintainers/find-tarball: lib.concatLists map -> lib.concatMap
Date: Mon, 22 Sep 2025 23:31:41 +0000
Message-ID: <445357.patch.3d799985f28d@nixpkgs.nixlore.dev>
In-Reply-To: <445357@nixpkgs.nixlore.dev>
References: <445357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445357/commits/3d799985f28da80bdcde35e947e039f080e1a70d
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/scripts/find-tarballs.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/maintainers/scripts/find-tarballs.nix b/maintainers/scripts/find-tarballs.nix
index 2de3cd1a093b..ba45565e71f8 100644
--- a/maintainers/scripts/find-tarballs.nix
+++ b/maintainers/scripts/find-tarballs.nix
@@ -10,6 +10,7 @@ let
     addErrorContext
     attrNames
     concatLists
+    concatMap
     const
     filter
     genericClosure
@@ -56,7 +57,7 @@ let
     else if isDerivation x then
       optional (canEval x.drvPath) x
     else if isList x then
-      concatLists (map derivationsIn' x)
+      concatMap derivationsIn' x
     else if isAttrs x then
       concatLists (
         mapAttrsToList (n: v: addErrorContext "while finding tarballs in '${n}':" (derivationsIn' v)) x
@@ -95,7 +96,7 @@ let
     else if isDerivation x then
       optional (canEval x.drvPath) x
     else if isList x then
-      concatLists (map derivationsIn x)
+      concatMap derivationsIn x
     else
       [ ];
 
