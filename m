From: "Benedikt Ritter" <beneritter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maven: provide access to finalPackage via finalAttrs
Date: Sun, 03 May 2026 12:55:26 +0000
Message-ID: <516099.patch.e1b87ca02db2@nixpkgs.nixlore.dev>
In-Reply-To: <516099@nixpkgs.nixlore.dev>
References: <516099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516099/commits/e1b87ca02db2b5aafcc0f398acf7e2d099c3ee57
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/maven/build-maven-package.nix | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ma/maven/build-maven-package.nix b/pkgs/by-name/ma/maven/build-maven-package.nix
index 96a871d64b4d..f737507ddb73 100644
--- a/pkgs/by-name/ma/maven/build-maven-package.nix
+++ b/pkgs/by-name/ma/maven/build-maven-package.nix
@@ -155,10 +155,14 @@ let
     );
 in
 fnOrAttrs:
-if !lib.isFunction fnOrAttrs then
-  buildMavenPackage fnOrAttrs
-else
-  let
-    finalAttrs = fnOrAttrs finalAttrs;
-  in
-  buildMavenPackage finalAttrs
+let
+  finalPackage =
+    if !lib.isFunction fnOrAttrs then
+      buildMavenPackage fnOrAttrs
+    else
+      let
+        finalAttrs = fnOrAttrs (finalAttrs // { inherit finalPackage; });
+      in
+      buildMavenPackage finalAttrs;
+in
+finalPackage
