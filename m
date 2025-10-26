From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] pkgs/by-name: support optional arg-selectors.nix alongside package.nix
Date: Sun, 26 Oct 2025 11:52:52 +0000
Message-ID: <455805.patch.692c05f60af6@nixpkgs.nixlore.dev>
In-Reply-To: <455805@nixpkgs.nixlore.dev>
References: <455805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455805/commits/692c05f60af64f9a822f9f25d4785d4b6aa5e438
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/by-name-overlay.nix | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/by-name-overlay.nix b/pkgs/top-level/by-name-overlay.nix
index e6fe5b721556..205304768587 100644
--- a/pkgs/top-level/by-name-overlay.nix
+++ b/pkgs/top-level/by-name-overlay.nix
@@ -10,6 +10,7 @@ let
   lib = import ../../lib;
 
   inherit (builtins)
+    pathExists
     readDir
     ;
 
@@ -17,6 +18,11 @@ let
     mapAttrs
     mapAttrsToList
     mergeAttrsList
+    optionalAttrs
+    ;
+
+  inherit (lib.customisation)
+    makeCallPackageWithArgSelectors
     ;
 
   # Package files for a single shard
@@ -49,6 +55,13 @@ self: super:
   # and whether it's defined by this file here or `all-packages.nix`.
   # TODO: This can be removed once `pkgs/by-name` can handle custom `callPackage` arguments without `all-packages.nix` (or any other way of achieving the same result).
   # Because at that point the code in ./stage.nix can be changed to not allow definitions in `all-packages.nix` to override ones from `pkgs/by-name` anymore and throw an error if that happens instead.
-  _internalCallByNamePackageFile = file: self.callPackage file { };
+  _internalCallByNamePackageFile =
+    file:
+    makeCallPackageWithArgSelectors self.callPackage file (
+      let
+        argSelectorsFile = "${toString (dirOf file)}/arg-selectors.nix";
+      in
+      optionalAttrs (pathExists argSelectorsFile) (import argSelectorsFile)
+    );
 }
 // mapAttrs (name: self._internalCallByNamePackageFile) packageFiles
