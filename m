From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] top-level/stage: assert no callPackage with by-name paths
Date: Tue, 10 Feb 2026 15:24:31 +0000
Message-ID: <489120.patch.bf7550d0cc6c@nixpkgs.nixlore.dev>
In-Reply-To: <489120@nixpkgs.nixlore.dev>
References: <489120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489120/commits/bf7550d0cc6c94365d5c83f3ec2749775e6ac83b
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This asserts that no packages in all-packages.nix use callPackage with
paths pointing to pkgs/by-name/. Instead, packages should use
<package>.override { } to customize by-name packages.
---
 pkgs/top-level/stage.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
index 34edecf6d968..0be44a2290ab 100644
--- a/pkgs/top-level/stage.nix
+++ b/pkgs/top-level/stage.nix
@@ -185,7 +185,23 @@ let
           overlays
           ;
       } res self super;
+      # Check for callPackage calls that reference by-name paths
+      allPackagesPath = toString ./all-packages.nix;
+      allPackagesLines = lib.splitString "\n" (builtins.readFile ./all-packages.nix);
+      callPackageByNameAttrs = lib.filter (
+        name:
+        let
+          pos = builtins.unsafeGetAttrPos name res;
+          isFromAllPackages = pos != null && pos.file == allPackagesPath;
+          lineContent = if isFromAllPackages then lib.elemAt allPackagesLines (pos.line - 1) else "";
+          usesCallPackage = lib.hasInfix "callPackage" lineContent;
+          callsByName = lib.hasInfix "by-name" lineContent;
+        in
+        isFromAllPackages && usesCallPackage && callsByName
+      ) (lib.attrNames res);
     in
+    assert lib.assertMsg (callPackageByNameAttrs == [ ])
+      "The following attributes in `pkgs/top-level/all-packages.nix` used `callPackage` with a `pkgs/by-name/` path. Use `<package>.override { }` instead: ${lib.concatStringsSep ", " callPackageByNameAttrs}";
     res;
 
   aliases = self: super: lib.optionalAttrs config.allowAliases (import ./aliases.nix lib self super);
