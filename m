From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ci/eval/compare: add 10.rebuild-nixos-tests label
Date: Mon, 15 Sep 2025 15:32:13 +0000
Message-ID: <443191.patch.91eb7b640919@nixpkgs.nixlore.dev>
In-Reply-To: <443191@nixpkgs.nixlore.dev>
References: <443191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443191/commits/91eb7b64091916c584014535cf4e117b68e69904
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This indicates that the NixOS test-driver changed and all NixOS tests
have to be rebuilt. It can be used to either re-target to staging or to
batch this with other similar changes, at least.

(cherry picked from commit 63e6fc4c4324cb39bd60216cda658e4650add631)
---
 ci/eval/compare/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/ci/eval/compare/default.nix b/ci/eval/compare/default.nix
index 1c83ea891630..2c428a8ebd33 100644
--- a/ci/eval/compare/default.nix
+++ b/ci/eval/compare/default.nix
@@ -110,9 +110,15 @@ let
           // lib.mapAttrs' (
             kernel: rebuilds: lib.nameValuePair "10.rebuild-${kernel}-stdenv" (lib.elem "stdenv" rebuilds)
           ) rebuildsByKernel
-          # Set the "11.by: package-maintainer" label to whether all packages directly
-          # changed are maintained by the PR's author.
           // {
+            "10.rebuild-nixos-tests" =
+              lib.elem "nixosTests.simple" (extractPackageNames diffAttrs.rebuilds)
+              &&
+                # Only set this label when no other label with indication for staging has been set.
+                # This avoids confusion whether to target staging or batch this with kernel updates.
+                lib.last (lib.sort lib.lessThan (lib.attrValues rebuildCountByKernel)) <= 500;
+            # Set the "11.by: package-maintainer" label to whether all packages directly
+            # changed are maintained by the PR's author.
             "11.by: package-maintainer" =
               maintainers ? ${githubAuthorId}
               && lib.all (lib.flip lib.elem maintainers.${githubAuthorId}) (
