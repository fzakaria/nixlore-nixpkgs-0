From: "Andreas Rammhold" <andreas@rammhold.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] meta.problems: expose config and attrs to value
Date: Fri, 24 Jul 2026 13:02:16 +0000
Message-ID: <545234.patch.9e92541cee86@nixpkgs.nixlore.dev>
In-Reply-To: <545234@nixpkgs.nixlore.dev>
References: <545234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545234/commits/9e92541cee865917f1fda57032a0156954a530a4
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows messages to be generated for a specific condition. For
example we can tell users if a system is unsupported and which ones
are supported. This is required to migrate e.g. the unsupported
platform errors to the new meta.problems system.
---
 pkgs/stdenv/generic/problems.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/stdenv/generic/problems.nix b/pkgs/stdenv/generic/problems.nix
index 887242e53684..32592909f146 100644
--- a/pkgs/stdenv/generic/problems.nix
+++ b/pkgs/stdenv/generic/problems.nix
@@ -93,7 +93,9 @@ rec {
           && (attrs.meta.teams or [ ] == [ ])
           && (!attrs ? outputHash)
           && (attrs ? meta.description);
-        value.message = "This package has no declared maintainer, i.e. an empty `meta.maintainers` and `meta.teams` attribute.";
+        value = _config: _attrs: {
+          message = "This package has no declared maintainer, i.e. an empty `meta.maintainers` and `meta.teams` attribute.";
+        };
       };
     };
     broken = {
@@ -118,7 +120,9 @@ rec {
             attrs: attrs ? meta.broken && attrs.meta.broken && !allowBrokenPredicate attrs
           else
             attrs: attrs ? meta.broken && attrs.meta.broken;
-        value.message = "This package is broken.";
+        value = _config: _attrs: {
+          message = "This package is broken.";
+        };
       };
     };
     removal = {
@@ -151,7 +155,7 @@ rec {
   genAutomaticProblems =
     config: attrs:
     listToAttrs (
-      map (problem: lib.nameValuePair problem.kindName problem.value) (
+      map (problem: lib.nameValuePair problem.kindName (problem.value config attrs)) (
         filter (problem: problem.condition config attrs) automaticProblems
       )
     );
