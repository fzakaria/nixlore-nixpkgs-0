From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenv/problems: reuse existing higher scope lib lookups
Date: Wed, 02 Dec 2026 15:11:30 +0000
Message-ID: <596665.patch.d26bbdc2c16f@nixpkgs.nixlore.dev>
In-Reply-To: <596665@nixpkgs.nixlore.dev>
References: <596665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596665/commits/d26bbdc2c16f1949991c955e2f51e567863de7ed
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These functions have already been inherited into the file scope. Use
them instead of performing another lib lookup.

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/stdenv/generic/problems.nix | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/stdenv/generic/problems.nix b/pkgs/stdenv/generic/problems.nix
index ae2ef4a59e22..254b1c4b082f 100644
--- a/pkgs/stdenv/generic/problems.nix
+++ b/pkgs/stdenv/generic/problems.nix
@@ -136,16 +136,14 @@ rec {
   };
 
   # Problem kinds that are currently allowed to be specified in `meta.problems`
-  manualKinds = lib.filterAttrs (name: value: value.manualAllowed) kinds;
+  manualKinds = filterAttrs (name: value: value.manualAllowed) kinds;
   # Problem kinds that are currently only allowed to be specified once
-  uniqueKinds = lib.filterAttrs (name: value: value.isUnique) kinds;
+  uniqueKinds = filterAttrs (name: value: value.isUnique) kinds;
 
-  disallowNixpkgsInternalUseKinds = lib.filterAttrs (
-    name: value: !value.nixpkgsInternalUseAllowed
-  ) kinds;
+  disallowNixpkgsInternalUseKinds = filterAttrs (name: value: !value.nixpkgsInternalUseAllowed) kinds;
 
-  automaticProblems = lib.mapAttrsToList (name: value: value.automatic // { kindName = name; }) (
-    lib.filterAttrs (name: value: value.automatic != null) kinds
+  automaticProblems = mapAttrsToList (name: value: value.automatic // { kindName = name; }) (
+    filterAttrs (name: value: value.automatic != null) kinds
   );
 
   genAutomaticProblems =
@@ -565,7 +563,7 @@ rec {
             # Only there for PR CI evaluation
             handleProblem =
               handleEvalIssue:
-              lib.foldl' (result: problem: handleEvalIssue problem.kind (fullMessage problem)) true errorProblems;
+              foldl' (result: problem: handleEvalIssue problem.kind (fullMessage problem)) true errorProblems;
             msg = ''
               has problems:
               ${concatMapStringsSep "\n" (x: "- ${fullMessage x}") errorProblems}
