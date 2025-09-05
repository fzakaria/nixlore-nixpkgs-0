From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 047/100] ci/eval/compare: ping maintainers of removed packages
Date: Fri, 05 Sep 2025 23:21:55 +0000
Message-ID: <440540.patch.7dd8ed0a7013@nixpkgs.nixlore.dev>
In-Reply-To: <440540@nixpkgs.nixlore.dev>
References: <440540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440540/commits/7dd8ed0a70132310fc19a044d94e2973a38093c8
X-GitHub-Login: Nuxssss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change pings maintainers of actually removed packages, aka where
the package's expression is deleted.

This will not ping maintainers of packages that become invisible,
because a (transitive) dependency of them is marked as insecure or
broken.

(cherry picked from commit 540e188796bfdb9580218f3be979a372023c27e7)
---
 ci/eval/compare/default.nix     | 2 ++
 ci/eval/compare/maintainers.nix | 3 ++-
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/ci/eval/compare/default.nix b/ci/eval/compare/default.nix
index 9060d357d662..b338d8f82d6d 100644
--- a/ci/eval/compare/default.nix
+++ b/ci/eval/compare/default.nix
@@ -78,6 +78,7 @@ let
   diffAttrs = builtins.fromJSON (builtins.readFile "${combinedDir}/combined-diff.json");
 
   rebuildsPackagePlatformAttrs = convertToPackagePlatformAttrs diffAttrs.rebuilds;
+  removedPackagePlatformAttrs = convertToPackagePlatformAttrs diffAttrs.removed;
 
   changed-paths =
     let
@@ -117,6 +118,7 @@ let
   maintainers = callPackage ./maintainers.nix { } {
     changedattrs = lib.attrNames (lib.groupBy (a: a.name) rebuildsPackagePlatformAttrs);
     changedpathsjson = touchedFilesJson;
+    removedattrs = lib.attrNames (lib.groupBy (a: a.name) removedPackagePlatformAttrs);
     inherit byName;
   };
 in
diff --git a/ci/eval/compare/maintainers.nix b/ci/eval/compare/maintainers.nix
index 43ae050acba4..6c4be96dddbf 100644
--- a/ci/eval/compare/maintainers.nix
+++ b/ci/eval/compare/maintainers.nix
@@ -5,6 +5,7 @@
 {
   changedattrs,
   changedpathsjson,
+  removedattrs,
   byName ? false,
 }:
 let
@@ -24,7 +25,7 @@ let
   enrichedAttrs = builtins.map (name: {
     path = lib.splitString "." name;
     name = name;
-  }) changedattrs;
+  }) (changedattrs ++ removedattrs);
 
   validPackageAttributes = builtins.filter (
     pkg:
