From: "Silvan Mosberger" <silvan.mosberger@moduscreate.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/13] meta.problems: Introduce meta.hasNoMaintainersButDependents
Date: Fri, 12 Jun 2026 23:05:34 +0000
Message-ID: <531180.patch.ace379dcb86c@nixpkgs.nixlore.dev>
In-Reply-To: <531180@nixpkgs.nixlore.dev>
References: <531180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531180/commits/ace379dcb86c451aaa2818aab7f18bfd911163cf
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/README.md                     | 4 ++++
 pkgs/stdenv/generic/check-meta.nix | 2 ++
 pkgs/stdenv/generic/problems.nix   | 7 +++++--
 3 files changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/README.md b/pkgs/README.md
index d3df20135db7..5e53d242a8a6 100644
--- a/pkgs/README.md
+++ b/pkgs/README.md
@@ -1330,3 +1330,7 @@ If you are investigating an [issue opened by the security tracker](https://githu
     - Once the fix is merged into `master`, [submit the change to the vulnerable release branch(es)](../CONTRIBUTING.md#how-to-backport-pull-requests);
   - **Yes**: [Backport the change to the vulnerable release branch(es)](../CONTRIBUTING.md#how-to-backport-pull-requests).
 - When the patch has made it into all the relevant branches (`master`, and the vulnerable releases), close the relevant issue(s).
+
+## Guideline for hasNoMaintainerButDependents
+
+CI may complain about this meta field needing to be set or unset.
diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index b44bab6f988a..5034f30a468f 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -325,6 +325,7 @@ let
       identifiers = attrs;
 
       requiresMaintainers = bool;
+      hasNoMaintainersButDependents = bool;
     };
 
   checkMeta = config.checkMeta;
@@ -565,6 +566,7 @@ let
       nonTeamMaintainers = attrs.meta.nonTeamMaintainers or attrs.meta.maintainers or [ ];
 
       requiresMaintainers = attrs.meta.requiresMaintainers or (defaultRequiresMaintainers attrs pos);
+      hasNoMaintainersButDependents = attrs.meta.hasNoMaintainersButDependents or false;
 
       identifiers =
         let
diff --git a/pkgs/stdenv/generic/problems.nix b/pkgs/stdenv/generic/problems.nix
index 3cfd6d8525fc..dc8c93b2ca6c 100644
--- a/pkgs/stdenv/generic/problems.nix
+++ b/pkgs/stdenv/generic/problems.nix
@@ -88,8 +88,11 @@ rec {
           # Simply checking whether `meta` is defined is insufficient,
           # as some fetchers and trivial builders do define meta.
           config: attrs: requiresMaintainers:
-          requiresMaintainers && (attrs.meta.maintainers or [ ] == [ ]) && (attrs.meta.teams or [ ] == [ ]);
-        value.message = "This package has no declared maintainer, i.e. an empty `meta.maintainers` and `meta.teams` attribute.";
+          requiresMaintainers
+          && (attrs.meta.maintainers or [ ] == [ ])
+          && (attrs.meta.teams or [ ] == [ ])
+          && (attrs.meta.hasNoMaintainersButDependents or false == false);
+        value.message = "This is a leaf package without maintainer. If you need this package, become a maintainer to avoid it being removed.";
       };
     };
     broken = {
