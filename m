From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/34] maintainers/find-tarball: lib.concatLists map -> lib.concatMap
Date: Sun, 26 Oct 2025 11:12:54 +0000
Message-ID: <455788.patch.4e4c8cf9575b@nixpkgs.nixlore.dev>
In-Reply-To: <455788@nixpkgs.nixlore.dev>
References: <455788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455788/commits/4e4c8cf9575bd03ead4b2e87e48a2898690f413d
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
 
