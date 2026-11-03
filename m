From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] top-level/by-name-overlay: don't set _internalCallByNamePackageFile attr
Date: Tue, 03 Nov 2026 17:31:38 +0000
Message-ID: <582757.patch.cf869e76e495@nixpkgs.nixlore.dev>
In-Reply-To: <582757@nixpkgs.nixlore.dev>
References: <582757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582757/commits/cf869e76e49533fce2cd597f115c36004731c636
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No longer needed, see #483820 and NixOS/nixpkgs-vet#189

Co-authored-by: Eman Resu <elevenaka11@gmail.com>
(cherry picked from commit 6d0503d78755d34bd1ee5fea1c2052a7224fe1f4)
---
 maintainers/scripts/build.nix      | 26 +++--------------------
 pkgs/top-level/by-name-overlay.nix | 33 +++++++++++++++---------------
 2 files changed, 19 insertions(+), 40 deletions(-)

diff --git a/maintainers/scripts/build.nix b/maintainers/scripts/build.nix
index 969b72f6d803..272e65ef4188 100644
--- a/maintainers/scripts/build.nix
+++ b/maintainers/scripts/build.nix
@@ -15,29 +15,9 @@
 # nix-build build.nix --argstr maintainer <yourname> --argstr system aarch64-linux
 
 let
-  # This avoids a common situation for maintainers, where due to Git's behavior of not tracking
-  # directories, they have an empty directory somewhere in `pkgs/by-name`. Because that directory
-  # exists, `pkgs/top-level/by-name-overlay.nix` picks it up and attempts to read `package.nix` out
-  # of it... which doesn't exist, since it's empty.
-  #
-  # We don't want to run the code below on every instantiation of `nixpkgs`, as the `pkgs/by-name`
-  # eval machinery is quite performance sensitive. So we use the internals of the `by-name` overlay
-  # to implement our own way to avoid an evaluation failure for this script.
-  #
-  # See <https://github.com/NixOS/nixpkgs/issues/338227> for more motivation for this code block.
-  overlay = self: super: {
-    _internalCallByNamePackageFile =
-      file: if builtins.pathExists file then super._internalCallByNamePackageFile file else null;
-  };
-
-  nixpkgsArgs =
-    removeAttrs args [
-      "maintainer"
-      "overlays"
-    ]
-    // {
-      overlays = args.overlays or [ ] ++ [ overlay ];
-    };
+  nixpkgsArgs = removeAttrs args [
+    "maintainer"
+  ];
 
   pkgs = import ./../../default.nix nixpkgsArgs;
 
diff --git a/pkgs/top-level/by-name-overlay.nix b/pkgs/top-level/by-name-overlay.nix
index b496dc87ee8a..601bca10faa4 100644
--- a/pkgs/top-level/by-name-overlay.nix
+++ b/pkgs/top-level/by-name-overlay.nix
@@ -4,7 +4,7 @@
 # and validity checks are done by CI on PRs.
 
 # Type: Path -> Overlay
-baseDirectory:
+
 let
   # Because of Nix's import-value cache, importing lib is free
   lib = import ../../lib;
@@ -22,13 +22,19 @@ let
   inherit (lib.trivial)
     flip
     ;
-
+in
+baseDirectory:
+let
   # Package files for a single shard
   # Type: String -> String -> AttrsOf Path
   namesForShard =
     shard: type:
-    if type != "directory" then
-      # Ignore all non-directories. Technically only README.md is allowed as a file in the base directory, so we could alternatively:
+    let
+      result = readDir (baseDirectory + "/${shard}");
+    in
+    if type != "directory" || result == { } then
+      # Ignore all non-directories and empty directories
+      # Technically only README.md is allowed as a file in the base directory, so we could alternatively:
       # - Assume that README.md is the only file and change the condition to `shard == "README.md"` for a minor performance improvement.
       #   This would however cause very poor error messages if there's other files.
       # - Ensure that README.md is the only file, throwing a better error message if that's not the case.
@@ -36,9 +42,7 @@ let
       # Additionally in either of those alternatives, we would have to duplicate the hardcoding of "README.md"
       { }
     else
-      mapAttrs (name: _: baseDirectory + "/${shard}/${name}/package.nix") (
-        readDir (baseDirectory + "/${shard}")
-      );
+      mapAttrs (name: _: baseDirectory + "/${shard}/${name}/package.nix") result;
 
   # The attribute set mapping names to the package files defining them
   # This is defined up here in order to allow reuse of the value (it's kind of expensive to compute)
@@ -46,13 +50,8 @@ let
   packageFiles = mergeAttrsList (mapAttrsToList namesForShard (readDir baseDirectory));
 in
 self: super:
-{
-  # This attribute is necessary to allow CI to ensure that all packages defined in `pkgs/by-name`
-  # don't have an overriding definition in `all-packages.nix` with an empty (`{ }`) second `callPackage` argument.
-  # It achieves that with an overlay that modifies both `callPackage` and this attribute to signal whether `callPackage` is used
-  # and whether it's defined by this file here or `all-packages.nix`.
-  # TODO: This can be removed once `pkgs/by-name` can handle custom `callPackage` arguments without `all-packages.nix` (or any other way of achieving the same result).
-  # Because at that point the code in ./stage.nix can be changed to not allow definitions in `all-packages.nix` to override ones from `pkgs/by-name` anymore and throw an error if that happens instead.
-  _internalCallByNamePackageFile = flip self.callPackage { };
-}
-// mapAttrs (name: self._internalCallByNamePackageFile) packageFiles
+let
+  # Avoid allocating `{ }` for every package.
+  flippedCallPackage = flip self.callPackage { };
+in
+mapAttrs (_attrName: flippedCallPackage) packageFiles
