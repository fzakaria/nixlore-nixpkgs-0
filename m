From: "rina" <k@rina.fyi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] llvmPackages: add `overrideAttrsFn` as an escape hatch for overriding
Date: Tue, 12 Aug 2025 14:00:25 +0000
Message-ID: <433102.patch.7b76eab23e1e@nixpkgs.nixlore.dev>
In-Reply-To: <433102@nixpkgs.nixlore.dev>
References: <433102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433102/commits/7b76eab23e1ec6e08e297bc7f968df9b77dbfb22
X-GitHub-Login: katrinafyi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this parameter allows users outside of the llvm infrastructure to
apply overrideAttrs to one or more packages within the set and obtain a
consistent llvmPackages set. the parameter takes a lambda argument
which has the type of the usual overrideAttrs overlay function.

the same overlay function is passed to /all/ packages in the llvm set.
so, it is intended that users will provide an `overrideAttrsFn` which
detects the current derivation using `pname` and returns the desired
overlay for a particular package.

e.g.
```
llvmPackagesSet = recurseIntoAttrs (callPackages ../development/compilers/llvm {
  overrideAttrsFn = f: p: if p.pname == "llvm" then {
    enableTests = false;
  } else {};
});
```

i appreciate that this is a rather large sledgehammer and not a super
elegant approach to the problem of llvmPackages customisation. however,
i do think it will be useful in the short/medium-term before better
solutions are finalised.

that said, i would have no strong objection if the llvm maintainers decide
this is not desirable to merge.
---
 pkgs/development/compilers/llvm/common/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/llvm/common/default.nix b/pkgs/development/compilers/llvm/common/default.nix
index ce8caa3f01bf..140f042ad319 100644
--- a/pkgs/development/compilers/llvm/common/default.nix
+++ b/pkgs/development/compilers/llvm/common/default.nix
@@ -29,6 +29,7 @@
   monorepoSrc ? null,
   version ? null,
   patchesFn ? lib.id,
+  overrideAttrsFn ? lib.const (lib.const { }), # overlay function applied to /every/ package in the llvm set.
   # Allows passthrough to packages via newScope. This makes it possible to
   # do `(llvmPackages.override { <someLlvmDependency> = bar; }).clang` and get
   # an llvmPackages whose packages are overridden in an internally consistent way.
@@ -114,7 +115,8 @@ let
   tools = lib.makeExtensible (
     tools:
     let
-      callPackage = newScope (tools // args // metadata);
+      callPackage0 = newScope (tools // args // metadata);
+      callPackage = p: a: (callPackage0 p a).overrideAttrs overrideAttrsFn;
       clangVersion =
         if (lib.versionOlder metadata.release_version "16") then
           metadata.release_version
@@ -237,7 +239,8 @@ let
       lldbPlugins = lib.makeExtensible (
         lldbPlugins:
         let
-          callPackage = newScope (lldbPlugins // tools // args // metadata);
+          callPackage0 = newScope (lldbPlugins // tools // args // metadata);
+          callPackage = p: a: (callPackage0 p a).overrideAttrs overrideAttrsFn;
         in
         lib.recurseIntoAttrs { llef = callPackage ./lldb-plugins/llef.nix { }; }
       );
@@ -493,7 +496,7 @@ let
   libraries = lib.makeExtensible (
     libraries:
     let
-      callPackage = newScope (
+      callPackage0 = newScope (
         libraries
         // buildLlvmTools
         // args
@@ -501,6 +504,7 @@ let
         # Previously monorepoSrc was erroneously not being passed through.
         // lib.optionalAttrs (lib.versionOlder metadata.release_version "14") { monorepoSrc = null; } # Preserve a bug during #307211, TODO: remove; causes llvm 13 rebuild.
       );
+      callPackage = p: a: (callPackage0 p a).overrideAttrs overrideAttrsFn;
     in
     (
       {
