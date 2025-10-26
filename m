From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] by-name-overlay.nix: support sibling specificaton
Date: Sun, 26 Oct 2025 11:52:53 +0000
Message-ID: <455805.patch.c4814d48fcc3@nixpkgs.nixlore.dev>
In-Reply-To: <455805@nixpkgs.nixlore.dev>
References: <455805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455805/commits/c4814d48fcc3d1d79d5350ffce176236e79978d4
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/by-name-overlay.nix | 31 ++++++++++++++++++++++++------
 1 file changed, 25 insertions(+), 6 deletions(-)

diff --git a/pkgs/top-level/by-name-overlay.nix b/pkgs/top-level/by-name-overlay.nix
index 205304768587..df2f7bfaffeb 100644
--- a/pkgs/top-level/by-name-overlay.nix
+++ b/pkgs/top-level/by-name-overlay.nix
@@ -15,6 +15,7 @@ let
     ;
 
   inherit (lib.attrsets)
+    getAttrFromPath
     mapAttrs
     mapAttrsToList
     mergeAttrsList
@@ -57,11 +58,29 @@ self: super:
   # Because at that point the code in ./stage.nix can be changed to not allow definitions in `all-packages.nix` to override ones from `pkgs/by-name` anymore and throw an error if that happens instead.
   _internalCallByNamePackageFile =
     file:
-    makeCallPackageWithArgSelectors self.callPackage file (
-      let
-        argSelectorsFile = "${toString (dirOf file)}/arg-selectors.nix";
-      in
-      optionalAttrs (pathExists argSelectorsFile) (import argSelectorsFile)
-    );
+    let
+      fArg = import file;
+      isSibling = fArg.type or null == "sibling";
+      fArg' =
+        if isSibling then
+          (
+            if fArg ? package then
+              self.${fArg.package}
+            else if fArg ? packagePath then
+              getAttrFromPath fArg.packagePath self
+            else
+              throw "${baseNameOf (dirOf file)}: expect `package' or `packagePath' in sibling metadata."
+          ).override
+        else
+          fArg;
+      transform = if isSibling && (fArg ? transform) then fArg.transform else { package, ... }: package;
+      package = makeCallPackageWithArgSelectors self.callPackage fArg' (
+        let
+          argSelectorsFile = "${toString (dirOf file)}/arg-selectors.nix";
+        in
+        optionalAttrs (pathExists argSelectorsFile) (import argSelectorsFile)
+      );
+    in
+    transform { inherit lib package; };
 }
 // mapAttrs (name: self._internalCallByNamePackageFile) packageFiles
