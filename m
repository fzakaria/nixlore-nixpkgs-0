From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.beets-alternatives: 0.14.1 -> 0.14.3
Date: Fri, 18 Sep 2026 09:42:28 +0000
Message-ID: <564520.patch.6b796b315368@nixpkgs.nixlore.dev>
In-Reply-To: <564520@nixpkgs.nixlore.dev>
References: <564520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564520/commits/6b796b3153683b40861460d4e7e4947d15382ff6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/geigerzaehler/beets-alternatives/compare/v0.14.1...v0.14.3

Changelog: https://github.com/geigerzaehler/beets-alternatives/blob/v0.14.3/CHANGELOG.md
(cherry picked from commit 6aac32cfa708f5c77b5bec0a84319bcd3b0006bb)
---
 .../beets-alternatives/default.nix             | 18 ++----------------
 1 file changed, 2 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/beets-alternatives/default.nix b/pkgs/development/python-modules/beets-alternatives/default.nix
index 897481ce5bbd..8c44d54315a6 100644
--- a/pkgs/development/python-modules/beets-alternatives/default.nix
+++ b/pkgs/development/python-modules/beets-alternatives/default.nix
@@ -1,7 +1,6 @@
 {
   lib,
   fetchFromGitHub,
-  fetchpatch,
   buildPythonPackage,
 
   # build-system
@@ -22,29 +21,16 @@
 
 buildPythonPackage rec {
   pname = "beets-alternatives";
-  version = "0.14.1";
+  version = "0.14.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     repo = "beets-alternatives";
     owner = "geigerzaehler";
     tag = "v${version}";
-    hash = "sha256-C4EVJwzLhwQJz/iUKrIKUjhYHIpPrETqyQi0DByZM3Y=";
+    hash = "sha256-DWGBV3kqZM5k64cp0ixN/MH2DU8c/j+KIjqEqS6oR8k=";
   };
 
-  patches = [
-    # Fixes failing tests; see https://github.com/geigerzaehler/beets-alternatives/pull/221
-    (fetchpatch {
-      url = "https://github.com/geigerzaehler/beets-alternatives/commit/84fdb0fa15225cce1e881b07bddcb52715677915.patch";
-      hash = "sha256-rURvP7aNJ+I9bPjk43t8rYujOK1iUS1J4RFMAHfa5AU=";
-    })
-    # Fix for Beets 2.12; see https://github.com/geigerzaehler/beets-alternatives/pull/234
-    (fetchpatch {
-      url = "https://github.com/geigerzaehler/beets-alternatives/commit/e27772bb627d1b0763685d7add209d40987f2b95.patch";
-      hash = "sha256-47HhaYWzHQakGlbUWdfG5qkfvbadbow1i+O74JnKPwM=";
-    })
-  ];
-
   build-system = [
     hatchling
   ];
