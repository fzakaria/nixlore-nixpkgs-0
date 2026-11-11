From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci/eval/compare: properly handle NixOS modules imported by directory name
Date: Wed, 11 Nov 2026 21:34:59 +0000
Message-ID: <586914.patch.84def86cde3a@nixpkgs.nixlore.dev>
In-Reply-To: <586914@nixpkgs.nixlore.dev>
References: <586914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586914/commits/84def86cde3ac21b083c0267d9d88cbc33ef4414
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Importing a module like `./services/security/crowdsec` imports the module
located at `./services/security/crowdsec/default.nix`.

The `config.meta.maintainers` entry is only under the former, but the
changed file is the latter.

This resulted in pings not working in #580029.

Assisted-by: gpt-6.1-sol (Codex, high)
(cherry picked from commit 7f4c8d4453be2677b25feb104414752c0aba7870)
---
 ci/eval/compare/maintainers.nix | 15 +++++-
 ci/eval/compare/test.nix        | 85 +++++++++++++++++++++++++++++++++
 2 files changed, 98 insertions(+), 2 deletions(-)

diff --git a/ci/eval/compare/maintainers.nix b/ci/eval/compare/maintainers.nix
index a471aa769ff2..42bde2e60c73 100644
--- a/ci/eval/compare/maintainers.nix
+++ b/ci/eval/compare/maintainers.nix
@@ -114,10 +114,21 @@ let
     ++ lib.concatMap (teamPings { inherit attrPath; }) (package.meta.teams or [ ])
   ) attrPathsToGetMaintainersFor;
 
+  # Imports of directories have the effect of importing default.nix in that directory.
+  # The `maintainers` argument, may (or may not) be represented by just the directory path;
+  # in the `file` argument, it will be represented by the full path to default.nix.
+  # If `file` ends with "/default.nix", we need to match against both.
+  maintainersForFile =
+    fileToMaintainerMap: file:
+    (fileToMaintainerMap.${file} or [ ])
+    ++ lib.optionals (lib.hasSuffix "/default.nix" file) (
+      fileToMaintainerMap.${lib.removeSuffix "/default.nix" file} or [ ]
+    );
+
   changedFileEntities = lib.concatMap (
     file:
-    userPings { inherit file; } (fileUsers.${file} or [ ])
-    ++ lib.concatMap (teamPings { inherit file; }) (fileTeams.${file} or [ ])
+    userPings { inherit file; } (maintainersForFile fileUsers file)
+    ++ lib.concatMap (teamPings { inherit file; }) (maintainersForFile fileTeams file)
   ) changedFiles;
 
   userPings =
diff --git a/ci/eval/compare/test.nix b/ci/eval/compare/test.nix
index 1b4c6f15bede..0efbf412761c 100644
--- a/ci/eval/compare/test.nix
+++ b/ci/eval/compare/test.nix
@@ -227,6 +227,91 @@ let
         ];
       };
     };
+    testDirectoryModuleMaintainers = {
+      expr = fun {
+        pkgs = mockPkgs {
+          modules = [ "a" ];
+        };
+        changedFiles = [ "a/default.nix" ];
+        affectedAttrPaths = [ ];
+      };
+      expected = {
+        packages = [ ];
+        teams."100" = [
+          { file = "a/default.nix"; }
+        ];
+        users."0" = [
+          { file = "a/default.nix"; }
+        ];
+      };
+    };
+    testDirectoryModuleMaintainersNonGithub = {
+      expr = fun {
+        pkgs = mockPkgs {
+          modules = [ "a" ];
+          githubTeams = false;
+        };
+        changedFiles = [ "a/default.nix" ];
+        affectedAttrPaths = [ ];
+      };
+      expected = {
+        packages = [ ];
+        teams = { };
+        users."100" = [
+          { file = "a/default.nix"; }
+        ];
+        users."0" = [
+          { file = "a/default.nix"; }
+        ];
+      };
+    };
+    testModuleMaintainersBothPaths = {
+      expr = fun {
+        pkgs = mockPkgs {
+          modules = [
+            "a"
+            "a/default.nix"
+          ];
+        };
+        changedFiles = [ "a/default.nix" ];
+        affectedAttrPaths = [ ];
+      };
+      expected = {
+        packages = [ ];
+        teams."100" = [
+          { file = "a/default.nix"; }
+        ];
+        teams."101" = [
+          { file = "a/default.nix"; }
+        ];
+        users."0" = [
+          { file = "a/default.nix"; }
+        ];
+        users."1" = [
+          { file = "a/default.nix"; }
+        ];
+      };
+    };
+    testDirectoryModuleUnrelatedFiles = {
+      expr = fun {
+        pkgs = mockPkgs {
+          modules = [ "a" ];
+        };
+        changedFiles = [
+          "a/doc.md"
+          "a/helper.nix"
+          "a/sub/default.nix"
+          "ab/default.nix"
+          "a/default.nix.bak"
+        ];
+        affectedAttrPaths = [ ];
+      };
+      expected = {
+        packages = [ ];
+        teams = { };
+        users = { };
+      };
+    };
     testGroupAttrdiffByPlatform = {
       expr = utils.groupAttrdiffByPlatform {
         added = [
