From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] stdenv/problems: avoid creating manual problems attrset
Date: Fri, 26 Jun 2026 23:21:18 +0000
Message-ID: <535856.patch.2fef77700c3d@nixpkgs.nixlore.dev>
In-Reply-To: <535856@nixpkgs.nixlore.dev>
References: <535856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535856/commits/2fef77700c3d197bd9d5f3cdc387b1470e972f3e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b88fba2fba59c0addc1ca7c26445f4d212299bf6)
---
 pkgs/stdenv/generic/problems.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/stdenv/generic/problems.nix b/pkgs/stdenv/generic/problems.nix
index 43c36edfb7c4..04d190471ee1 100644
--- a/pkgs/stdenv/generic/problems.nix
+++ b/pkgs/stdenv/generic/problems.nix
@@ -475,7 +475,6 @@ rec {
     attrs:
     let
       pname = getName attrs;
-      manualProblems = attrs.meta.problems or { };
     in
     if
       # Fast path for when there's no problem that needs to be handled
@@ -486,10 +485,10 @@ rec {
       ) automaticProblemsConfigCache
       && (
         # No manual problems
-        manualProblems == { }
+        !attrs ? meta.problems
         # Or all manual problems are ignored
-        || all (name: handlerForProblem pname name (manualProblems.${name}.kind or name) == "ignore") (
-          attrNames manualProblems
+        || all (name: handlerForProblem pname name (attrs.meta.problems.${name}.kind or name) == "ignore") (
+          attrNames attrs.meta.problems
         )
       )
     then
