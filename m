From: "Silvan Mosberger" <silvan.mosberger@moduscreate.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] modules/generic/meta-maintainers.nix: Introduce meta.teams
Date: Sat, 07 Feb 2026 17:10:56 +0000
Message-ID: <488014.patch.5991eab94f05@nixpkgs.nixlore.dev>
In-Reply-To: <488014@nixpkgs.nixlore.dev>
References: <488014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488014/commits/5991eab94f05841f55bb364fade93878f2d0ea7a
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And trigger review requests for it
---
 ci/eval/compare/maintainers.nix      | 19 +++++++++++++------
 modules/generic/meta-maintainers.nix | 16 ++++++++++++++++
 2 files changed, 29 insertions(+), 6 deletions(-)

diff --git a/ci/eval/compare/maintainers.nix b/ci/eval/compare/maintainers.nix
index e202e47ae118..73c36c7f9196 100644
--- a/ci/eval/compare/maintainers.nix
+++ b/ci/eval/compare/maintainers.nix
@@ -14,12 +14,15 @@ let
   };
 
   nixpkgsRoot = toString ../../.. + "/";
+  stripNixpkgsRootFromKeys = lib.mapAttrs' (
+    file: value: lib.nameValuePair (lib.removePrefix nixpkgsRoot file) value
+  );
 
-  fileMaintainers =
-    # Currently just nixos module maintainers, but in the future we can use this for code owners too
-    lib.mapAttrs' (
-      file: maintainers: lib.nameValuePair (lib.removePrefix nixpkgsRoot file) maintainers
-    ) (pkgs.nixos { }).config.meta.maintainers;
+  moduleMeta = (pkgs.nixos { }).config.meta;
+
+  # Currently just nixos module maintainers, but in the future we can use this for code owners too
+  fileMaintainers = stripNixpkgsRootFromKeys moduleMeta.maintainers;
+  fileTeams = stripNixpkgsRootFromKeys moduleMeta.teams;
 
   changedpaths = lib.importJSON changedpathsjson;
 
@@ -127,7 +130,11 @@ let
       pkg:
       userPings { attr = pkg.name; } pkg.users ++ lib.concatMap (teamPings { pkg = pkg.name; }) pkg.teams
     ) attrsWithModifiedFiles
-    ++ lib.concatMap (path: userPings { file = path; } (fileMaintainers.${path} or [ ])) changedpaths;
+    ++ lib.concatMap (
+      path:
+      userPings { file = path; } (fileMaintainers.${path} or [ ])
+      ++ lib.concatMap (teamPings { file = path; }) (fileTeams.${path} or [ ])
+    ) changedpaths;
 
   byType = lib.groupBy (ping: ping.type) maintainersToPing;
 
diff --git a/modules/generic/meta-maintainers.nix b/modules/generic/meta-maintainers.nix
index ff8ce87b004b..ce37dae03db6 100644
--- a/modules/generic/meta-maintainers.nix
+++ b/modules/generic/meta-maintainers.nix
@@ -34,6 +34,22 @@ in
           The option value is not a list of maintainers, but an attribute set that maps module file names to lists of maintainers.
         '';
       };
+      teams = mkOption {
+        type =
+          let
+            allTeams = lib.attrValues lib.teams;
+          in
+          lib.types.addCheck sourceList (lib.all (v: lib.elem v allTeams))
+          // {
+            description = "list of lib.teams";
+          };
+        default = [ ];
+        example = lib.literalExpression "[ lib.teams.acme lib.teams.haskell ]";
+        description = ''
+          List of team maintainers of each module.
+          This option should be defined at most once per module.
+        '';
+      };
     };
   };
   meta.maintainers = with lib.maintainers; [
