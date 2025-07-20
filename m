From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Add `callPackageSplice` to use in place of `callPackage`
Date: Sun, 20 Jul 2025 18:21:54 +0000
Message-ID: <426984.patch.b1fe774f4b73@nixpkgs.nixlore.dev>
In-Reply-To: <426984@nixpkgs.nixlore.dev>
References: <426984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426984/commits/b1fe774f4b73b323df4d25165f9ad310417e06c1
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/splice.nix | 28 ++++++++++++++++++++++++++--
 1 file changed, 26 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/splice.nix b/pkgs/top-level/splice.nix
index 6d3ad1174107..964b3ceb2a6e 100644
--- a/pkgs/top-level/splice.nix
+++ b/pkgs/top-level/splice.nix
@@ -159,15 +159,39 @@ let
 
   pkgsForCall = if actuallySplice then splicedPackagesWithXorg else packagesWithXorg;
 
+  callPackageSplice =
+    fn: args:
+    let
+      calls = {
+        buildBuild = splicedPackages.pkgsBuildBuild.callPackage;
+        buildHost = splicedPackages.pkgsBuildHost.callPackage;
+        buildTarget = splicedPackages.pkgsBuildTarget.callPackage;
+        hostHost = splicedPackages.pkgsHostHost.callPackage;
+        hostTarget = splicedPackages.pkgsHostTarget.callPackage;
+        targetTarget = pkgs.pkgsTargetTarget.callPackage or { };
+      };
+    in
+    if actuallySplice then
+      (
+        (callPackage fn args)
+        // {
+          __spliced = { } // (lib.mapAttrs (_: v: v fn args) (lib.filterAttrs (_: v: v != { }) calls));
+        }
+      )
+    else
+      callPackage fn args;
+
+  callPackage = pkgs.newScope { };
+
 in
 
 {
-  inherit splicePackages;
+  inherit callPackageSplice splicePackages;
 
   # We use `callPackage' to be able to omit function arguments that can be
   # obtained `pkgs` or `buildPackages` and their `xorg` package sets. Use
   # `newScope' for sets of packages in `pkgs' (see e.g. `gnome' below).
-  callPackage = pkgs.newScope { };
+  inherit callPackage;
 
   callPackages = lib.callPackagesWith pkgsForCall;
 
