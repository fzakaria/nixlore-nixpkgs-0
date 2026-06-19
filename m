From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ci: don't use the default problems handler in ci
Date: Fri, 19 Jun 2026 17:03:21 +0000
Message-ID: <533355.patch.63ef7e48474d@nixpkgs.nixlore.dev>
In-Reply-To: <533355@nixpkgs.nixlore.dev>
References: <533355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533355/commits/63ef7e48474d674b6f0626cb645811752ed390a4
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes it possible to use a custom broken massage or to mark a package as slated for removal without triggering the CI.
---
 ci/eval/outpaths.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/ci/eval/outpaths.nix b/ci/eval/outpaths.nix
index afbce48f3321..dbb5d09bfddd 100755
--- a/ci/eval/outpaths.nix
+++ b/ci/eval/outpaths.nix
@@ -38,6 +38,16 @@ let
             # Silence the `x86_64-darwin` deprecation warning.
             allowDeprecatedx86_64Darwin = true;
 
+            # List of problems that should fail the CI
+            problems.matchers = lib.mkForce (
+              lib.optionals (!includeBroken) [
+                {
+                  kind = "broken";
+                  handler = "error";
+                }
+              ]
+            );
+
             handleEvalIssue =
               reason: errormsg:
               let
